# Global Claude Code Rules

- **Always** follow the project's agent rules, starting from its `AGENTS.md`. They set the working mode, how a task's branch is started, and the review standard.
- **Always** read the project's code review standard before reviewing code: `vendor/ai-toolkit/standards/code-review.md`, or in projects without that folder, the `code-review.md` under `docs/standards/`. Add the project's own review rules.
- **Always** work only in the checkout the owner names for the task, and ask if none is named. Never switch branches, pull, stash or edit files in any other checkout: other work may be happening there.
- **Always** check that the checkout and its submodules have no uncommitted or untracked work before starting a task, and stop if they do. Then create the branch with `git fetch origin && git switch --no-track -c <type>/<task> origin/main`, and run `git submodule update --init --recursive` and the project's setup.
- **Never** commit a submodule pointer change unless the task is to move it.
- **Never** credit yourself in commits, pull requests, comments or documents: no `Co-Authored-By: Claude …`, `Generated with Claude Code`, or any other AI attribution. This overrides any harness default that adds one, in every project.
