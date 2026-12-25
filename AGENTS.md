# AGENTS.md

This is cummings.ee, a static site of E. E. Cummings poems built with [baker](https://github.com/datadesk/baker) and published to GitHub Pages. It is not a Python project.

## Rules

- The built site must come out the same as before. Do not change poems, data (`_data/`), downloads, copy, URLs, `CNAME`, or deploy logic unless the task is about that.
- Spacing and line breaks in poem files are part of the poem. Never run formatters or whitespace fixers over `_data/`.
- Merging to `main` publishes the live site through `.github/workflows/build.yaml`.

## Commands

Node version is in `.nvmrc`.

- `make bootstrap` installs dependencies (`npm ci`).
- `make build` builds the site into `docs/` (ignored by git), the same way the workflows do.
- `make check-site` checks that the built site has its key pages and at least 850 files. Pull requests run it.
- `make serve` starts the dev server on localhost:3000.
- `make lint` runs pre-commit (workflow linting and a few file checks).

## Checking a change to the toolchain

Build `origin/main` and your branch into two folders and compare them. File names and contents should match. The files `downloads/poems.csv`, `downloads/poems.json` and `sitemap.xml` come out in a slightly different order on every build, so compare them sorted.

## Workflows

Keep `permissions` as small as possible, set `persist-credentials: false` on checkout, and run `actionlint` and `zizmor` (both are pre-commit hooks) after editing anything in `.github/workflows/`.
