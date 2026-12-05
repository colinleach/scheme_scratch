# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

A private hard fork of the Exercism Scheme track (`../scheme/`), used for experimentation. Commit and push directly to `master`; there is no PR workflow here, and no `.github/` (so no CI runs on push).

Each practice exercise must work under both **Chez Scheme** (`scheme`) and **GNU Guile**, so solutions and test code should stick to portable R6RS features.

## Commands

```sh
# Verify every non-deprecated exercise's example solution under Guile (what upstream CI runs)
bin/verify-exercises            # or: make ci
bin/verify-exercises-chez       # same, under Chez (skips Guile-only acronym)

# Either script takes -e/--exercise <slug> to verify just one exercise
bin/verify-exercises -e collatz-conjecture
bin/verify-exercises-chez --exercise collatz-conjecture
bin/verify-exercises --validate-output   # also validate test-runner output locally

# Verify one exercise directly
make -C exercises/practice/<slug> check-all solution=.meta/example.scm
make -C exercises/practice/<slug> chez  solution=.meta/example.scm   # Chez only
make -C exercises/practice/<slug> guile solution=.meta/example.scm   # Guile only

# Verify using the real test-runner Docker image
bin/verify-exercises-in-docker [<slug>...]

# Regenerate test.scm from .meta/template.j2 (needs jinja2; runs `git pull` on problem-specifications unless --no-pull)
# Use /usr/bin/python3: the script's shebang is `python`, and the miniconda python first on PATH lacks jinja2.
/usr/bin/python3 bin/generate_tests [--no-pull] [<slug>...]   # no slugs = every exercise that has a template.j2

# Scaffold a new practice exercise, then follow its printed instructions
bin/add-practice-exercise [-a author] [-d difficulty] <slug>

# Exercism configlet (fetch with bin/fetch-configlet if missing; it is gitignored)
bin/configlet lint
bin/configlet sync
bin/configlet uuid
bin/reorder-exercises           # sort config.json practice exercises by difficulty, then name
```

`acronym` is excluded from Chez verification because it is Guile-only.

## Exercise layout

`exercises/practice/<slug>/` contains:

- `<slug>.scm`: student stub. `.meta/example.scm`: reference solution.
- `test.scm`: the test suite. It `load`s `test-util.ss`, defines `test-cases` as a quasiquoted list of `(test-success desc predicate proc '(args...) expected)` / `(test-error desc proc '(args...))` forms, and ends with `(run-with-cli "<slug>.scm" (list test-cases))`. With no CLI argument it loads the stub; the Makefile's `solution=` var passes an alternate file (e.g. the example) instead.
- `test-util.ss`: test harness. It is an identical copy in every exercise, so a change must be applied to all copies.
- `Makefile`: identical per-exercise runner (`chez`, `guile`, `check-all` targets).
- `.meta/config.json` (files/authors), `.meta/tests.toml` (which canonical case UUIDs are included; `include = false` excludes, `reimplements` supersedes), `.docs/` (instructions synced from problem-specifications).

When adding an exercise, also add it to the top-level `config.json` (with a UUID from `bin/configlet uuid`).

### Test generation

Some exercises have `.meta/template.j2`. `bin/generate_tests` reads `canonical-data.json` from problem-specifications, which it finds only in configlet's cache, `$XDG_CACHE_HOME/exercism/configlet/problem-specifications` (default `~/.cache/...`). It flattens nested case groups, filters by `tests.toml`, converts JSON booleans to `#t`/`#f`, and renders the template with `cases`, `header`, `name`, `solution`. Each case also gets `descriptions` (group path) and `expect_error` / `expect_error_msg`. Values are inserted as Python reprs of the JSON, so templates must convert lists and strings into Scheme syntax themselves (e.g. with the `tojson` filter or custom logic). See `collatz-conjecture` for a minimal working template. Exercises without a template have hand-written `test.scm` files.

## Stale material: don't trust

The old Scheme-based build (`code/`, `config/track.ss`, `load.ss`, `put-problem!`, `stub-exercism`, etc.) was removed upstream. The org-mode `README` still documents it, `input/` is a leftover of it (don't edit `input/` expecting it to affect generated exercises), and `bin/update-new-exercise-files.py` refers to files that no longer exist (`docs/TEST.md`, `config/CMakeLists.txt`).
