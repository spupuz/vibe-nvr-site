# VibeNVR site build helpers
#
# Builds and validates the MkDocs documentation site under docs/.
# Use `make docs-build` to verify the docs compile cleanly before pushing changes.
# (CI runs the equivalent strict build; keep this target green.)

PYTHON ?= python3
MKDOCS ?= mkdocs
SITE_DIR ?= docs

.PHONY: docs-build docs-serve docs-clean help

help: ## Show available make targets
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

docs-build: ## Build docs (fail on errors; see CI for strict validation)
	$(MKDOCS) build --clean

docs-serve: ## Serve docs locally with live reload
	$(MKDOCS) serve

docs-clean: ## Remove generated site output
	rm -rf $(SITE_DIR)
