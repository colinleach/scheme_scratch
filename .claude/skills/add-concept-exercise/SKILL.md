---
name: add-concept-exercise
description: Write a complete concept exercise for the Exercism Scheme track, given a concept slug. Creates exercises/concept/<slug>/ with the stub, exemplar, task-by-task tests and all docs, adds the entry to config.json, then verifies it under Guile (and Chez where possible). Use when asked to add, write, scaffold or port a concept exercise for a concept, or after add-concept has drafted a concept.
---

# Add Concept Exercise

Full documentation is at <https://exercism.org/docs/building/tracks/concept-exercises>.
Follow the Markdown and link style in `CLAUDE.md`.

`exercises/concept/lasagna/` (concept `basics`) is the model for every concept exercise.
Read it before starting, and copy its structure, except for its stub (see below).

## Before starting

- The concept must already exist in `concepts/<concept>/` and in `concepts[]` of `config.json`.
  If it doesn't, run the `add-concept` skill first.
- Each concept is taught by exactly one exercise, so check that no entry in `exercises.concept[]` already lists this concept.
- Read the concept's entry in the roadmap, `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`: its **Prerequisites**, **Teaches** list and **Concept Exercise** idea.
  If the concept has no entry, propose one (see `syllabus-design`) and confirm it with the user before continuing.
  The exercise may use only its own concept plus those up its prerequisite chain.
- Find a source exercise to adapt with the `find-concept-exercises` skill.
  Prefer an existing story (Julia and R first) over inventing one.

## Files to create

In `exercises/concept/<slug>/`:

- `test-util.ss` and `Makefile`: copy them unchanged from `exercises/concept/lasagna/`.
  They are identical in every exercise.
- `<slug>.scm`: the stub.
  Start with `(import (rnrs))`, then define every name the tasks ask for, with the placeholder `'implement-me!` as the value or procedure body.
  Use the parameter names from the instructions.
  Every name must be defined, or the whole test file fails with an unbound variable instead of failing task by task.
  `lasagna` is the one exception: `basics` teaches how to define a procedure, so its stub has only comments naming what to define, as in Julia.
- `.meta/exemplar.scm`: the reference solution.
  It should be idiomatic, and use only the concept and its prerequisites.
- `test.scm`: start with `(load "test-util.ss")`.
  Define one suite per task, `task-1`, `task-2`, ..., each a quasiquoted list of `test-success` / `test-error` forms.
  Start each description with the task number, as in `"2. preparation time for two layers"`.
  End with `(run-with-cli "<slug>.scm" (list task-1 task-2 ...))`.
  To test a top-level value rather than a procedure, pass it as the procedure with `'()` as the arguments.
  Aim for 3 or more tests per task, including edge cases from the instructions.
- `.docs/introduction.md.tpl`: exactly these lines, which pull in the concept's `introduction.md`:

  ```markdown
  # Introduction

  %{concept:<concept>}
  ```

  If the concept's `introduction.md` is still a stub, write it first.
  Then generate `.docs/introduction.md` with `bin/configlet generate -e <slug> -u -y`; never edit the generated file by hand.
  Whenever the concept's `introduction.md` changes, run the same command again.
- `.docs/instructions.md`: a short story, then a `## N. Title` section per task.
  Each section names the procedure, says what it takes and returns, and shows an example as a Scheme code block with `; =>` before the result.
- `.docs/hints.md`: a `## General` section, then a section per task with the same `## N. Title` headings as the instructions.
  Hints point to the right tool and link to documentation; they don't give the answer.
- `.meta/design.md`: the sections Goal, Learning objectives, Out of scope, Concepts, Prerequisites.
- `.meta/config.json`: `authors`, `contributors`, `files` (solution `<slug>.scm`; test `test.scm` and `test-util.ss`; exemplar `.meta/exemplar.scm`), `blurb`, and `forked_from` (for example `["julia/lasagna"]`) if adapted from another track.

Then add an entry to `exercises.concept[]` in `config.json`, in syllabus order:

```json
{
  "slug": "<slug>",
  "name": "<Title Case Name>",
  "uuid": "<from bin/configlet uuid>",
  "concepts": ["<concept>"],
  "prerequisites": ["<concept>", ...],
  "status": "wip"
}
```

## Portability

The test runner uses only Guile, so code must run under Guile.
Chez Scheme is not fully supported, but some students prefer it (especially on Windows), so keep to R6RS and make the exercise work under Chez too where possible.
If something works only under Guile, say so in the summary for the user.

## Verify

Run each of these from the repository root unless noted, and fix anything that fails.

1. The exemplar passes under Guile, and under Chez where possible:

   ```sh
   bin/verify-exercises -e <slug>
   bin/verify-exercises-chez -e <slug>
   bin/verify-exercises --validate-output -e <slug>
   ```

2. The stub runs and fails cleanly: each implementation should report `Passed 0/N tests` for task 1 and list the failures, not stop with an unbound-variable error or a read error.
   `-k` keeps `make` going to Guile after the expected Chez failure.
   Skip this step and the next for `lasagna`, whose stub is only comments.

   ```sh
   make -k -C exercises/concept/<slug> check-all
   ```

3. The exercise is accretive: for each task K, a solution with tasks 1..K done and the rest still stubs passes the tests for 1..K.
   Write each partial solution to the scratchpad, never over the stub, and pass its absolute path to the tests from inside the exercise directory:

   ```sh
   cd exercises/concept/<slug>
   scheme --script test.scm /path/to/partial.scm
   guile test.scm /path/to/partial.scm
   ```

   A local run prints "Well done!" once for each suite that passes, and stops at the first suite that fails, so expect K of them.

4. `bin/configlet lint` passes, and `bin/configlet generate` reports nothing outdated.

## Finish

Update the concept's entry in `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`: mark it ✅, and correct its **Teaches** list or **Concept Exercise** line if the exercise turned out different from the plan.


Summarize the exercise for the user: the tasks, the prerequisites, the source it was adapted from, and anything that didn't fit Scheme.
Leave the changes uncommitted for the user to review.
