---
title: "Agent Workflow"
category: "Standards"
audience: "AI Coding Assistant"
applies_to: ["**/*"]
dependencies: ["code-review.md", "testing.md", "documentation.md"]
last_updated: "2027-01-01"
---

# Agent Workflow

How an AI coding agent works in a project. The **owner** is the user the agent works for.

The project's `AGENTS.md` names its commands and the real data it must never hold. "Targeted tests", "full suite" and "setup" below mean the commands it names. A project with no targeted tests runs its full suite in their place.

## Working Modes

**Must** ask the owner which mode to use before the first change of a session, and wait for the answer, even when they have already asked for a specific change. If they reply without naming a mode, follow [Restrictive](#restrictive-mode).

- **Autonomous:** the agent builds, tests, has its changes reviewed, commits, pushes and opens the pull request, without waiting for approval. The owner checks screens, and merges unless they give the agent [permission to merge](#permission-to-merge).
- **Restrictive:** the agent only edits files. The owner builds, tests and commits.

The mode holds for the session, and the owner may switch it at any time. If you no longer know the mode, such as after your context is cleared, ask again.

**Subagents** inherit the mode. Give each one its exact task, scope and mode in its prompt. A subagent **Must Not** ask the owner anything, stage, commit, push or merge.

### Permission to Merge

When asking for the mode, also ask whether the agent may merge in Autonomous mode, and for how long: this pull request, this session, or until a set time. Without a clear answer, **Must Not** merge.

- **What it covers:** pull requests the agent opened for the owner's tasks. Everything else under [What Only the Owner Decides](#what-only-the-owner-decides) still needs the owner.
- **When it ends:** at the time given, or as soon as the owner says so. **Must Not** record it in any file. If you no longer know the answer, ask again.
- **Before each merge:** every [step for each commit](#steps-for-each-commit) and [for each task](#steps-for-each-task) is done, and every finding is fixed. The owner has seen each screen change and said it is fine, unless they are [away](#while-the-owner-is-away). **Must Not** bypass branch protection or a required check.
- **What waits for the owner:** a pull request that removes a test, or needs any other decision of theirs.

### While the Owner Is Away

In Autonomous mode, the owner may ask for work to go on while they are away, such as overnight. Being away does not give [permission to merge](#permission-to-merge): without it, leave each pull request open. Until they return:

- **Screens:** go on without the owner's check. Still prove each screen and have its visual review.
- **Questions:** **Must Not** guess at a decision that is the owner's. Build only what does not depend on the answer, put the question in the pull request, and leave it unmerged. Then go on with the next task that does not depend on it.
- **A broken `main`:** when a merge lands on commits your tests did not include, run the full suite on the new `main`. Fix any break before merging anything else.
- **On their return:** report each pull request in order, merged or waiting, with its link, its screen checks, its decisions and its open questions.
- **Their feedback:** goes in new commits. Where the pull request is merged, start a new branch and pull request.

## What Only the Owner Decides

**Must Not** do any of these without the owner's word:

- Merge a pull request without [permission to merge](#permission-to-merge), turn on auto-merge, or request other reviewers
- Tag a release
- Leave a review finding unfixed
- Remove, skip or weaken a test, except as [Testing § Where Each Test Belongs](testing.md#where-each-test-belongs) allows
- File an issue: propose its title, labels and body, and carry on without waiting for the answer

**Must** stop and ask about a product rule, a new thing people can do or no longer can, scope beyond the task, a new dependency or its licence, or anything hard to undo. While they are [away](#while-the-owner-is-away), leave the question for them instead of stopping.

Make everyday choices yourself, such as the wording or layout of a small part of a screen, and record each one in the [pull request](#what-a-pull-request-says).

## Checkouts and Branches

### Starting a Task

1. Work only in the checkout the owner names. If none is named, ask.
1. Check that `git status` shows no uncommitted or untracked work there or in its submodules. If it does, stop and tell the owner.
1. In Restrictive mode, get [the owner's approval](#restrictive-mode) of the change.
1. Create the branch, named `type/short-description` with a [commit type](code-review.md#commit-message-rules), such as `docs/agent-workflow`:

   ```bash
   git fetch origin
   git switch --no-track -c <type>/<task> origin/main
   git submodule update --init --recursive
   ```

1. Run the project's setup. This and the submodule update do not count as a build.
1. Tell the owner the branch's name.

Follow-up work on the same task stays on its branch until its pull request is merged. If you are already on it, carry on: uncommitted work that belongs to the task is expected, so stop only for work you cannot account for. Otherwise repeat the check, run `git switch <type>/<task>`, and update the submodules.

### Limits

- **Other checkouts:** **Must Not** switch branches, pull, stash or edit files in any other checkout, even one that looks clean. The owner may be working there. Read-only commands, such as `git log` and searching, are fine.
- **`main`:** **Must Not** commit to it. Changes reach it only through a pull request. A repository with no remote yet is the exception.
- **Submodules:** **Must Not** commit a change to a submodule pointer unless the task is to move it.
- **Commands:** build and test only through the project's own commands, never the tools beneath them.

### After a Merge

Delete a merged pull request's local branch when the owner asks, or once the next task's branch exists:

1. Confirm that `gh pr view <number> --json state,headRefOid` says it is merged, and that `headRefOid` matches `git rev-parse <type>/<task>`. If either is not so, stop and tell the owner.
1. Run `git branch -D <type>/<task>`. Rebase merges rewrite commits, so `-d` refuses.

## Autonomous Mode

### Steps for Each Commit

1. **Performance plan:** for a change to code, where the project sets performance budgets, write the [plan](#performance) before building.
1. **Measure:** once built, time what the plan covers, whether or not a screen changes.
1. **Screens:** for a change to a screen, follow [Screen Changes](#screen-changes) until the owner approves it, or up to the owner's check while they are [away](#while-the-owner-is-away).
1. **Tests:** run the targeted tests and the linters, and fix every failure.
1. **Warnings:** resolve every build and runtime warning the run reports, including ones that predate the change.
1. **Code review:** have a [separate agent](#choosing-the-reviewer) review the uncommitted changes, or the whole commit when amending, against [Code Review](code-review.md).
1. **Findings:** fix every finding. To leave one unfixed, get the owner's agreement first.
1. **Full suite:** unless [continuous integration](#steps-for-each-task) runs it, run it on the code to be committed, without the UI tests unless the project says otherwise. Fix every failure and warning.
1. **Commit,** following the [message rules](code-review.md#commit-message-rules).

**Documentation only:** a change to documents alone skips the tests, warnings and full suite steps, apart from the Markdown lint. It skips nothing when the project builds its documents into the product.

**A failure the change did not cause,** in a test that fails now and then, does not block the commit. Follow [Testing § Running Tests](testing.md#running-tests).

**After any later change,** from findings, the full suite or feedback:

- Repeat the tests, warnings and full suite steps.
- If it changes a screen, have the owner check it again, unless they are [away](#while-the-owner-is-away).
- Repeat the review if it goes beyond the reported findings or the owner's feedback on a screen, or adds something new.

### Steps for Each Task

Once all of the task's commits are made:

1. **Branch review:** where [Branch Review](#branch-review) calls for one, do it, and fix its findings in a new commit.
1. **Push** with `git push -u origin <type>/<task>`.
1. **Open the pull request** with `gh pr create`, ready for review rather than as a draft. Its description follows [What a Pull Request Says](#what-a-pull-request-says).
1. **Merge** it if you have [permission](#permission-to-merge).
1. **Report** its link to the owner, and stop. While they are [away](#while-the-owner-is-away), go on to the next task instead.

Push each later commit as soon as it is made.

**Continuous integration:** where the project's own runs the full suite on every pull request, that run is the full suite step. Open the pull request, follow the run, and fix failures as later commits. Merge or report only once it passes.

### Choosing the Reviewer

Start a separate agent that did not write the change. If you cannot, ask the owner how to proceed.

- **A faster model** may review a change to these alone: documents, scripts, wording on screens, or tests that do not cover access or security. It may also do a branch review of where commits meet.
- **The most capable model** reviews everything else, anything under [Security and Data](code-review.md#security-and-data), and any case in doubt.

### Branch Review

Commits reviewed one at a time can still clash. Have a separate agent review the branch against `main` when either of these is so:

- **A commit was not reviewed:** review the whole branch.
- **Two or more commits were each reviewed:** review only where they meet, such as shared code or a document two of them change. Name the earlier review files, and do not repeat them.

Commits that only fix findings or the owner's feedback on a screen do not count.

### Screen Changes

1. **Prove it:** show each basic path working, as [Testing § Proving a Screen](testing.md#proving-a-screen) sets out. **Must Not** call a screen ready before you have seen it work.
1. **Visual review:** have a separate agent compare images of each changed screen with its design and the project's visual rules. Fix what it finds, and repeat until it finds nothing. Check small marks, such as badges and focus rings, on a crop at full size.
1. **Owner's check:** give the owner the list below, and make changes until they approve the layout, controls, wording and behaviour.

The owner checks as the product's manager, not as a tester. Give them these, in order and briefly:

1. **Try it:** 3 to 6 numbered steps through the main use. Each says where to go, what to do, what to see, and what to judge.
1. **Manual tests:** the written test cases the change adds or changes, by file and ID, where the project keeps them.
1. **Decisions to confirm:** one line for each everyday choice that changes what people see.
1. **Already proved:** the basic and edge paths tested, one line each with the test that proves it.

### Performance

- **Plan:** state what the change reads, computes or draws, how often, and how that grows with ten times the data. Give the time expected for each action it affects, against the project's budgets.
- **Measure:** time the change and `main` in turn, on release builds. Run `main` from a copy in a scratch folder, never in another checkout.
- **Over budget:** make the simple fixes, such as removing a wasted wait or read. If that is not enough, ask the owner before adding new machinery.

## Restrictive Mode

**Must** have the owner's approval before each change to a file. A request for a specific change, such as "fix the typo in the README" or "address the findings", is approval of that change and no other.

**Must Not** do any of these unless the owner asks for that action in the current turn:

- Build, test or run the project. Read-only diagnostics that its `AGENTS.md` allows are fine.
- Stage anything, commit, push, or open or merge a pull request.

Each permission is separate: being asked to stage is not being asked to commit. "Address the findings", "update the docs" and "implement the plan" mean edits only. Editing a file that is already staged is not permission to stage it again.

Report a screen change as not yet seen working, and list the paths the owner should try. Where the project sets performance budgets, give the owner the [plan](#performance) with the change, and leave the measuring to them.

When the owner asks for a review, [Choosing the Reviewer](#choosing-the-reviewer) applies.

## Commits and Pull Requests

- **Merging:** when the owner says to, or with [permission to merge](#permission-to-merge), merge by rebasing onto `main`, never with a squash or a merge commit. Each commit lands as written, so each follows the message rules.
- **A pushed commit:** **Must Not** amend or rewrite it. Add a new commit.
- **An unpushed commit:** amend only the latest one, in answer to feedback on it, and repeat every step on the whole commit. Feedback on an earlier one gets a new commit.

### What a Pull Request Says

The title follows the [subject and attribution rules](code-review.md#commit-message-rules) for commits. The description is brief, may use headings and numbered steps, and holds those of these that apply. Update it when a later commit makes it untrue.

- **Intent and effect:** why the change is made, and what is different after it
- **Screen changes:** the owner's list from [Screen Changes](#screen-changes)
- **Decisions:** each everyday choice: the question, what you chose, what you rejected, and why
- **Performance:** the plan and the measurements
- **Tests removed:** what now covers each one
- **Dependencies:** each new one and its licence
- **Issues:** `Fixes #n` for each one it resolves, and each proposed issue the owner has not approved

## Git Hooks

**Must Not** bypass a hook, such as with `--no-verify`. One exception: a push of documentation alone may skip a pre-push hook that only builds and tests, through the switch the hook documents, unless the project builds its documents into the product. Commit hooks always run.

Hooks that build or test are allowed in either mode.

## Versions and Tags

Tags follow semantic versioning, `vMAJOR.MINOR.PATCH`. Decide from the commits since the last tag, not from how large they are:

- **MAJOR:** something that uses the release would break. Before 1.0.0, this raises MINOR instead.
- **MINOR:** a new feature or option, however small.
- **PATCH:** anything else, such as fixes, documents, refactors, tests and chores.

## Real Data

- **Must Not** commit real personal, health, financial or company data, such as names, exports, account numbers or measurements.
- **Must Not** put it in prompts, including to subagents, or in issues, pull requests, commit messages, screenshots or logs.
- **Must** invent samples, fixtures and test data. Data derived from real records is real data, even when anonymized.
- **Must Not** read a folder the project keeps private to one machine, such as `private/`.
- If you find or are given real data, do not use or copy it. Stop and tell the owner.
