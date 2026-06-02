# Agent Readable Repo Lab

This repo is a small experiment in progressive disclosure for AI coding agents.

It asks whether an agent can discover, understand, use, and safely modify an open source project by following breadcrumbs from a public webpage, `README.md`, `llms.txt`, `AGENTS.md`, docs, examples, and tests.

The sample project is a tiny cross-platform PowerShell module named `ToyReport`. It exposes one command, `Invoke-ToyReport`, which reads sales CSV data and writes a small HTML report without Excel or COM automation.

## Quickstart

```powershell
git clone https://github.com/dfinke/agent-readable-repo-lab.git
cd agent-readable-repo-lab
pwsh -NoProfile -File ./examples/basic.ps1
```

## Links

- Public landing page: <https://dfinke.github.io/agent-readable-repo-lab/>
- Coding-agent instructions: [AGENTS.md](AGENTS.md)
- Agent-readable repo map: [llms.txt](llms.txt)
- Examples: [examples/](examples/)
- Tests: [tests/Invoke-ToyReport.Tests.ps1](tests/Invoke-ToyReport.Tests.ps1)
