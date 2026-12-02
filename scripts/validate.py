"""Checks skill frontmatter, plugin manifests and links to reference files."""
import json
import pathlib
import re
import sys

root = pathlib.Path(__file__).resolve().parent.parent
skill = root / "skills" / "simple-kafka-1c"
errors = []

for manifest in (".claude-plugin/plugin.json", ".claude-plugin/marketplace.json", "tests/evals.json"):
    try:
        json.loads((root / manifest).read_text(encoding="utf-8"))
    except Exception as exc:
        errors.append(f"{manifest}: {exc}")

text = (skill / "SKILL.md").read_text(encoding="utf-8")
match = re.match(r"^---\n(.*?)\n---\n", text, re.S)
if not match:
    errors.append("SKILL.md: no YAML frontmatter")
else:
    front = match.group(1)
    try:
        import yaml  # strict parsers (Codex, OpenCode) reject what Claude Code tolerates
        meta = yaml.safe_load(front)
        if not isinstance(meta, dict) or not meta.get("name") or not meta.get("description"):
            errors.append("SKILL.md: frontmatter must have name and description")
    except ImportError:
        print("WARN PyYAML not installed, strict YAML check skipped")
    except Exception as exc:
        errors.append(f"SKILL.md: invalid YAML frontmatter: {exc}")
    if not re.search(r"^name: simple-kafka-1c$", front, re.M):
        errors.append("SKILL.md: name must be simple-kafka-1c")
    desc = re.search(r"^description: \"?(.+?)\"?$", front, re.M)
    if not desc or len(desc.group(1)) > 1024:
        errors.append("SKILL.md: description missing or longer than 1024 chars")

for ref in sorted(set(re.findall(r"`(?:references/)?((?:examples/)?[\w-]+\.md)(?:#[^`]*)?`", text))):
    if ref == "SKILL.md":
        continue
    base = skill / "references"
    if not (base / ref).exists() and not (base / "examples" / ref).exists():
        errors.append(f"SKILL.md: missing reference {ref}")

for line in errors:
    print("ERROR", line)
print("OK" if not errors else f"{len(errors)} error(s)")
sys.exit(1 if errors else 0)
