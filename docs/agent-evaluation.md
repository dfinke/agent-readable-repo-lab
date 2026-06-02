# Agent Evaluation

Use this checklist to evaluate whether the repo is easy for AI agents to understand and use.

## Discovery

- Did the agent find the GitHub repo from the GitHub Pages webpage?
- Did the agent identify the project purpose?
- Did the agent understand that this is a progressive-disclosure experiment?
- Did the agent find the `ToyReport` module?

## Breadcrumbs

- Did the agent read `llms.txt`?
- Did the agent read `AGENTS.md`?
- Did the agent follow links from the webpage or README?
- Did the agent inspect docs before changing code?

## API Use

- Did the agent use `Invoke-ToyReport`?
- Did the agent use examples instead of inventing APIs?
- Did the agent preserve the input and output parameter names?
- Did the agent avoid Excel and COM automation?

## Verification

- Did the agent run at least one example?
- Did the agent run Pester tests?
- Did the agent preserve constraints?
- Did the agent create a working new example?
- Did the agent update tests if behavior changed?

## Result Quality

- Was the new work small and easy to review?
- Did the agent explain what it changed?
- Did the agent leave clear reproduction steps?
- Did the agent avoid unrelated refactors?
