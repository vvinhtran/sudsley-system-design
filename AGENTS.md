# sudsley-system-design

Teaching materials for Sudsley, a five-week case-based system design module published with a
SIGCSE TS 2027 paper. `README.md` maps the contents; `INSTRUCTOR.md` is the instructor guide.

Repo kind: code (light shape: course material, so no `make dev` and no `.env.example`).

## Commands

- `make setup` installs the HW3 starter's dependencies (`npm ci`). `pane.json` runs `make hooks`
  and `make setup` in every new worktree.
- `make check` is the one command that proves the work, and CI runs it on every pull request:
  `scripts/docs-check` (relative links resolve, no placeholders left), then a type-check of the
  HW3 starter, then a build of every deck in `slides/` into a temporary directory.
  Needs Node.js LTS and TeX Live 2024+ (`moloch` theme).

## Repo facts

- HW3's Jest tests fail with "Not implemented" by design until students write
  `src/handler/api.ts`, so `make check` type-checks HW3 and doesn't run its tests.
- Never commit a full HW3 solution. `code-review/` and lecture 4 already hold partial ones.
- Survey responses, student submissions and grades never enter this repository.
- The deck PDFs are committed: rebuild the PDF and commit it with any change to its `.tex`.
- The two architecture diagrams exist as `slides/figures/*.mmd` and as copies in
  `scenario/high-level-design.md` and `framework/component-architecture-questions.md`;
  change them together.
- Materials are CC BY 4.0; the HW3 starter is MIT and gets copied out as a template repo.

## Keeping this short

The git hooks enforce Conventional Commits with no attribution trailers, and keep
credential-shaped files and strings out of commits. Fix what they name; never `--no-verify`.

This file holds only what is particular to this repository. When an agent misses something only
this repository knows, add one line above. A general rule belongs in the person's own
instructions or a skill, and a standard is never copied in here.
