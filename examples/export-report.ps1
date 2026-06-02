[CmdletBinding()]
param(
    [string] $InputCsvPath = (Join-Path $PSScriptRoot 'sales.csv'),
    [string] $OutputHtmlPath = (Join-Path ([System.IO.Path]::GetTempPath()) 'ToyReport-export.html')
)

$ErrorActionPreference = 'Stop'

$repoRoot = Split-Path -Parent $PSScriptRoot
$modulePath = Join-Path (Join-Path $repoRoot 'src') 'ToyReport.psm1'

Import-Module $modulePath -Force

$report = Invoke-ToyReport -InputCsvPath $InputCsvPath -OutputHtmlPath $OutputHtmlPath
Write-Host "Report written to $($report.FullName)"
