# ai-toolkit

Shared standards and rules for AI coding agents, for projects in any language.

| Folder | What it holds |
| --- | --- |
| [standards/](standards/README.md) | How agents work, write code, review, test and document |
| [agent-rules/](agent-rules/README.md) | The starting point agents read, and templates for a project's own instructions |

Projects hold this repository as a git submodule at `vendor/ai-toolkit`, as [Using the Standards in a Project](standards/README.md#using-the-standards-in-a-project) describes, and keep their own rules in `docs/standards/`.

Where a project's rule and a shared rule conflict, the project's wins. [What a Project Adds](standards/README.md#what-a-project-adds) says where to list such a rule.

## Licence

Copyright 2026 Jared La Rue. Licensed under the [MIT License](LICENSE).
