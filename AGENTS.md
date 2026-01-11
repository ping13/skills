# AGENTS.md

This repository contains **agent skills** as defined by the Agent Skills
specification (see <https://agentskills.io/llms.txt>).

## Purpose

This file provides **project-level instructions for AI agents** working in this repository.  
Follow these rules before creating, modifying, or using any skill.

## Repository Structure

- Each skill lives in its own directory.
- Each skill directory **must** contain a `SKILL.md` file.
- Optional files per skill: implementation code, tests, examples, or assets.

Example:

```
skills/
├── data_ingestion/
│   ├── SKILL.md
│   └── ingest.py
└── visualization/
    ├── SKILL.md
    └── render.py
```

## Skill Definition Rules

When creating or updating a skill:

- `SKILL.md` is mandatory.
- Follow the Agent Skills specification exactly:
  - Clear skill name and description
  - Inputs and outputs
  - Preconditions and side effects
  - Usage instructions
- Skills must be **self-contained** and **reusable**.
- Do not embed project-specific assumptions unless explicitly stated.

## Coding Conventions

- Keep implementations minimal and readable.
- Prefer standard libraries over heavy dependencies.
- Avoid hard-coded paths, credentials, or environment-specific values.
- Include examples or tests when behavior is non-obvious.

## Documentation Rules

- `SKILL.md` is authoritative for skill behavior.
- README.md (if present) is for humans; `SKILL.md` is for agents.
- Do not duplicate content across skills—reference instead.

## Modifying Existing Skills

Before changing a skill:

1. Read its `SKILL.md` completely.
2. Preserve declared inputs/outputs unless explicitly refactoring the skill.
3. Update `SKILL.md` if behavior changes.

## What NOT to Do

- Do not create skills without `SKILL.md`.
- Do not introduce cross-skill hidden dependencies.
- Do not assume execution environment details unless documented.

## Default Agent Behavior

If instructions are ambiguous:

- Prefer correctness over cleverness.
- Prefer explicitness over inference.
- Ask for clarification rather than guessing.

End of instructions.
