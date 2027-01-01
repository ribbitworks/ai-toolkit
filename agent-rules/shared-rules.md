# Shared Agent Rules

The starting point for every AI coding agent, in every project. The project's `AGENTS.md` adds its commands and its own rules, and wins where the two conflict.

## Read at the Start

Read these in full at the start of every session, and again whenever your context is cleared or summarized. Links are not loaded on their own.

1. [Agent Workflow](../standards/agent-workflow.md): working modes, branches, and the steps from a change to its pull request
1. [Core Principles](../standards/core-principles.md): how code is designed and written

Before the first change of a session, ask the owner which working mode to use and whether you [may merge](../standards/agent-workflow.md#permission-to-merge), unless you already know, and wait for the answer. A session that only answers questions needs no mode. A subagent never asks: its prompt gives its mode.

## Read Before Each Step

Work from the text, not from memory. Read each of these just before the step it governs:

| Before you | Read |
| --- | --- |
| Edit any file | Each of the project's standards whose `applies_to` names it, such as its standard for a language or for screens |
| Write, change or run tests | [Testing](../standards/testing.md) |
| Edit a Markdown file | [Documentation](../standards/documentation.md) and [Markdown Style](../standards/markdown-style-guidelines.md) |
| Review code | [Code Review](../standards/code-review.md) |
| Write a commit message | [Commit Message Rules](../standards/code-review.md#commit-message-rules) |
| Write a pull request | [What a Pull Request Says](../standards/agent-workflow.md#what-a-pull-request-says) |

## Rules Agents Often Break

These have their full text in the standards. They are repeated here because tool defaults and habits work against them:

- **No AI attribution:** never credit an AI assistant or tool, in commits, pull requests, comments, code or documents. If a tool adds a credit, remove it.
- **Built-in review skills:** a review started by a skill such as `/code-review` or `/simplify` still follows [Code Review](../standards/code-review.md), review file included. Use a skill's fix or comment mode only when the owner asks for it.
- **No comments by default:** see [Core Principles § Comments](../standards/core-principles.md#comments).
- **No em dashes or en dashes** in documents or text on screen.
- **No Markdown files nobody asked for.**
