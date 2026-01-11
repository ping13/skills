## My Skills for coding agents

[Agent Skills](https://agentskills.io) are a lightweight, open format for extending AI agent
capabilities with specialized knowledge and workflows.

This repo collects specific skills I like to use. 

### Common commands

Use the Makefile targets for validation and installation:

```bash
make help
make validate
make install-codex
```

Defaults:
- `SKIP` is empty (all skills are processed); set `SKIP=dir1 dir2` to exclude
- `CODEX_HOME` defaults to `~/.codex`

### Structure
- Each skill lives in its own directory and must include a `SKILL.md`.

### Current skill
- `c4-diagrams`: Generates C4 PlantUML diagrams for architecture docs using a simple script and reference materials.
