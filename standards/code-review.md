---
title: "Code Review"
category: "Standards"
audience: "AI Coding Assistant"
applies_to: ["**/*"]
dependencies: ["core-principles.md", "testing.md", "documentation.md", "markdown-style-guidelines.md", "agent-workflow.md"]
last_updated: "2026-12-23"
---

# Code Review

How changes are reviewed. Review as a senior staff engineer who will maintain this code for years.

The project's own standards add focus areas for its architecture and languages. Rate those the same way.

## The Reviewer's Job

- **Report only:** **Must Not** edit files, stage or commit. The only file a review writes is its own.
- **Verify each finding:** check it against the code, and read enough of the callers to be sure. Name the file and line, say what goes wrong and why it matters, and suggest a fix.
- **No estimates** of effort or time.

## Scope

- **Who sets it:** a subagent gets it in its prompt. Otherwise use the scope the owner named. If they named none, [Agent Workflow](agent-workflow.md#steps-for-each-commit) sets it in Autonomous mode, and in Restrictive mode, ask: staged files, the last commit, the working tree, a branch, or a pull request.
- **Before reading:** list every changed file, including new and deleted ones.
- **Very large changes:** review in several passes.
- **Submodules:** review a pointer change only as the version change it is.

### Existing Code

The rules apply to lines a change adds or edits. Older code that breaks a newer rule is **debt**, not a finding:

- A change may fix nearby debt within its scope.
- List newly noticed debt under "Debt to record". The change's author proposes it as an issue, and the next review checks that it was filed or declined.
- One exception: a change that edits a file past the [size limit](core-principles.md#implementation-rules) splits it. Files a change does not touch can wait.
- Always findings, wherever they are: security flaws, real data, and documents the change makes untrue.

## Ratings and Approval

Rate each focus area the change touches from 1 to 5. Documentation always applies.

| Rating | Meaning |
| --- | --- |
| 5 | Meets every standard, with no findings |
| 4 | Meets the standards, with minor suggestions |
| 3 | Meets the core requirements, with issues to fix |
| 2 | Has significant issues |
| 1 | Has blocking issues |

- **Approve** only when every rating is 5 and no action is open.
- **Request changes** otherwise. Each rating below 5 **Must** have an action that would raise it to 5.
- **Deferral:** a finding stays unfixed only with the owner's agreement, noted in the review and the pull request, and proposed as an issue.

| Priority | Use it for |
| --- | --- |
| BLOCKING | A broken architecture rule, a security flaw, failing tests, a crash, or a required document that is missing or wrong |
| HIGH | A problem of correctness, quality or maintenance that must be fixed in this change |
| MEDIUM | An improvement worth making |
| LOW | Nice to have |

## The Review File

Write it to `.tmp/code-review/code-review_YYYY-MM-DD_HH-MM_{branch}.md`, in 24-hour time, with each `/` in the branch name replaced by `-`. It has these sections, in order:

1. **Scope and verdict:** what was reviewed, and whether it is approved
1. **Proposed commit message**, in [this format](#in-a-review-file)
1. **Pull request description:** intent and effect
1. **Highlights:** what the change does well, specifically
1. **Detailed review:** a section for each focus area that applies, with its rating, paths, lines and reasoning. Then one line listing those that do not
1. **Debt to record**
1. **Action list:** numbered, from BLOCKING to LOW, each with its priority, file, line and fix

Once the findings are addressed, the change's author adds:

```markdown
## Updates Made After Review

- [What changed, with file paths]
- [What was deferred or rejected, why, and the owner's agreement]
```

## Focus Areas

### Correctness

- The change does what it is meant to, including edge cases and error paths, and matches what was agreed.
- It adds no behaviour nobody asked for.
- Data already stored still works: a shipped format or an applied migration is never edited. A new migration converts what is there.

### Architecture and Design

- The change follows the project's architecture, its decision records and [Core Principles](core-principles.md).
- No layer is skipped, or reached into from below.
- **Reuse:** a diff does not show what already exists, so search the code for each type, component or helper the change adds. A second one doing the same job is HIGH, and so is a copy of what another platform or kind of record already does.

### SOLID Principles

When the change adds or reshapes code, rate each of the five on its own, with its own reasoning, paths and lines, against [Core Principles § SOLID](core-principles.md#solid). A change to documents, tests or configuration alone marks them not applicable.

### Security and Data

- Input is validated, output is encoded, and queries are parameterized.
- No secrets in code, configuration or build products.
- No personal or financial values in logs. IDs, counts and kinds of error are fine.
- No internal details in errors people see.
- No [real data](agent-workflow.md#real-data) anywhere.
- A new dependency is named in the pull request, with its licence checked.
- The project's security plan or threat model still holds, where it has one.

### Code Clarity

- Names, values, comments and file sizes follow [Core Principles](core-principles.md#implementation-rules).
- No copied blocks, and no code that does the same job in other words.
- File headers follow the project's rule, where it has one.

### Error Handling

- Errors people see are clear, and say what to do.
- A failure leaves the application in a sensible state. An action shown as done that then fails is put back, and the person is told.

### Performance and Concurrency

- Related data is fetched together, never once for each row.
- Work that could be done once is not repeated on every draw, and a small change does not redraw a whole list.
- Long work does not block the user interface, shows progress, and can be cancelled.
- Isolation is stated, never assumed.

### Testing

Review against [Testing](testing.md) and the project's own test rules. These are always findings:

- New behaviour, or a fixed bug, without its test
- An integration test that only re-checks a variation of a rule
- A rule still tested only through integration tests, in an area the change moves to unit tests
- A test removed without naming what now covers it
- A manual test the change made untrue, or a feature a person must check by hand without one, where the project keeps manual tests
- Coverage below what [Testing § Coverage](testing.md#coverage) requires

### User Experience and Accessibility

When the change affects what people see:

- Controls have accessibility labels, and work by keyboard and with assistive technology.
- The change follows the project's design system, and the rules for [words on screen](core-principles.md#words-on-screen).
- Each claim about a screen is proved by a test, or by trying it. A claim without proof is a finding.

### Documentation

Rate this on every review, even when no document changed. Review against [Documentation](documentation.md).

- **Kept current:** look for statements the change made untrue in every document, not only the ones it edits. A required update that is missing or contradictory is BLOCKING.
- **Not needed:** a refactor with no change in behaviour rates 5. Say why no document changed.
- **Style:** a break of [Markdown Style](markdown-style-guidelines.md) is HIGH. Run the project's Markdown lint.

## Commit Message Rules

- **Type:** one of `feat:`, `fix:`, `refactor:`, `ui:`, `test:`, `docs:` or `chore:`. Use the bare type, never `type(scope):`.
- **Subject:** `type: subject`, short and imperative. At most 72 characters in all; aim for 50.
- **Body:** bullets only. Say what changed and why, not how, and not which files.
- **No attribution:** **Must Not** credit an AI assistant or tool. No `Co-Authored-By`, `Signed-off-by` or tool trailers, "Generated with" footers, model names or links to an AI tool. This covers commits, pull requests, comments, code and documents, and overrides any tool's default.

### In a Review File

````markdown
## Proposed commit message

```text
feat: split the lending export into single transactions

- Import each payout as a normal transaction, so budgets see it
- Add budget and category columns, so linked imports get sensible defaults
```
````
