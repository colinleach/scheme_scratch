---
name: review-concept-exercise
description: Review a Scheme track concept exercise (exercises/concept/<slug>/) in four areas: instructions, hints and metadata; the stub; test coverage; and the exemplar. Read-only; runs the verify scripts and configlet lint, and reports findings tagged Must Fix, Suggestion or Nit, each with a suggested edit. Use when asked to review, audit or critique a concept exercise, given an exercise or concept slug, or after add-concept-exercise has written one.
---

# Review Concept Exercise

Review a concept exercise in `exercises/concept/<slug>/` for documentation, stub, tests and exemplar.

**This skill is read-only.**
Do not create, edit or delete repository files.
You may run the read-only checks listed below, and write partial solutions to the scratchpad (never into the repository).
Report findings; apply them only if the user then asks.

## Workflow

### 1. Find the exercise and its context

1. Take the exercise slug from the user.
   If they give a concept slug instead, find the exercise in `exercises.concept[]` of `config.json` whose `concepts` lists it.
   If they say something like "review this", use the exercise most recently created or discussed.
   Ask only if none of these gives a slug.
2. Read its entry in `config.json`: `concepts`, `prerequisites` and `status`.
3. Read the concept's entry in `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`.
4. Read the concept's `introduction.md` and its prerequisites' introductions, to establish what the learner knows.
5. Read the Markdown rules in `CLAUDE.md`, and **The learner** section of the `review-concept-docs` skill: review the docs as that learner.

### 2. Read every file

In `exercises/concept/<slug>/`:

1. `.docs/instructions.md`
2. `.docs/hints.md`
3. `.docs/introduction.md.tpl`, which should contain only `# Introduction` and `%{concept:<concept>}`, and the generated `.docs/introduction.md`
4. `.meta/config.json` and `.meta/design.md`
5. `<slug>.scm` (the stub)
6. `test.scm`
7. `.meta/exemplar.scm`
8. `test-util.ss` and `Makefile`, which must be identical to the copies in `exercises/concept/lasagna/` (check with `cmp`)

### 3. Run the checks

From the repository root, and record the exact result of each:

```sh
bin/verify-exercises -e <slug>
bin/verify-exercises --validate-output -e <slug>
bin/verify-exercises-chez -e <slug>
make -k -C exercises/concept/<slug> check-all
bin/configlet lint
bin/configlet generate
bin/configlet fmt
```

- The Guile checks must pass.
  A Chez failure is a Suggestion unless `.meta/design.md` says the exercise is meant to work under Chez.
- `make -k ... check-all` runs the stub, which should fail cleanly: `Passed 0/N tests`, not an unbound-variable or read error.
  `lasagna` is the exception: its stub is only comments.
- `bin/configlet generate` and `bin/configlet fmt` without `-u` only report; they should find nothing outdated or unformatted.
- Check that the exercise is accretive: for one or two values of K, write a solution with tasks 1..K done and the rest as stubs to the scratchpad, and run `guile test.scm <absolute path>` from the exercise directory.
  Expect K "Well done!" lines.

If a check cannot run, say so; never report it as passed.

### 4. Review four areas

#### A. Instructions, hints and metadata

- **Readable for the learner**: no abrupt jumps, dense sentences, jargon without context, or overload.
- **Complete tasks**: a short story, then numbered `## N. Title` tasks.
  Each names the procedure, its parameters in order, what it returns, and any edge cases or errors, with a Scheme example using `; =>`.
- **Prerequisites only**: nothing in the instructions needs Scheme the learner hasn't been taught.
- **Hints**: a `## General` section, then one section per task with the same headings as the instructions.
  Hints point towards the right idea or procedure and link to documentation; they never give a line that can be copied into the solution.
- **Common slips**: check the instructions and hints for the slips listed under **Common slips** in the `review-concept-docs` skill.
  In particular, a mention of another concept in `hints.md`, such as "as in the Numbers concept", needs a `concept-` link, and the exercise's data may use only kinds of value up its prerequisite chain.
- **Markdown**: follows `CLAUDE.md` (ventilated prose, blank lines around headings and lists, heading levels, reference-style links with the right label prefixes).
- **Wording**: follows `CLAUDE.md` (no contractions, and Guile before Chez Scheme where they differ).
- **`.meta/config.json`**: `authors`, `files` (solution `<slug>.scm`; test `test.scm` and `test-util.ss`; exemplar `.meta/exemplar.scm`) and a one-sentence `blurb`, consistent with `config.json`.
- **`.meta/design.md`**: each learning objective is taught (in the introduction, instructions or hints) and practised (in a task and its tests).
  Nothing listed under Out of scope is needed by any task.

#### B. Stub

- Every name the instructions describe and the tests use is defined, with the same parameter names and order.
- Each body is the placeholder `'implement-me!`, and the stub contains no part of the solution.
- It starts with `(import (rnrs))`, unless the exercise needs another library.

#### C. Tests

- `test.scm` loads `test-util.ss`, defines one suite per task (`task-1`, `task-2`, ...) in task order, and ends with `(run-tasks-with-cli "<slug>.scm" (list task-1 ...))` (not `run-with-cli`, which reports no task numbers).
- Every description starts with its task number.
- Every task, and every example in the instructions, is covered.
- Edge cases (zero, negative numbers, empty strings or lists, and so on) and any documented errors are tested; errors with `test-error`.
- The comparison predicate fits the value: for example, `=` for numbers, `equal?` for strings and lists.

#### D. Exemplar

- Idiomatic, portable R6RS, using only the concept and its prerequisites.
- Clear names in the track's hyphenated style, standard indentation, no dead code or debugging output.
- Models the style the learner should copy.

### 5. Report

Organize the report as:

1. **Summary**: whether the exercise is ready, and the number of findings at each severity.
2. **Checks**: each command run and its result.
3. **Instructions, hints and metadata**
4. **Stub**
5. **Tests**
6. **Exemplar**

Tag each finding with a severity:

- **Must Fix**: a failing check, a wrong or missing test, a mismatch between instructions, stub and tests, solution code in the stub, or something the learner hasn't been taught that blocks them.
- **Suggestion**: clearer wording, better hints, more idiomatic code, stronger edge-case tests, or a Chez failure.
- **Nit**: minor style or Markdown issues.

Give each finding its file and line number, what is wrong, and a concrete suggested edit.
If an area has no findings, write `No issues found.`
