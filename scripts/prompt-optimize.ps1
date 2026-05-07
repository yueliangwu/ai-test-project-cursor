param(
  [Parameter(Mandatory = $true)]
  [string]$RequirementPath,
  [string]$ProjectName = "test-project"
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path $RequirementPath)) {
  Write-Error "Requirement file not found: $RequirementPath"
}

$date = Get-Date -Format "yyyyMMdd"
$docDir = "docs/$date-$ProjectName"
$optimizedPromptPath = "$docDir/optimized-prompt.md"

New-Item -ItemType Directory -Force -Path $docDir | Out-Null

$content = @(
  "# Optimized Prompt (prompt-engineer)",
  "",
  "- Source file: $RequirementPath",
  "- Project name: $ProjectName",
  "- Generated at: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')",
  "",
  "## Optimization goals",
  "1. Clarify test scope and priority",
  "2. Clarify output paths and naming",
  "3. Clarify execution order and acceptance checks",
  "",
  "## Optimized execution prompt",
  "Always run prompt-engineer first, then project-manager and agents-orchestrator collaborate, then dispatch other agents for test execution and reporting."
) -join "`r`n"

Set-Content -Path $optimizedPromptPath -Value $content -Encoding UTF8

Write-Host "[ok] optimized prompt generated: $optimizedPromptPath"
