# Examples

All examples use `examples/sales.csv`.

## Basic

```powershell
pwsh -NoProfile -File ./examples/basic.ps1
```

This is the smallest working example. Start here before writing new scripts.

## Export Report

```powershell
pwsh -NoProfile -File ./examples/export-report.ps1
```

You can also pass a custom output path:

```powershell
pwsh -NoProfile -File ./examples/export-report.ps1 -OutputHtmlPath ./toy-report.html
```

## Agent Task

```powershell
pwsh -NoProfile -File ./examples/agent-task.ps1
```

This example is written as a smoke test an agent can run after reading the repo breadcrumbs.
