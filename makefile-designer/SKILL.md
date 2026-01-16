---
name: makefile-designer
description: Design or update Makefiles for ETL-style workflows with self-documenting, colorized help, section headings, chained targets/rules, and simple dependency-chain visualization.
---

# Makefile Designer

- Center on ETL chains: model Extract → Transform → Load as dependent targets that produce files/dirs; prefer real file outputs for caching, use `.PHONY` only when no artifact exists.
- Keep the Makefile self-documenting: every public target must include `## description` on the rule line; section headings use `### Section Name` comment lines.
- Use colorized help driven by awk parsing `$(MAKEFILE_LIST)`; keep ANSI codes simple and portable.
- Add fail-fast defaults up top: `SHELL := bash`, `.SHELLFLAGS := -eu -o pipefail -c`, and `.DELETE_ON_ERROR:` to avoid partial outputs on errors.
- Prefer `uv run` for Python steps; keep targets composable and short.
- Mirror existing repo patterns when present; otherwise start from the template below.

## Template: ETL chain with colorful self-documenting help
Use this as a starting point or patch into an existing Makefile. Adjust banner text, paths, and sections as needed.

```make
.DELETE_ON_ERROR:
SHELL := bash
.SHELLFLAGS := -eu -o pipefail -c
.PHONY: help

help: ## show help for all targets
	@echo "Project commands"
	@echo
	@awk 'BEGIN {FS = ":.*?## "}; \
		/^###/ {printf "\n\033[1;33m%s\033[0m\n", substr($$0, 5)}; \
		/^[a-zA-Z0-9_.-]+:.*?## / {printf "\033[36m%-22s\033[0m %s\n", $$1, $$2}' \
		$(MAKEFILE_LIST)

### ETL
.PHONY: etl
DATA_DIR := data
RAW := $(DATA_DIR)/raw/events.jsonl
CURATED := $(DATA_DIR)/curated/events.parquet
REPORT := $(DATA_DIR)/reports/summary.csv

etl: $(REPORT) ## run full ETL chain

$(REPORT): $(CURATED) | $(DATA_DIR)/reports
	uv run python scripts/report.py --input $< --output $@

$(CURATED): $(RAW) | $(DATA_DIR)/curated
	uv run python scripts/transform.py --input $< --output $@

$(RAW): | $(DATA_DIR)/raw
	uv run python scripts/extract.py --output $@

$(DATA_DIR)/raw $(DATA_DIR)/curated $(DATA_DIR)/reports:
	mkdir -p $@

### Quality
.PHONY: lint fmt test
lint: ## run linters
	uv run ruff check .

fmt: ## format sources
	uv run ruff format .

test: ## run tests
	uv run pytest

### Maintenance
.PHONY: clean
clean: ## remove build outputs
	rm -rf $(DATA_DIR)
```

## Editing checklist
- When adding a target, write the description inline (`target: deps ## explanation`); avoid multi-line recipes in help output.
- Keep section headers (`### Name`) aligned with related targets; avoid repeating headers.
- Include the fail-fast defaults unless the repo already defines shell settings.
- Preserve existing variable conventions; keep default assignments (`?=`) to allow overrides.
- Prefer file targets for ETL steps to get incremental builds; only use `.PHONY` when no artifact exists.
- After changes, run `make help` to confirm formatting and grouping.

## Visualize dependency chains
- Quick text view: `make -npr | awk '/^# Files/,/^# Finished Make data base/'` to inspect the resolved graph.
- Minimal DOT for a specific target: `make -Bnd <target> | ./scripts/make2dot.py > graph.dot` (use a tiny parser that converts `Pruning file` / `Must remake target` lines); render with `dot -Tpng graph.dot -o graph.png`.
- Lightweight inline view: `make -Bnd <target> | grep 'Pruning file' | sed 's/Pruning file//'` to see edges.
