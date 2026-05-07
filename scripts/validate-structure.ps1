param(
  [string]$Root = "."
)

$ErrorActionPreference = "Stop"
$rootPath = Resolve-Path $Root

Write-Host "[check] workspace: $rootPath"

$requiredPaths = @(
  ".cursor",
  ".cursor/agents",
  ".cursor/agents/agents.yaml",
  ".cursor/skills",
  "config/config.yaml.example",
  "config/accounts.yaml.example",
  "test-cases",
  "reports",
  "README.md"
)

$missing = @()
foreach ($p in $requiredPaths) {
  $full = Join-Path $rootPath $p
  if (-not (Test-Path $full)) {
    $missing += $p
  }
}

if ($missing.Count -gt 0) {
  Write-Error ("缺少必要路径: " + ($missing -join ", "))
}

Write-Host "[ok] 目录结构校验通过"
exit 0
