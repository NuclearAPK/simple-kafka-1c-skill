#!/usr/bin/env sh
# Installs the simple-kafka-1c skill for one or more coding agents.
# Usage: scripts/install.sh claude|codex|opencode|dsh|all [project-path]
# Without project-path the skill goes to the user-level folder of each agent.
set -eu
name=simple-kafka-1c
source="$(cd "$(dirname "$0")/.." && pwd)/skills/$name"
[ $# -ge 1 ] || { echo "usage: $0 claude|codex|opencode|dsh|all [project-path]" >&2; exit 2; }
targets=$1
[ "$targets" = all ] && targets="claude codex opencode dsh"
project=${2:-}

dirs_for() {
  if [ -n "$project" ]; then
    case $1 in
      claude) echo .claude/skills ;; codex) echo .agents/skills ;;
      opencode) echo .opencode/skills ;;
      dsh) echo "dsh: no project-level skills folder, skipped" >&2 ;;
      *) echo "unknown target: $1" >&2; exit 2 ;;
    esac
  else
    case $1 in
      claude) echo .claude/skills ;; codex) echo ".agents/skills .codex/skills" ;;
      opencode) echo .config/opencode/skills ;; dsh) echo .dsh/skills ;;
      *) echo "unknown target: $1" >&2; exit 2 ;;
    esac
  fi
}

base=${project:-$HOME}
for t in $targets; do
  for d in $(dirs_for "$t"); do
    dest="$base/$d/$name"
    rm -rf "$dest"
    mkdir -p "$base/$d"
    cp -R "$source" "$dest"
    echo "$t -> $dest"
  done
done
