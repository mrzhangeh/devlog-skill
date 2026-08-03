# 安装 devlog skill（Windows PowerShell）
# 用法: pwsh ./install.ps1
$ErrorActionPreference = 'Stop'
$skillFile = Join-Path $PSScriptRoot 'devlog\SKILL.md'

$targets = @(
  (Join-Path $HOME '.claude\skills\devlog'),
  (Join-Path $HOME '.config\opencode\skills\devlog')
)

foreach ($target in $targets) {
  New-Item -ItemType Directory -Force -Path $target | Out-Null
  Copy-Item -LiteralPath $skillFile -Destination (Join-Path $target 'SKILL.md') -Force
  Write-Host "OK  $(Join-Path $target 'SKILL.md')"
}

Write-Host '安装完成。重启 Claude Code / opencode 后生效。'
