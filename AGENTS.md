# AGENTS.md

Instructions for AI coding agents working in this repo.

## Project Purpose

This repository tests whether agents can understand an open source project by following progressively richer breadcrumbs. The implementation project is `ToyReport`, a tiny PowerShell module that turns a sales CSV into an HTML report.

## Main Command

Use the existing command:

```powershell
Invoke-ToyReport -InputCsvPath ./examples/sales.csv -OutputHtmlPath ./report.html
```

Do not invent new public APIs unless the task explicitly requires one.

## Run Examples

From the repository root:

```powershell
pwsh -NoProfile -File ./examples/basic.ps1
pwsh -NoProfile -File ./examples/export-report.ps1
pwsh -NoProfile -File ./examples/agent-task.ps1
```

## Run Tests

The tests use Pester.

```powershell
pwsh -NoProfile -Command "Invoke-Pester -Path ./tests"
```

If Pester is not installed:

```powershell
pwsh -NoProfile -Command "Install-Module Pester -Scope CurrentUser -Force -SkipPublisherCheck"
```

## Important Paths

- `README.md`: Short human-facing overview.
- `llms.txt`: Agent-readable map and verification route.
- `docs/`: GitHub Pages site and expanded documentation.
- `src/ToyReport.psm1`: PowerShell module implementation.
- `examples/`: Runnable examples using sample data.
- `tests/`: Pester tests for expected behavior.
- `prompts/`: Prompts for evaluating agent discovery.

## Modification Rules

- Read `llms.txt` and relevant examples before changing implementation.
- Prefer extending examples before changing `src/ToyReport.psm1`.
- Add or update tests when behavior changes.
- Keep the project cross-platform: use `pwsh`, `Join-Path`, and .NET APIs that work on Windows, macOS, and Linux.
- Do not use Excel, COM automation, Windows-only paths, or machine-specific assumptions.
- Keep `Invoke-ToyReport` simple, readable, and dependency-free.
- Preserve the progressive-disclosure experiment: breadcrumbs should point agents toward docs, examples, and tests.
