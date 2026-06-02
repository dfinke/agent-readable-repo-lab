$ErrorActionPreference = 'Stop'

$repoRoot = Split-Path -Parent $PSScriptRoot
$modulePath = Join-Path (Join-Path $repoRoot 'src') 'ToyReport.psm1'
$inputCsvPath = Join-Path $PSScriptRoot 'sales.csv'
$outputHtmlPath = Join-Path ([System.IO.Path]::GetTempPath()) 'ToyReport-basic.html'

Import-Module $modulePath -Force

$report = Invoke-ToyReport -InputCsvPath $inputCsvPath -OutputHtmlPath $outputHtmlPath
Write-Host "Report written to $($report.FullName)"
