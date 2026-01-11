.PHONY: help validate install-codex

CODEX_HOME ?= $(HOME)/.codex
SKIP ?=
SKILL_DIRS := $(patsubst %/SKILL.md,%,$(wildcard */SKILL.md))
TARGET_SKILLS := $(filter-out $(SKIP),$(SKILL_DIRS))

help: ## output help for all targets
	@echo "Skills for c15n-org, see README.md for details"
	@echo
	@awk 'BEGIN {FS = ":.*?## "}; \
		/^###/ {printf "\n\033[1;33m%s\033[0m\n", substr($$0, 5)}; \
		/^[a-zA-Z_-]+:.*?## / {printf "\033[36m%-18s\033[0m %s\n", $$1, $$2}' \
		$(MAKEFILE_LIST)

### Skill workflow
validate: $(TARGET_SKILLS:%=%/SKILL.md) ## Validate skills (all by default, or SKIP=<dir>)
	@if [ -z "$(TARGET_SKILLS)" ]; then \
		printf "No skills found (expected */SKILL.md).\n"; \
		exit 1; \
	fi
	@for skill in $(TARGET_SKILLS); do \
		uvx --from skills-ref agentskills validate "$$skill"; \
	done

install-codex: $(TARGET_SKILLS:%=%/SKILL.md) ## Install skills into $(CODEX_HOME)/skills
	mkdir -p "$(CODEX_HOME)/skills"
	@if [ -z "$(TARGET_SKILLS)" ]; then \
		printf "No skills found (expected */SKILL.md).\n"; \
		exit 1; \
	fi
	@for skill in $(TARGET_SKILLS); do \
		cp -R "$$skill" "$(CODEX_HOME)/skills/"; \
	done
