# Copies user-facing documentation of the SimpleKafka1C add-in into the skill's references/.
# Usage: ./scripts/sync-references.ps1 -ComponentRepo C:\path\to\Simple-Kafka_Adapter [-Ref v1.10.3]
# With -Ref the files are taken from that git ref (tag or branch), otherwise from the working tree.
param(
    [Parameter(Mandatory)][string]$ComponentRepo,
    [string]$Ref
)
$ErrorActionPreference = 'Stop'
# git writes UTF-8; without this PowerShell decodes its output with the OEM code page.
[Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$refs = Join-Path $PSScriptRoot '..\skills\simple-kafka-1c\references'

$files = 'connection', 'exceptionHandling', 'connection-errors', 'producer', 'consumer',
         'transactions', 'admin', 'acl', 'avro', 'protobuf', 'schema_registry', 'queues',
         'logging', 'statistic', 'problems' | ForEach-Object { "docs/$_.md" }
$files += 'auto_commit_off', 'modern_consumer', 'push_consumer', 'transactions_examples' |
    ForEach-Object { "docs/examples/$_.md" }

New-Item -ItemType Directory -Force (Join-Path $refs 'examples') | Out-Null
foreach ($f in $files) {
    $target = Join-Path $refs ($f -replace '^docs/', '')
    if ($Ref) {
        $text = git -C $ComponentRepo show "${Ref}:$f" | Out-String
        if ($LASTEXITCODE -ne 0) { throw "git show ${Ref}:$f failed" }
    } else {
        $text = Get-Content -Raw -Encoding utf8 (Join-Path $ComponentRepo $f)
    }
    $text = $text -replace "`r`n", "`n"
    [IO.File]::WriteAllText($target, $text, [Text.UTF8Encoding]::new($false))
}
Write-Host "references/ synced from $ComponentRepo $Ref"
