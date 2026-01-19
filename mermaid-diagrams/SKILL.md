---
name: mermaid-diagrams
description: Create, refine, and render Mermaid diagrams (flowcharts, swimlanes, sequence, state, user journeys, timelines, gantt, mindmaps) for processes, flows, and topic maps; store sources in docs/diagrams and export PNG/SVG with mermaid-cli.
license: Apache-2.0
metadata:
  author: Stephan
  version: "0.1"
allowed-tools: scripts/render.sh
---

# Mermaid Diagrams

Use this skill to design or update text-based Mermaid diagrams for process flows and topic maps, then render them for review.

## When to use
- The task calls for process, flow, or topic diagrams in Mermaid (flowchart, swimlane, sequence, state, user-journey, timeline/gantt, mindmap).
- You need to transform fuzzy requirements into a clear diagram shape, ask for missing details, and propose a draft before rendering.
- A diagram needs to be saved and rendered to keep visuals in sync with source.

## Defaults and locations
- Store source files as `.mmd` under `$REPO_ROOT/docs/diagrams`; create subfolders as needed. If the user prefers a colocated `./diagrams/`, honor that.
- Default outputs: PNG and SVG with the same basename alongside the source.
- Use `npx -y @mermaid-js/mermaid-cli` for rendering; avoid introducing other toolchains unless requested.

## Workflow
1) Clarify intent: objective, primary actors/entities, start/end states, and the narrative the diagram should tell. Keep the box/edge labels brief and purposeful.  
2) Pick a diagram type (flowchart vs swimlane, sequence, state, user journey, timeline/gantt, mindmap). Use `references/patterns.md` for templates and syntax refreshers.  
3) Draft the `.mmd`: choose a direction (`flowchart LR|TB|RL|BT` or `mindmap` root), group with `subgraph` for swimlanes or phases, and keep edges readable.  
4) Save under `docs/diagrams/<name>.mmd` (or the user’s requested path).  
5) Render: run `scripts/render.sh <file>.mmd` to produce PNG and SVG alongside the source (wrapper for `npx -y @mermaid-js/mermaid-cli` with automatic kroki.io fallback).  
6) Validate visuals: open the PNG/SVG yourself and visually inspect layout, crossings, spacing, and label clarity; iterate until the diagram reads cleanly.

## Rendering tips
- Set background or theme if readability needs help: `--backgroundColor white`, `--theme forest|neutral`, or custom JSON if provided.  
- For wide diagrams, increase width: `--width 1600`. For font clarity, `--scale 1.5`.  
- If Mermaid errors on parsing, re-check indentation and backticks inside labels; escape backticks and quotes as needed.

## Diagram style guidelines
- Prefer left-to-right for flows; keep main path straight and push branches downward.  
- Label edges with short verbs; avoid paragraph labels inside nodes.  
- Use `subgraph` for lanes/phases and to cluster topics; keep no more than ~7 items per group.  
- Keep minds maps shallow (2–3 levels) and avoid repeating the same word at multiple levels.  
- Break complex stories into multiple diagrams instead of overcrowding one.

## References
- Templates and syntax snippets live in `references/patterns.md`. Load it when choosing a diagram type or when you need a quick syntax example.
