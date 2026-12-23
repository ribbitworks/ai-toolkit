# Agent Rules

How a project's coding agents reach the [standards](../standards/README.md). Cursor, Codex and Claude Code all read a project's `AGENTS.md`, which sends them to the shared rules here.

| File | How a project uses it | Purpose |
| --- | --- | --- |
| [shared-rules.md](shared-rules.md) | `AGENTS.md` links to it | What to read, and when |
| [project-AGENTS.md](project-AGENTS.md) | Copied to `AGENTS.md` at its root | Template for a project's own instructions |
| [user-CLAUDE.md](user-CLAUDE.md) | Copied to `~/.claude/CLAUDE.md` | Claude Code rules for every project on a machine |

## Installing in a Project

1. Add the submodule, as [Using the Standards in a Project](../standards/README.md#using-the-standards-in-a-project) describes.
1. Start `AGENTS.md` from the template, or add its Shared Rules section to an existing one. Fill in every `{placeholder}`.
1. Make `CLAUDE.md` load it, with the documents every session needs:

   ```text
   @AGENTS.md
   @vendor/ai-toolkit/agent-rules/shared-rules.md
   @vendor/ai-toolkit/standards/agent-workflow.md
   @vendor/ai-toolkit/standards/core-principles.md
   ```

1. Exclude `vendor/` from the project's linters and formatters.
1. Add `.tmp/` to `.gitignore`. Review files go there, and would otherwise count as unsaved work.
1. Remove `.cursor/rules/` files that repeat the shared rules. Keep only what `AGENTS.md` cannot express, such as rules for certain files.
