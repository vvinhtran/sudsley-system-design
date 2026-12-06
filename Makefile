# make check is the one command that proves the work; CI runs it on every pull request.
HW3 := assignments/hw3-machine-service
DECKS := $(wildcard slides/*.tex)

hooks:
	git config core.hooksPath .githooks

# Makes a fresh clone or Pane worktree ready to work in; pane.json runs it in every new worktree.
setup:
	cd $(HW3) && npm ci

# HW3's tests fail by design until students implement src/handler/api.ts, so check type-checks
# the starter instead of running them. Decks build into a temporary directory, leaving the
# committed PDFs alone.
check:
	python3 scripts/docs-check
	cd $(HW3) && npx tsc --noEmit -p .
	@out=$$(mktemp -d) && for deck in $(DECKS); do \
	  (cd slides && latexmk -pdf -interaction=nonstopmode -halt-on-error -outdir=$$out $$(basename $$deck)) >/dev/null 2>&1 \
	    || { echo "slides: $$deck failed to build; see $$out" >&2; exit 1; }; \
	  echo "slides: built $$deck"; \
	done && rm -rf $$out

.PHONY: hooks setup check
