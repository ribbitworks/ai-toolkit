# Standards

Engineering standards for every project, written for AI coding agents. They hold for every language and platform. Rules for one language live in the projects that use it.

| Document | Covers |
| --- | --- |
| [Agent Workflow](agent-workflow.md) | Working modes, what only the owner decides, branches, the steps from a change to its pull request, tags, real data |
| [Core Principles](core-principles.md) | Reuse, SOLID, implementation rules, comments, neutral defaults |
| [Code Review](code-review.md) | Ratings, the review file, focus areas, commit message rules |
| [Testing](testing.md) | What to test and where, coverage, writing tests, proving a screen |
| [Documentation](documentation.md) | One fact in one place, keeping documents current, writing, frontmatter |
| [Markdown Style](markdown-style-guidelines.md) | Formatting and lint rules |

## Using the Standards in a Project

A project holds this repository as a git submodule, so it has one exact version and copies nothing:

```bash
git submodule add https://github.com/ribbitworks/ai-toolkit.git vendor/ai-toolkit
```

Then follow [Installing in a Project](../agent-rules/README.md#installing-in-a-project).

- **Getting the files:** run `git submodule update --init --recursive` after cloning, after adding a worktree, and after switching to or pulling a commit that moves the pointer. Without it the folder is empty or out of date. A branch from before the submodule shows the folder as untracked, which is not unsaved work.
- **Changing a shared rule:** change it here, through a pull request. **Must Not** edit the files inside a project's submodule.
- **Taking a newer version:** in a pull request of its own, run these and commit:

  ```bash
  git submodule update --init --remote vendor/ai-toolkit
  git add vendor/ai-toolkit
  ```

- **More than one copy:** tooling a project vendors may hold this repository too. The project's own `vendor/ai-toolkit/` applies.

### Replacing Copies

A project that copied these standards replaces the copies in one pull request:

1. Add the submodule, and follow the installing steps. The template's Shared Rules section replaces any pasted rules in `AGENTS.md`.
1. Compare each copy, and any rules pasted into `AGENTS.md` as `origin/main` has them, with the version here, rule by rule. Keep the project's own additions in `docs/standards/`, or propose them here.
1. List for the owner each rule that would be added, dropped or changed in meaning: what it says now, what it would say, and what an agent would do differently. Ask which current rules to keep, and wait for the answer, in Autonomous mode too. List those in `AGENTS.md`, as [What a Project Adds](#what-a-project-adds) describes.
1. Move a language folder among the copies, such as `swift/`, to `docs/standards/`. It belongs to the project, and there is no version of it here.
1. Delete the remaining copies, and update every link and `CLAUDE.md` import that pointed to them.

## What a Project Adds

The project's `AGENTS.md` and `docs/standards/` supply what these files leave open:

- **Commands:** setup, build, run, targeted tests, full suite and lint, and the read-only diagnostics allowed in Restrictive mode
- **Architecture:** layers, the direction of dependencies, and rules that never bend
- **Languages:** idioms, tools, test frameworks and review criteria for each one
- **Real data:** the kinds it must never hold
- **Documents:** which one owns which facts, where issues are kept, whether any are built into the product, and the variety of English used in them and on screen
- **Screens and speed:** design rules, manual tests and performance budgets, where it has them
- **Review focus areas** for its architecture and product

Where a project rule and a shared rule conflict, the project's wins. `AGENTS.md` lists it under Overrides of Shared Standards. Code that is only older than a shared rule is [debt](code-review.md#existing-code), not an override.
