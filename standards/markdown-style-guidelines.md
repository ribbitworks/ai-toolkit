---
title: "Markdown Style"
category: "Standards"
audience: "AI Coding Assistant"
applies_to: ["**/*.md"]
dependencies: ["documentation.md"]
last_updated: "2026-12-23"
---

# Markdown Style

How every Markdown file is formatted. What it says is covered in [Documentation](documentation.md). Run the project's Markdown lint after editing.

| Element | Rule | Lint |
| --- | --- | --- |
| Headings | A blank line before and after | MD022 |
| Headings | No skipped levels | MD001 |
| Headings | No two the same in one document: "Account Detail View" and "Account Edit View", not "View" twice | MD024 |
| Headings | No punctuation at the end | MD026 |
| Headings | No numbers or letters in front, such as "1. Section" | None |
| Lists | A blank line before and after | MD032 |
| Lists | `-` for bullets, with one space after the marker | MD004, MD030 |
| Lists | One numbering style in a list: all `1.`, or `1.`, `2.`, `3.` | MD029 |
| Lists | Items nested under `-` start two spaces in | MD007 |
| Lists | Items nested under `1.` start three spaces in | None |
| Code blocks | A blank line before and after | MD031 |
| Code blocks | A language after the opening fence, or `text` when none fits | MD040 |
| Links | `[text](url)`, never a bare address | MD034 |
| Spacing | No trailing spaces, no tabs, and one blank line at a time | MD009, MD010, MD012 |
| End of file | Exactly one newline | MD047 |

**Line length** is not limited (MD013 is off). Write each paragraph and list item on one line, so a changed sentence shows as one changed line.
