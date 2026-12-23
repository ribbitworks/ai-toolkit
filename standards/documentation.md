---
title: "Documentation"
category: "Standards"
audience: "AI Coding Assistant"
applies_to: ["**/*.md"]
dependencies: ["markdown-style-guidelines.md"]
last_updated: "2026-12-23"
---

# Documentation

How a project's documents are written and kept current. Formatting is in [Markdown Style](markdown-style-guidelines.md).

## One Fact, One Place

- **Must** record each fact in one document, and link to it from the others.
- **Must** keep the project's list of which document owns which facts current when documents are added, split or removed.
- Summaries for outside readers may repeat facts. List them as exceptions, and keep them consistent.
- Keep an open question in the document that will own its answer.

## Kept Current

- **Must** update every document a change makes untrue, incomplete or out of date, in the same change. Check the README, setup steps, commands, architecture, decisions, use cases, user guides, roadmap and issues.
- **Must Not** describe unshipped behaviour as done. Mark deferred and partial features.
- Known problems, deferred work and accepted findings go where the project keeps its issues, and nowhere else, once [the owner approves](agent-workflow.md#what-only-the-owner-decides) each one. Close or remove each one a change resolves. `Fixes #n` goes in the pull request, never in commits or comments.

## Who a Document Is For

- **Project documents** are written for people. Directions to AI agents go only in `AGENTS.md` and in standards written for agents.
- **Product documents,** such as briefs, use cases and user guides, say **what** the product does for the person using it. They never name types, functions, storage or frameworks. User guides also follow the project's tone guide, where it has one.
- **Architecture and design documents** say **how:** parts, boundaries, dependencies and patterns.

## Writing

- **One thing in each sentence,** in short, plain words.
- **No walls of text:** a paragraph, list item or table cell **Must Not** pass about three sentences or 60 words. Use numbered steps for a sequence, bullets for a set, and a table for a comparison.
- **Rules are commands:** use **Must** and **Must Not**, never "should probably" or "consider".
- **Say when a rule applies,** and what to do when it cannot be followed.
- **Punctuation:** no emoji, em dashes or en dashes. Write ranges with "to".
- **Spelling:** use the variety of English the project names. If it names none, ask the owner once, and record the answer in `AGENTS.md`.
- **Paths:** give the full path from the repository root, such as `docs/design/data-model.md`.
- **Links:** the text says what the target is, never "here" or "this".
- **Examples:** use generic names such as `TargetEntity`, so they are not copied as real code.
- **Diagrams:** use Mermaid, not images.

## Files

- **Must Not** add a document nobody asked for, unless the change needs it.
- Extend the document that owns the topic. Create one only for a distinct concept, pattern or feature.
- Name files in kebab-case, without abbreviations, such as `data-model.md`. Name a how-to guide after its task.
- Split a document past about 500 lines.

## Frontmatter

Standards, architecture, domain and design documents start with it. README files, user guides and documents for outside readers may leave it out.

```yaml
---
title: "Service Layer Architecture"
category: "Architecture"
audience: "Contributors"
applies_to: ["src/domain/**"]
dependencies: ["docs/design/data-model.md"]
last_updated: "2026-11-01"
---
```

- `category`: `Standards`, `Architecture`, `Domain`, `Guide`, `How-To`, `Design` or `Index`
- `audience`: `Contributors`, or `AI Coding Assistant` for a document written for agents
- `applies_to`: the files it governs. Agents use this to decide what to read
- `dependencies`: documents to read with it. Leave it out when there are none
- `last_updated`: `YYYY-MM-DD`

## What Each Kind of Document Holds

- **Pattern or architecture:** why the pattern exists, its **Must** and **Must Not** rules, a short example of doing it right, and common mistakes with their fixes
- **Domain:** each concept and its purpose, what must always hold, and how the concepts relate
- **Guide or how-to:** what is needed first, the steps, and how to confirm it worked
- **Decision record:** its status and date, the context, the decision, its consequences, and the alternatives rejected. A reversed decision is a new record that replaces the old one
