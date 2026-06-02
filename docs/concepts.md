# Concepts

## Progressive Disclosure

Progressive disclosure means the repo gives agents the right amount of context at each step instead of forcing them to inspect everything at once.

In this repo:

- The GitHub Pages site is the public front door.
- `README.md` gives a short human overview.
- `llms.txt` gives agents a direct map.
- `AGENTS.md` gives contribution rules.
- Docs explain the project in more detail.
- Examples demonstrate the intended API.
- Tests define the behavior agents should preserve.

## Agent-Readable Repositories

An agent-readable repository should answer a few questions quickly:

- What is this project?
- Where should I start?
- What public API already exists?
- What examples should I copy?
- How do I verify my work?
- What constraints must I preserve?

## Why ToyReport Is Small

`ToyReport` is intentionally tiny. The goal is not to build a full reporting system. The goal is to make project discovery and safe modification easy to evaluate.
