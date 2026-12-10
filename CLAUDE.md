# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

A private hard fork of the Exercism Scheme track (`../scheme/`), used for experimentation. Commit and push directly to `master`; there is no PR workflow here, and no `.github/` (so no CI runs on push).

The test runner uses only **GNU Guile**, so every exercise must work under Guile. **Chez Scheme** (`scheme`) is no longer fully supported, but some students prefer it (especially on Windows), so write solutions and test code in portable R6RS that works under Chez too where possible. Solutions usually start with `(import (rnrs))`, but some need other libraries (`acronym` uses `(use-modules (ice-9 regex))`).

## Commands

```sh
# Verify every non-deprecated exercise under Guile (what upstream CI runs): concept exercises
# against .meta/exemplar.scm, practice exercises against .meta/example.scm
bin/verify-exercises            # or: make ci
bin/verify-exercises-chez       # same, under Chez (skips Guile-only acronym)

# Either script takes -e/--exercise <slug> (concept or practice) to verify just one exercise
bin/verify-exercises -e collatz-conjecture
bin/verify-exercises-chez --exercise collatz-conjecture
bin/verify-exercises --validate-output   # also validate test-runner output locally

# Verify one exercise directly
make -C exercises/practice/<slug> check-all solution=.meta/example.scm
make -C exercises/practice/<slug> chez  solution=.meta/example.scm   # Chez only
make -C exercises/practice/<slug> guile solution=.meta/example.scm   # Guile only

# Verify using the real test-runner Docker image
bin/verify-exercises-in-docker [<slug>...]

# Run the examples in the concept docs and exercise instructions under Guile and Chez, and check
# them against their comments (`; => VALUE`, `; error`, `; prints TEXT`); see --help
bin/check-doc-examples [-v] [--impl guile|chez] [<concept or concept-exercise slug>...]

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

# Regenerate the Mermaid concept tree, docs/learning-path-development/flowchart.md, from the roadmap
# (the `flowchart` skill; never edit the flowchart by hand)
python3 .claude/skills/flowchart/generate_flowchart.py [--check] [--verbose]
```

`acronym` is excluded from Chez verification because it is Guile-only. `bin/verify-exercises-chez` currently fails at `practice/house` (its example uses an unquoted vector literal, which Chez rejects), which stops the run there; this predates the fork.

## Exercise layout

`exercises/practice/<slug>/` contains:

- `<slug>.scm`: student stub. `.meta/example.scm`: reference solution.
- `test.scm`: the test suite. It `load`s `test-util.ss`, defines `test-cases` as a quasiquoted list of `(test-success desc predicate proc '(args...) expected)` / `(test-error desc proc '(args...))` forms, and ends with `(run-with-cli "<slug>.scm" (list test-cases))`. With no CLI argument it loads the stub; the Makefile's `solution=` var passes an alternate file (e.g. the example) instead.
- `test-util.ss`: test harness. It is an identical copy in every exercise, so a change must be applied to all copies.
- `Makefile`: identical per-exercise runner (`chez`, `guile`, `check-all` targets).
- `.meta/config.json` (files/authors), `.meta/tests.toml` (which canonical case UUIDs are included; `include = false` excludes, `reimplements` supersedes), `.docs/` (instructions synced from problem-specifications).

When adding an exercise, also add it to the top-level `config.json` (with a UUID from `bin/configlet uuid`).

### Concept exercises and concepts

