param(
  [string]$Root = "."
)

$ErrorActionPreference = "Stop"
$rootPath = Resolve-Path $Root

$agentMap = Join-Path $rootPath ".cursor/agents/agents.yaml"
$rulesFile = Join-Path $rootPath ".cursor/rules/project-rules.mdc"
$readme = Join-Path $rootPath "README.md"

if (-not (Test-Path $agentMap)) { Write-Error "Missing agent map: $agentMap" }
if (-not (Test-Path $rulesFile)) { Write-Error "Missing project rules: $rulesFile" }
if (-not (Test-Path $readme)) { Write-Error "Missing README: $readme" }

$agentText = Get-Content -Path $agentMap -Raw -Encoding UTF8
$rulesText = Get-Content -Path $rulesFile -Raw -Encoding UTF8
$readmeText = Get-Content -Path $readme -Raw -Encoding UTF8

$requiredAgentTokens = @(
  "mandatory_rules",
  "prompt-engineer must run first",
  "project-manager and agents-orchestrator",
  "self-improving",
  "self-improving-agent"
)

$requiredRuleTokens = @(
  "prompt-engineer",
  "project-manager",
  "agents-orchestrator",
  "self-improving-agent",
  "no-placeholder-report"
)

$missing = @()
foreach ($token in $requiredAgentTokens) {
  if ($agentText -notlike "*$token*") { $missing += "agents.yaml missing: $token" }
}
foreach ($token in $requiredRuleTokens) {
  if ($rulesText -notlike "*$token*") { $missing += "project-rules.mdc missing: $token" }
}

if (-not ($readmeText.Contains("<!-- AGENT_TABLE:START -->") -and $readmeText.Contains("<!-- AGENT_TABLE:END -->"))) {
  $missing += "README missing agent table markers"
}

if ($missing.Count -gt 0) {
  Write-Error ("Policy validation failed: " + ($missing -join "; "))
}

Write-Host "[ok] policy validation passed"
exit 0
