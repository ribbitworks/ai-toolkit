---
title: "Testing"
category: "Standards"
audience: "AI Coding Assistant"
applies_to: ["**/*"]
dependencies: ["agent-workflow.md", "code-review.md"]
last_updated: "2027-01-01"
---

# Testing

How changes are tested. A change that adds or changes behaviour includes its tests. The project's own standards set its frameworks, tags, test plans and file layout.

## What Every Change Tests

- **New behaviour:** unit tests for its rules, and an integration test for each new or changed operation that crosses a boundary, such as storage, an API, a device or a service.
- **A fixed bug:** a test that fails without the fix, written before the fix. Tag it as a regression test where the project has a tag for that.
- **Edges and errors:** boundaries, empty and missing values, invalid input, and every error path.
- **Validation:** each validator, with valid input and with every kind of invalid input it rejects.
- **Configuration:** invalid or missing settings stop start-up with a clear error.

Use the fewest tests that cover these. **Must Not** test the same path in several suites, or test:

- The layout of a screen, in unit tests
- The inner workings of a framework or library
- Constants, and one-line getters that hold no rule

## Where Each Test Belongs

Most tests are unit tests that run in seconds. Two terms decide the rest:

- **Variation:** a case that gives a rule a different answer, such as a role, boundary, state or refusal
- **Wiring:** the code that connects a rule to the outside, such as a route, a command, a storage adapter or a network client

Rules:

- **Must** write domain rules, calculations and validation as pure functions, with no I/O, and unit-test every variation there.
- **Must** keep integration tests to the wiring: each entry point, the queries and storage constraints behind it, and its permission checks for every role, allowed and denied. One test shows that the wiring applies a rule.
- **Must Not** add an integration test that only re-checks a variation.
- **Must**, when a change works in an area whose rules are tested only through integration tests, move those rules into pure functions with unit tests. The matching integration tests then go. The pull request lists what now covers each one, and the owner approves the removals by merging it themselves, so do not stop to ask first.

Example: a password policy's length, characters and ban on reuse are unit-tested as a pure function. The route that sets a password has integration tests for its roles, its audit record, and one refusal.

## Coverage

- **Required:** 100% branch coverage of domain logic, validation, service workflows and data access. Use line coverage where the tools cannot measure branches.
- **Everything else:** measured and reported. The review explains significant untested code.
- **Does not count:** screen layout and animation, previews, fixtures, generated code, and wrappers with no logic.

## Writing Tests

- **Test behaviour, not implementation,** so tests survive a refactor.
- **Name the behaviour:** "rejects an expired session", never "test session 3". Keep one style in a file.
- **One behaviour in each test:** arrange, act once, assert. Mark the phases with `Given`, `When` and `Then` comments when the test is not trivial.
- **Use the public surface:** set up state through the APIs callers use, not by writing to storage.
- **Same result every time:** control time, randomness and IDs. **Must Not** depend on the order of tests or on the internet.
- **No sleeping:** wait for a condition or advance a controlled clock, never for a fixed time.
- **Isolated:** each test makes and removes its own data, and shares no state that changes.

## Test Data

- **Fictional:** invented, never [derived from real data](agent-workflow.md#real-data).
- **Factories:** build realistic records with sensible defaults, and override only what the test needs.
- **Seed data:** comes from a generator with a fixed seed.
- **Logs:** where the product handles personal data, put known marker values in personal fields, and check that they never appear in captured logs.
- **Databases:** built by applying the project's migrations, never another way. Each test starts from a known state.

## Proving a Screen

An agent **Must** see a screen work before calling it ready. Show each basic path the screen has, in a test where one can show it, or by driving the running app:

- **States:** loaded, empty, and unreachable
- **Required fields:** each one left empty, and a duplicate where a value must be unique
- **Refusals:** each one the change adds or changes, with its message shown, focus where it should be, and nothing saved
- **Keyboard:** every control reachable, with focus where a person expects

## UI and Smoke Tests

- **UI tests** are slow, so they test journeys, not rules. Use one only for what lower levels cannot show, such as moving between screens.
- **A new journey** lists a short UI test roadmap in the pull request or its feature document: the happy path, then the main variations.
- **Accessibility identifiers:** interactive elements carry them.
- **A smoke suite** for pre-push or continuous integration calls existing tests and never copies them. It holds the critical path only, and each addition is justified.

## Manual Tests

Where the project keeps written manual tests:

- **Must** update them in the same change as the behaviour or test data they cover, and add one for a feature a person must check by hand. In Autonomous mode, this needs no approval.
- **Must** cover only what a person has to judge, such as how a screen looks and reads. **Must Not** repeat what automated tests prove.

## Running Tests

- **If some tests cannot run,** such as without a simulator, stop and tell the owner. **Must Not** report them as passing.
- **If a test fails now and then,** run it again once to confirm. If it fails again, treat it as a real failure. If it passes, fix it if the change caused it or it is part of the task. Otherwise report it and propose an issue. **Must Not** keep running it until it passes.
- **If a test finds another problem the change does not fix,** propose an issue. **Must Not** leave it in a note.
