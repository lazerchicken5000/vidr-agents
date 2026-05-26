# Install vidr-agents to $HOME\.claude\agents\
# Re-run after `git pull` to update.
# Run from PowerShell on the 3090 desktop.

$AgentsDir = Join-Path $HOME ".claude\agents"
$SourceDir = Join-Path $PSScriptRoot "agents"

if (-not (Test-Path $SourceDir)) {
  Write-Error "agents/ directory not found at $SourceDir"
  exit 1
}

if (-not (Test-Path $AgentsDir)) {
  New-Item -ItemType Directory -Path $AgentsDir -Force | Out-Null
}

$count = 0
Get-ChildItem -Path $SourceDir -Filter "*.md" | ForEach-Object {
  Copy-Item -Path $_.FullName -Destination $AgentsDir -Force
  Write-Host "  installed: $($_.Name)"
  $count++
}

Write-Host ""
Write-Host "Installed $count agents to $AgentsDir"
Write-Host "Claude Code will discover them automatically in the next session."
