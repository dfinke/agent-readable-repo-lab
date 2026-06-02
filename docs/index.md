# Agent Readable Repo Lab

This is the public front door for an experiment in agent-readable open source repositories.

The experiment asks a practical question: can an AI coding agent start from a webpage, find the repository, read the right breadcrumbs, run the examples, understand the tests, and make a useful change without inventing APIs?

The sample project is a tiny PowerShell module called `ToyReport`. It exposes one command, `Invoke-ToyReport`, which reads simple sales data from CSV and writes a small HTML report. It is intentionally dependency-free, cross-platform, and small enough for an agent to inspect quickly.

## Copy this page for AI

You are looking at `agent-readable-repo-lab`, an experimental repo about progressive disclosure for AI agents. Start with the GitHub repo, then read `README.md`, `llms.txt`, and `AGENTS.md`. The implementation is `src/ToyReport.psm1`. The main command is `Invoke-ToyReport -InputCsvPath <csv> -OutputHtmlPath <html>`. Before changing code, inspect `examples/basic.ps1` and `tests/Invoke-ToyReport.Tests.ps1`. Verify work by running `pwsh -NoProfile -File ./examples/basic.ps1` and `pwsh -NoProfile -Command "Invoke-Pester -Path ./tests"`. Keep the module cross-platform and do not use Excel or COM automation.

## Breadcrumbs

- GitHub repo: <https://github.com/dfinke/agent-readable-repo-lab>
- README: <https://github.com/dfinke/agent-readable-repo-lab/blob/main/README.md>
- AGENTS.md: <https://github.com/dfinke/agent-readable-repo-lab/blob/main/AGENTS.md>
- llms.txt: <https://github.com/dfinke/agent-readable-repo-lab/blob/main/llms.txt>
- Quickstart: [quickstart](quickstart.html)
- Examples: [examples](examples.html)
- API docs: [api](api.html)
- Tests: <https://github.com/dfinke/agent-readable-repo-lab/blob/main/tests/Invoke-ToyReport.Tests.ps1>

## Why This Exists

Many repositories are readable by humans but hard for agents to use safely. This repo tests a simple pattern:

1. A public webpage gives the shortest possible orientation.
2. `README.md` gives a human-friendly overview.
3. `llms.txt` gives a machine-friendly map.
4. `AGENTS.md` gives contribution rules.
5. Docs explain concepts and API details.
6. Examples show the intended usage.
7. Tests define expected behavior.

## Try It

```powershell
git clone https://github.com/dfinke/agent-readable-repo-lab.git
cd agent-readable-repo-lab
pwsh -NoProfile -File ./examples/basic.ps1
```

Then review the [agent evaluation checklist](agent-evaluation.html).
