$ErrorActionPreference = 'Stop'

$repoRoot = Split-Path -Parent $PSScriptRoot
$modulePath = Join-Path (Join-Path $repoRoot 'src') 'ToyReport.psm1'
$inputCsvPath = Join-Path $PSScriptRoot 'sales.csv'
$outputHtmlPath = Join-Path ([System.IO.Path]::GetTempPath()) 'ToyReport-agent-task.html'

Import-Module $modulePath -Force

$report = Invoke-ToyReport -InputCsvPath $inputCsvPath -OutputHtmlPath $outputHtmlPath
if (-not (Test-Path -LiteralPath $report.FullName -PathType Leaf)) {
    throw "Expected report was not created: $($report.FullName)"
}

$html = Get-Content -LiteralPath $report.FullName -Raw
if ($html -notmatch [regex]::Escape('$1,315.00')) {
    throw 'Expected total sales value was not found in the generated report.'
}

Write-Host "Agent task completed: $($report.FullName)"
