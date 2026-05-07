param(
  [string]$AgentMap = ".cursor/agents/agents.yaml",
  [string]$Readme = "README.md"
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path $AgentMap)) { throw "Agent map not found: $AgentMap" }
if (-not (Test-Path $Readme)) { throw "README not found: $Readme" }

$lines = Get-Content -Path $AgentMap -Encoding UTF8
$rows = New-Object System.Collections.Generic.List[string]
$currentId = ""
$currentRole = ""
$skills = New-Object System.Collections.Generic.List[string]
$inSkills = $false

function Add-AgentRow {
  param([string]$id, [string]$role, [System.Collections.Generic.List[string]]$skillsRef, [System.Collections.Generic.List[string]]$rowsRef)
  if ([string]::IsNullOrWhiteSpace($id)) { return }
  $skillText = if ($skillsRef.Count -gt 0) { ($skillsRef -join ", ") } else { "-" }
  $rowsRef.Add("| $id | $role | $skillText |") | Out-Null
}

foreach ($line in $lines) {
  if ($line -match "^\s*-\s+id:\s+(.+)$") {
    Add-AgentRow -id $currentId -role $currentRole -skillsRef $skills -rowsRef $rows
    $currentId = $Matches[1].Trim()
    $currentRole = ""
    $skills = New-Object System.Collections.Generic.List[string]
    $inSkills = $false
    continue
  }
  if ($line -match "^\s*role:\s+(.+)$") { $currentRole = $Matches[1].Trim(); continue }
  if ($line -match "^\s*skills:\s*$") { $inSkills = $true; continue }
  if ($inSkills -and $line -match "^\s*-\s+(.+)$") { $skills.Add($Matches[1].Trim()) | Out-Null; continue }
}
Add-AgentRow -id $currentId -role $currentRole -skillsRef $skills -rowsRef $rows

$table = New-Object System.Collections.Generic.List[string]
$table.Add("| Agent | Role | Skills |") | Out-Null
$table.Add("|-------|------|--------|") | Out-Null
foreach ($r in $rows) { $table.Add($r) | Out-Null }
$tableText = ($table -join "`r`n")

$content = Get-Content -Path $Readme -Raw -Encoding UTF8
$startMarker = "<!-- AGENT_TABLE:START -->"
$endMarker = "<!-- AGENT_TABLE:END -->"
if (-not ($content.Contains($startMarker) -and $content.Contains($endMarker))) {
  throw "README markers not found. Add AGENT_TABLE markers first."
}

$pattern = "(?s)<!-- AGENT_TABLE:START -->.*?<!-- AGENT_TABLE:END -->"
$replacement = "<!-- AGENT_TABLE:START -->`r`n$tableText`r`n<!-- AGENT_TABLE:END -->"
$newContent = [regex]::Replace($content, $pattern, $replacement)
Set-Content -Path $Readme -Value $newContent -Encoding UTF8
Write-Host "[ok] synced"
