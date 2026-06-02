# Quickstart

This project uses PowerShell 7 or later.

## Clone

```powershell
git clone https://github.com/dfinke/agent-readable-repo-lab.git
cd agent-readable-repo-lab
```

## Run the Basic Example

```powershell
pwsh -NoProfile -File ./examples/basic.ps1
```

The script imports `src/ToyReport.psm1`, reads `examples/sales.csv`, writes an HTML report to your temp directory, and prints the output path.

## Use the Module Directly

```powershell
Import-Module ./src/ToyReport.psm1 -Force
Invoke-ToyReport -InputCsvPath ./examples/sales.csv -OutputHtmlPath ./toy-report.html
```

## Run Tests

```powershell
pwsh -NoProfile -Command "Invoke-Pester -Path ./tests"
```

If Pester is missing:

```powershell
pwsh -NoProfile -Command "Install-Module Pester -Scope CurrentUser -Force -SkipPublisherCheck"
```