`concepts/<slug>/` holds `about.md`, `introduction.md`, `links.json` and `.meta/config.json`; each concept also needs an entry in the top-level `concepts[]`. The syllabus is strictly one concept per concept exercise. The plan for the whole syllabus (each concept's prerequisites, what it teaches, and its exercise) is in `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`; keep it in step with `concepts/` and `config.json`.

`exercises/concept/<slug>/` uses the same `<slug>.scm`, `test.scm`, `test-util.ss` and `Makefile` as practice exercises, with `.meta/exemplar.scm` as the reference solution, plus `.docs/` (`introduction.md`, `instructions.md`, `hints.md`) and `.meta/design.md`. `lasagna` (concept `basics`) is the first, and the model for the rest:

- The stub defines every name with the placeholder `'implement-me!`, so tests for finished tasks pass while later tasks are still stubs. A missing definition instead stops the run with an unbound variable: locally the suites before it still pass, but `--docker` mode (what the website shows) reports a single error and no results per task. `lasagna` itself is the exception: `basics` teaches how to define a procedure, so its stub has only comments (as in Julia), and the website shows no per-task results until every name is defined.
- `test.scm` has one suite per task (`task-1`, `task-2`, ...), passed in task order to `run-tasks-with-cli` (not `run-with-cli`, as in practice exercises), which numbers the suites from 1 so that the website can match each result to its task. Each description starts with its task number. Locally, the first failing suite stops the run; `--docker` mode reports every test.
- A top-level value (not a procedure) is tested by passing it as the `proc` argument with `'()` args: `test-run-solution` returns non-procedures as they are.
- The exercise's `.docs/introduction.md` is generated from `.docs/introduction.md.tpl` (`# Introduction` then `%{concept:<concept>}`) by `bin/configlet generate -e <slug> -u -y`, which pulls in the concept's `introduction.md`. Never edit it by hand; rerun the command after changing the concept's introduction.

### Test generation

Some exercises have `.meta/template.j2`. `bin/generate_tests` reads `canonical-data.json` from problem-specifications, which it finds only in configlet's cache, `$XDG_CACHE_HOME/exercism/configlet/problem-specifications` (default `~/.cache/...`). It flattens nested case groups, filters by `tests.toml`, converts JSON booleans to `#t`/`#f`, and renders the template with `cases`, `header`, `name`, `solution`. Each case also gets `descriptions` (group path) and `expect_error` / `expect_error_msg`. Values are inserted as Python reprs of the JSON, so templates must convert lists and strings into Scheme syntax themselves (e.g. with the `tojson` filter or custom logic). See `collatz-conjecture` for a minimal working template. Exercises without a template have hand-written `test.scm` files.

## Writing Markdown docs

These rules apply to concept docs, exercise docs and other Markdown in the track. Exercism's guide is at <https://exercism.org/docs/building/markdown>.

- Use "ventilated prose": one sentence per line, so diffs show only the sentences that changed.
- Put a blank line before and after every heading and every list.
- Give every document a level-1 heading (`# ...`), and go down only one heading level at a time (`#` to `##`, not `#` to `###`).
- Use reference-style links (`[text][label]`, with `[label]: url` at the bottom of the file), not inline links. Give each label a prefix that says what kind of link it is:
  - `ref-r6rs-`, `ref-chez-` and `ref-guile-` for official documentation: the R6RS report, the Chez Scheme User's Guide and the Guile manual;
  - `wiki-` for Wikipedia pages;
  - `concept-` for links to other concepts in this syllabus;
  - `web-` for any other web page.

```markdown
The [Scheme][wiki-scheme] programming language...

[wiki-scheme]: https://en.wikipedia.org/wiki/Scheme_(programming_language)
```

### Wording

These rules apply to everything students read: concept docs, and exercise instructions and hints.

- Avoid contractions: write "cannot", "is not" and "you will", not "can't", "isn't" and "you'll".
  They are natural to native English speakers, but confuse students with weaker English.
  Possessives, such as "the list's length", are fine.
- Where Guile and Chez Scheme behave differently, put Guile first, since the test runner uses it: "Guile returns `#f`, while Chez Scheme raises an error".

### Links between concepts

When a concept's docs mention another concept of this syllabus by name, link the mention with a `concept-` label and the concept's URL on the Exercism website:

```markdown
A record, from the [Records concept][concept-records], can carry as much information as you need.

[concept-records]: https://exercism.org/tracks/scheme/concepts/records
```

These links stay broken until the track is published, which is fine.
Link every mention, not only the first; define each label once per file.

- In `introduction.md`, link only concepts the student has already met: those up the concept's prerequisite chain.
  Introductions otherwise avoid links, but these are an exception.
  `bin/configlet generate -u -y` copies the links, with their definitions, into each exercise's generated `.docs/introduction.md`.
- In `about.md`, which is a lasting reference, forward links to later concepts and links to docs-only concepts are also fine.
- In an exercise's `.docs/hints.md`, link mentions of concepts too, as in "as in the [Numbers concept][concept-numbers]".
  Like the introduction, hints link only concepts up the exercise's prerequisite chain.

## Finishing a task

Before finishing, look at `git status` and `git diff`, and run the checks that fit the change (see Commands). Report which checks ran and their results, and which could not run; never claim that a check passed if it did not run.

## Stale material: don't trust

The old Scheme-based build (`code/`, `config/track.ss`, `load.ss`, `put-problem!`, `stub-exercism`, etc.) was removed upstream. The org-mode `README` still documents it, `input/` is a leftover of it (don't edit `input/` expecting it to affect generated exercises), and `bin/update-new-exercise-files.py` refers to files that no longer exist (`docs/TEST.md`, `config/CMakeLists.txt`).
