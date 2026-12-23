---
title: "Core Principles"
category: "Standards"
audience: "AI Coding Assistant"
applies_to: ["**/*"]
dependencies: ["agent-workflow.md", "code-review.md"]
last_updated: "2026-12-23"
---

# Core Principles

How code is designed and written, in any language. The project's own standards define its architecture, layers and domain rules.

## Before Writing Code

- **Look first:** search for code that already does the job, starting with the project's list of shared building blocks. Use or extend it. **Must Not** write a second one.
- **Look sideways:** before adding behaviour for one platform, provider or kind of record, see how the others do it, and share that code.
- **Do what was asked:** add no behaviour nobody asked for, and prefer the simplest design that meets the need.
- **Small steps:** make changes that can each be checked.
- **Automate:** put a setup, development or operations task that is repeated in a script, not in a list of manual steps.

## SOLID

Each principle is rated separately in [Code Review](code-review.md#solid-principles).

- **Single Responsibility:** each type has one reason to change. The user interface draws and sends intent, state holders change state, and each domain helper owns one product rule.
  - **Violation:** a screen or a request handler that works out a product rule. Move the rule into the domain.
- **Open/Closed:** add behaviour with a new type, case or implementation. Match exhaustively on domain enums.
  - **Violation:** a new case that needs edits in unrelated code, or a one-off exception inside a generic dispatcher.
- **Liskov Substitution:** every implementation keeps its contract, such as stable identity, equality and encoding that survives a round trip.
  - **Violation:** a helper that is right for one kind and silently wrong for another.
- **Interface Segregation:** an interface exposes only what its callers use, and a component takes only the state it draws.
  - **Violation:** unused members, or a component handed a whole feature's state.
- **Dependency Inversion:** features depend on abstractions. The clock, calendar, random IDs, preferences, files and network are passed in, so tests can control them. Domain types depend on nothing.
  - **Violation:** a direct call to any of these inside logic.

## Implementation Rules

- **Layers:** **Must** respect the project's layers and the direction of their dependencies.
- **One home for a rule:** a product rule is written once, in the domain. Screens and other code ask for its answer, and never work it out again.
- **Pass facts, not conclusions:** pass the record or its parent, not a boolean that already decided what it means.
- **Names:** **Must** be descriptive, with no abbreviations: `accountIndex`, not `acctIdx`.
- **No magic values:** name every number and string that has a meaning, except `0`, `1` and `-1` in calculations.
- **Missing values:** **Must Not** assume a value is present, such as with a forced unwrap or a non-null assertion, except in tests, or straight after a check that it is there.
- **File size:** split a code file past about 800 lines by responsibility, test files included. A change that edits a file past the limit splits it.
- **Reuse work:** read shared data once and keep it. **Must Not** make a request, query or model call for each row where one would do.
- **Design tokens:** colours, type and spacing come from the project's design system, never as literals in features.

## Comments

Default to **none**. Names say *what* the code does. A comment says only *why*, when the code cannot: a hidden constraint, a subtle invariant, a workaround, or behaviour that would surprise the next reader. Keep it to one short line, and put a longer reason in a design document.

- **Keep:** `// Old records store a drink as a count`
- **Delete:**
  - The name again: `// Display title`, `// Returns true when selected` on `isSelected`
  - Where it is used: `// for the settings screen`, `UC-4.10`, `fixes #123`
  - History, which git records
  - What the next line does

**File headers** a project requires are separate. Copy the pattern from nearby files. A description is one to three lines on what the file is for, with no authors, dates or history.

## Words on Screen

Use the fewest plain words a person would say, in the project's variety of English. No filler, no label that explains its own control, and no em dashes or en dashes.

## Neutral Defaults

**Must Not** assume one country's conventions. Currency, language, date and number formats, units and the first day of the week come from the person's settings or the data, never from a fixed default or the first case of an enum.
