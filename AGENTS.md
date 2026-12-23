# ai-toolkit: Agent Instructions

These instructions are for changing ai-toolkit itself. In a project that holds it as a submodule, the project's own `AGENTS.md` applies instead.

## Shared Rules

At the start of every session, and again whenever your context is cleared or summarized, read [the shared agent rules](agent-rules/shared-rules.md) in full and follow them. Until you have, change, stage and commit nothing.

## Project Commands

- **Lint:** `./scripts/lint.sh`, which runs markdownlint on every Markdown file and ShellCheck on every shell script. It is also the full suite; there is no build, and no setup.
- **Allowed in Restrictive mode:** `./scripts/lint.sh`.

## Real Data

This repository is public. Never commit `.env` files, API keys, logs, or the names or details of private projects.

## Writing Standards

- **Readers are agents.** Give each rule one home, say when it applies, and link to it from elsewhere. Every word is read at the start of a session or before a step, so cut what does not change what an agent does.
- **For every project:** rules for one language or platform belong in the projects that use it. Never name those projects.
- **Spelling:** Canadian English.
- **Issues:** GitHub Issues.
- **Changing a heading** breaks links from projects. Search for its anchor here, and name the change in the pull request.

## Scripts

Scripts in `scripts/` run on the Bash 3.2 that ships with macOS. They start with `#!/usr/bin/env bash`, a header comment and `set -euo pipefail`, quote every expansion, print errors to standard error, and pass ShellCheck. They never print secrets or pass them as arguments.
