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

### Skills
<!-- SKILLS_START -->

Current skills (auto-generated; run `uv run python scripts/update_readme_skills.py` to refresh):

| Skill | Description | Author | Version |
| --- | --- | --- | --- |
| `c4-diagrams` | Use for architectural analysis and documentation; create C4 PlantUML diagrams with clear actors, system boundaries, containers, components, and relationships. | Stephan | 0.1 |
| `draft-a-blog-post` | Draft a new blog post for a specific blog by mirroring how files in `content/` are structured (frontmatter fields, templating, and formatting). Use when asked to propose, outline, or write a post from a new topic for this site. | — | — |
| `makefile-designer` | Design or update Makefiles for ETL-style workflows with self-documenting, colorized help, section headings, chained targets/rules, and simple dependency-chain visualization. | — | — |
| `mermaid-diagrams` | Create, refine, and render Mermaid diagrams (flowcharts, swimlanes, sequence, state, user journeys, timelines, gantt, mindmaps) for processes, flows, and topic maps; store sources in docs/diagrams and export PNG/SVG with mermaid-cli. | Stephan | 0.1 |

<!-- SKILLS_END -->
