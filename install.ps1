# Install devlog skill (Windows PowerShell 5.1 / 7+)
# Usage:
#   .\install.ps1                   # Install to ~/.agents/skills and detected tool dirs
#   .\install.ps1 -All              # Install to all supported user-level skill dirs
#   .\install.ps1 -Project <dir>    # Install to <dir>\.agents\skills\devlog
param(
  [switch]$All,
  [string]$Project
)

$ErrorActionPreference = 'Stop'
$skillFile = Join-Path $PSScriptRoot 'devlog\SKILL.md'

function Install-SkillTo {
  param([string]$TargetDir)
  New-Item -ItemType Directory -Force -Path $TargetDir | Out-Null
  $dest = Join-Path $TargetDir 'SKILL.md'
  Copy-Item -LiteralPath $skillFile -Destination $dest -Force
  Write-Host "OK  $dest"
}

if ($Project) {
  Install-SkillTo (Join-Path $Project '.agents\skills\devlog')
  Write-Host 'Done. Project-level devlog skill installed.'
  exit 0
}

# Always install to standard shared Agent Skills directory
Install-SkillTo (Join-Path $HOME '.agents\skills\devlog')

# Tool-specific directories: install if parent config exists, or when -All is set
$toolConfigs = @(
  @{ Parent = (Join-Path $HOME '.claude');          Target = (Join-Path $HOME '.claude\skills\devlog') },
  @{ Parent = (Join-Path $HOME '.config\opencode'); Target = (Join-Path $HOME '.config\opencode\skills\devlog') },
  @{ Parent = (Join-Path $HOME '.gemini\config');   Target = (Join-Path $HOME '.gemini\config\skills\devlog') },
  @{ Parent = (Join-Path $HOME '.zcode');           Target = (Join-Path $HOME '.zcode\skills\devlog') }
)

$matched = 0
foreach ($item in $toolConfigs) {
  if ($All -or (Test-Path -LiteralPath $item.Parent)) {
    Install-SkillTo $item.Target
    $matched++
  }
}

if ($matched -eq 0) {
  Install-SkillTo (Join-Path $HOME '.claude\skills\devlog')
  Install-SkillTo (Join-Path $HOME '.config\opencode\skills\devlog')
}

Write-Host 'Done. Restart your AI coding client to pick up the updated skill.'
