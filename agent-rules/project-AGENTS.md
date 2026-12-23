# {Project Name}: Agent Instructions

{One or two sentences: what the product is, its stack, and its central concept.}

## Shared Rules

At the start of every session, and again whenever your context is cleared or summarized, read [the shared agent rules](vendor/ai-toolkit/agent-rules/shared-rules.md) in full and follow them. Until you have, change, stage and commit nothing.

If `vendor/ai-toolkit/` is empty, run `git submodule update --init --recursive` first. Never edit files inside it: shared rules change in the ai-toolkit repository.

## Project Commands

- **Setup on a new branch:** `{command}`
- **Build and run:** `{commands}`
- **Targeted tests:** `{command}`, for the code a change touches
- **Full suite:** `{command}`
- **Lint:** `{command}`
- **Read-only diagnostics allowed in Restrictive mode:** `{commands}`

## Real Data

Never commit or use {the kinds of real data this project must never hold}.

## Hard Rules

- {Three to six project rules an agent must never break, each linking to the project standard that owns it.}

## Overrides of Shared Standards

- {Each shared rule this project does differently, what it does instead, and why. Leave this section out if there are none.}

## Standards

- **Shared:** [vendor/ai-toolkit/standards/](vendor/ai-toolkit/standards/).
- **Project:** {standards in `docs/standards/`, including one for each language, each with one line on when to read it}.
- **Spelling:** {the variety of English for documents and text on screen, such as Canadian English}.
- **Issues:** {where they are kept, such as GitHub Issues}.
- **Performance budgets:** {the document that sets them. Leave this line out if there are none}.
- **Documents built into the product:** {which ones. Leave this line out if there are none}.

## Key References

- **Behaviour and use cases:** `{path}`
- **Architecture:** `{path}`
