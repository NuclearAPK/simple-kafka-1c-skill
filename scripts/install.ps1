# Installs the simple-kafka-1c skill for one or more coding agents.
# Usage: ./scripts/install.ps1 -Target claude|codex|opencode|dsh|all [-Project <path>]
# Without -Project the skill goes to the user-level folder of each agent,
# with -Project to the project-level folder inside that repository.
param(
    [Parameter(Mandatory)][ValidateSet('claude', 'codex', 'opencode', 'dsh', 'all')][string[]]$Target,
    [string]$Project
)
$ErrorActionPreference = 'Stop'
$name = 'simple-kafka-1c'
$source = Join-Path $PSScriptRoot "..\skills\$name"

$userDirs = @{
    claude   = @('.claude/skills')
    codex    = @('.agents/skills', '.codex/skills')   # Codex docs mention both locations
    opencode = @('.config/opencode/skills')
    dsh      = @('.dsh/skills')
}
$projectDirs = @{
    claude   = @('.claude/skills')
    codex    = @('.agents/skills')
    opencode = @('.opencode/skills')
}

if ($Target -contains 'all') { $Target = 'claude', 'codex', 'opencode', 'dsh' }
$base = if ($Project) { (Resolve-Path $Project).Path } else { $HOME }
$map = if ($Project) { $projectDirs } else { $userDirs }

foreach ($t in $Target) {
    if (-not $map.ContainsKey($t)) { Write-Warning "$t has no project-level skills folder, skipped (install without -Project)"; continue }
    foreach ($dir in $map[$t]) {
        $dest = Join-Path (Join-Path $base $dir) $name
        if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
        New-Item -ItemType Directory -Force (Split-Path $dest) | Out-Null
        Copy-Item -Recurse $source $dest
        Write-Host "$t -> $dest"
    }
}
