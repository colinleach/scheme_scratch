# Decisions

This log records the decisions behind the Scheme track's concept syllabus: what was decided, why, what else was considered, and how to reverse it.
Read it with `REVIEW_GUIDE.md`, which says how to review the syllabus.

Each decision says who made it:

- **Maintainer**: the track maintainer chose it, usually between options put to them.
- **Proposed**: proposed while writing the content, and accepted when the maintainer committed it, but never discussed on its own.
  These are the ones most worth a reviewer's second look.

Decisions marked ✅ in `LEARNING_PATH_ROADMAP.md` are built, and reversing one means changing the files named here.

## Syllabus structure

### S1. One concept per exercise

- **Decision**: each concept exercise teaches exactly one concept, and each concept is taught by at most one exercise, as on the Julia and R tracks.
- **Why**: it keeps each exercise small, and makes the prerequisite graph say exactly what a learner knows.
  Common Lisp's syllabus, where exercises teach several concepts, was considered and rejected.
- **Decided by**: Maintainer.

### S2. Start of the syllabus: `booleans`, `conditionals`, then `numbers`

- **Decision**: `conditionals` comes before `numbers`, and both depend only on `booleans`.
  Decided on 2026-12-09.
  It replaces Julia's order, where `numbers` and `booleans` both depended only on `basics`, and `conditionals` on both.
- **Cost**: the `numbers` exercise, `currency-exchange`, can't use any branching, and the `conditionals` exercise, `cars-assemble`, can't use `exact` or rounding.
  So its task 3 returns a decimal average, rather than a whole number of cars as in Julia.
- **Reverse by**: making `numbers` depend only on `basics`, and adding it to the prerequisites of `conditionals`; then restoring the rounding in task 3 of `cars-assemble` if wanted.
- **Decided by**: Maintainer.

### S3. Docs-only concepts

- **Decision**: a concept with no suitable exercise in any track can be written as docs only, to give later concepts something to link to.
  Its roadmap entry says "Concept Exercise: None: docs only".
  `multiple-values` and `quasiquote` are docs only.
- **Consequences**:
  - `bin/configlet lint` accepts a concept that no exercise teaches.
  - No exercise can list a docs-only concept as a prerequisite, since none teaches it.
    So `reporting-for-duty` doesn't depend on `multiple-values`, and uses `call-with-string-output-port` rather than `open-string-output-port`, which returns two values.
    `signal-stencils` lists only `equality`, although the roadmap suggests `quasiquote` too.
  - The flowchart doesn't draw docs-only concepts.
- **Decided by**: Maintainer.

### S4. The later concepts

- **Decision**: after the first 22 concepts, four more were planned: `multiple-values` (docs only), `string-ports` with `reporting-for-duty`, `quasiquote` (docs only) and `macros`.
  `macros` started as docs only, and later got `signal-stencils`, adapted from Factor.
- **Not planned**: dates and times, regular expressions and random numbers, which R6RS doesn't cover, and continuations (`call/cc`), as too advanced for now.
- **Decided by**: Maintainer.

### S5. Reuse existing stories

- **Decision**: every exercise adapts an existing Exercism exercise, preferring Julia and R, so every story already has an icon.
  `forked_from` in each `.meta/config.json` names the source.
- **Decided by**: Maintainer.

### S6. A taller, narrower concept tree

- **Decision**: the prerequisites were redrawn on 2026-12-12, so that the core concepts come one after another, and no arrows cross in the flowchart.
  `lists` needs `conditionals` and `numbers`; `recursion`, `strings` and `let` each need `lists`; `lambda` needs all three; `tail-recursion`, `higher-order-procedures` and `symbols` each need `lambda`; and `chars` needs those three.
  Most later concepts then hang from `chars`, and `macros` from `equality`.
- **Why**: a learner meets the concepts in a clearer order, with some prioritization of what the maintainer wants students to know first.
- **Check**: every exercise kept, up its new prerequisite chain, every concept it listed before, so no exercise or introduction relies on a concept it no longer has.
  `config.json` lists only the direct prerequisites, which are the flowchart's arrows.
- **Cost**: some exercises list a prerequisite they do not use, only to set the order; each `design.md` says which.
  Concepts such as `symbols` and `chars` come later, so learners wait longer for them.
- **Reverse by**: restoring the prerequisites in the roadmap and `config.json` from git history, and regenerating the flowchart.
- **Decided by**: Maintainer.

## Portability

### P1. Guile is guaranteed, Chez Scheme where possible

- **Decision**: the test runner uses only GNU Guile, so every exercise must pass under Guile.
  Exercises and docs also aim to work under Chez Scheme, which some students prefer, especially on Windows.
- **Practice**: code keeps to R6RS, starting with `(import (rnrs))`.
  Where Guile and Chez Scheme differ, the docs say so, naming both, rather than describing one of them as "Scheme".
  Every snippet in the concept docs was run under both: Guile 3.0.9 and Chez Scheme 9.5.8.
- **Decided by**: Maintainer.

### P2. Strings without search

- **Decision**: R6RS has no procedure to search inside a string; `string-contains` and `string-index` are Guile-only.
  So the `strings` exercise, `log-levels`, finds text by comparing the start of a line with `string=?`, at positions worked out from `string-length`.
- **Cost**: the log format is strict: one space after the colon, and no trailing whitespace.
- **Decided by**: Maintainer.

### P3. Behaviour that differs between Guile and Chez Scheme

These differences shaped exercises and tests, and the docs mention each one:

- `equal?` compares the fields of records in Guile, but compares records as `eqv?` in Chez Scheme (see E5).
- The who of a built-in error's condition is a string in Guile, and a symbol in Chez Scheme.
- `(div 7 0)` is not an assertion violation in Guile; `(/ 1.0 0)` raises an error in Guile, but is `+inf.0` in Chez Scheme.
- `sort` (not R6RS) takes the list first in Guile, and the comparison first in Chez Scheme; the docs teach `list-sort`.
- `number->string` gives lowercase hexadecimal digits in Guile, and uppercase in Chez Scheme.
- `bitwise-arithmetic-shift-left` with a negative amount shifts the other way in Guile, and is an error in Chez Scheme.
- Chez Scheme evaluates the arguments of a call in no fixed order: `(list (read p) (read p) (read p))` gives `(2 3 1)` there, and `(1 2 3)` in Guile.
- Returning several values where one is expected is an error in Chez Scheme; Guile keeps the first value.
- Guile's built-in `format` handles only simple directives without `(ice-9 format)`.
- Guile reads `\x` in a string as exactly two hexadecimal digits by default; `string-upcase` of `"ß"` is `"SS"` in Chez Scheme but unchanged in Guile.
- An unquoted vector literal, such as `#(1 2)`, is accepted by Guile and rejected by Chez Scheme.

## Concept docs

### C1. Two documents per concept

- **Decision**: `introduction.md` holds only what the exercise needs, without giving the solution away.
  `about.md` is the full reference, read after the exercise, and covers the roadmap's whole **Teaches** list.
- **Decided by**: Maintainer.

### C2. Teach only what the prerequisites have taught

- **Decision**: each document assumes only what the concepts up its prerequisite chain teach.
  Anything else is explained where it is used, or, in `about.md`, credited to the concept that teaches it, as in "from the Records concept".
- **Decided by**: Maintainer; applied by every docs review.

### C3. Links between concepts

- **Decision**: a mention of another concept is linked to its page on the Exercism website, with a `concept-` label.
  Introductions link only to concepts up the prerequisite chain; `about.md` may also link forward, and to docs-only concepts.
- **Consequence**: these links are broken until the track is published.
  `CLAUDE.md` has the rule.
- **Decided by**: Maintainer.

### C4. Markdown style

- **Decision**: ventilated prose (one sentence per line), reference-style links with labels prefixed `ref-r6rs-`, `ref-chez-`, `ref-guile-`, `wiki-`, `concept-` or `web-`, and the other rules in `CLAUDE.md`.
- **Decided by**: Maintainer.

## Exercise and test conventions

### T1. Stubs define every name with a placeholder

- **Decision**: each stub defines every name with the placeholder `'implement-me!`, so that the tests for finished tasks pass while later tasks are still stubs.
  A missing name would stop the run with an unbound variable, and the website would then show a single error rather than results per task.
- **Exceptions**:
  - `lasagna`'s stub has only comments, because `basics` teaches how to define a procedure.
  - Stubs whose task is to define a record type (`bandwagoner` tasks 1 to 3, the `machine-error` record in `factory-sensors`) have only comments, since a placeholder can't stand in for the procedures that `define-record-type` makes.
    Their tests call the solution inside a `lambda`, so an undefined name fails only its own tests.
  - `signal-stencils` defines each macro with a single placeholder clause, `(_ . anything)`, which matches every use.
- **Decided by**: Maintainer (the convention); Proposed (the record and macro forms).

### T2. One test suite per task

- **Decision**: `test.scm` has one suite per task, `task-1`, `task-2` and so on, and each test's description starts with its task number.
  Locally, the first failing suite stops the run; on the website (`--docker` mode), every test is reported.
- **Decided by**: Maintainer.

### T3. Test-writing rules

Learned from mistakes while writing the tests:

- Expected values are evaluated, so lists and vectors must be quoted: `'(73 9)`, `'#(1 2)`.
- Booleans are compared with `eq?`, so a predicate must return `#t` or `#f`, not just a true value.
- Strings are compared with `equal?` rather than `string=?`, which raises an error when an unfinished task returns `'implement-me!`.
- Numbers that must be equal but not `eq?` are computed separately, since Guile can merge equal quoted numbers in one quoted list into one object.
- A test of a raised condition wraps the call in `guard`, ending with `'no-exception`, so that a solution that returns normally fails.
- `test.scm` may define its own predicates, such as `approx?` and `exact=?`, which check `number?` first so that an unfinished task reports `actual: implement-me!`.
- **Decided by**: Proposed.

### T4. Macro tests evaluate each use inside the test

- **Decision**: in `signal-stencils`, each test quotes a use of the macro, and `run-macro` in `test.scm` evaluates it with `eval` when the test runs.
- **Why**: written directly in a test, a use that matches none of the student's patterns raises a syntax error while the test form is expanded.
  That stops the whole run, and on the website shows one error instead of results per task.
  Inside `eval`, the error is caught by the test, which fails alone.
- **Reverse by**: writing each use inside a `(lambda () ...)` instead.
- **Decided by**: Proposed.

## Changes from the source exercises

Each exercise's `.meta/design.md` has the details, under **Notes for maintainers**.

### E1. Tasks added to the source exercises

New tasks, added so that the exercise practises something from the concept's **Teaches** list that the source didn't:

| Exercise                    | New task                                       | Practises                           |
| --------------------------- | ---------------------------------------------- | ----------------------------------- |
| `bird-count`                | 6, `fix-counts`                                | building a list on the way back     |
| `log-levels`                | 4 and 5                                        | `number->string`, `string->number`  |
| `port-palermo`              | 3, `ship-cargo`; 5, `valid-identifier?`        | `eq?` on symbols, `symbol?`         |
| `marios-marvellous-lasagna` | 2 and 3                                        | `let*`, internal `define`           |
| `cheese-club`               | 5, `cheese-scores`                             | a fold                              |
| `high-score-board`         | 6 and 7                                        | `hashtable-update!`, `hashtable-keys` |
| `problematic-probabilities` | 5, `simplest-ratio`                            | `rationalize`                       |
| `secrets`                   | 5, `bit-on?`                                   | `bitwise-bit-set?`                  |
| `reporting-for-duty`        | 4, `read-two-quarters`                         | `open-string-input-port`, `read`    |
| `signal-stencils`           | 4, `signal-case`                               | literals, hygiene                   |

- **Decided by**: Proposed.

### E2. Tasks replaced

- `coordinate-transformation`: Clojure's `memoize-transform` needs mutable state, which the syllabus hasn't reached, so it is replaced by `bounded-transform`.
- `elyses-enchantments`: Julia's tasks that insert and remove cards don't suit a fixed-length vector, so they are replaced by tasks that do.
  **Decided by**: Maintainer.
- `ordering-ordeal`: Julia's tasks rely on sort permutations, which R6RS lacks, so they are replaced by tasks on sorting lists, a vector in place, and pairs with a custom comparison.
  **Decided by**: Maintainer.
- `signal-stencils`: Factor's `repeat-quot` takes a literal count, which `syntax-rules` can't count with, so it is dropped; `compose-many` becomes `chain`, and `each-literal` becomes `collect`.
- `tracks-on-tracks-on-tracks`: Elm's "exciting list" task is left out, since it needs string comparison.
- **Decided by**: Proposed, except where marked.

### E3. Data adapted to Scheme

- `cheese-club`: Julia's dictionary and matrix become plain lists (Maintainer).
- `inventory-management`: items are symbols rather than strings, so that `assq` is the natural lookup.
- `high-score-board`: names are strings, so the table needs `(make-hashtable equal-hash equal?)`.
- `coordinate-transformation`: coordinates are lists, since vectors come later.
- `factory-sensors`: Julia's `nothing` is `#f`; Julia's `ArgumentError` and `DomainError` become an assertion violation and an error; checks return `#t` rather than writing log messages.
- `secrets`: every value is non-negative, since R6RS integers have no fixed size and there is no logical shift; Julia's negative 32-bit test value becomes its unsigned form, `2150633639`, with the same expected result.
- `reporting-for-duty`: `display`, `write` and `newline` replace Common Lisp's `format` directives, and the tests use numbers, lists, strings and booleans rather than symbols, which were not a prerequisite when it was written.
- **Decided by**: Proposed, except where marked.

### E4. Prerequisites added beyond the roadmap's first plan

- `factory-sensors` (errors) needs `let`, for `machine-monitor`; since S6, it is up the chain through `records`.
- `elyses-enchantments` (vectors) needs `higher-order-procedures` (Maintainer); since S6, it is up the chain through `chars`.
- `ordering-ordeal` (sorting) needs `vectors` and `association-lists` (Maintainer).
- **Decided by**: Proposed, except where marked.

### E5. `bandwagoner` (records)

- The story is F#'s, not Elm's (Maintainer).
- `replace-coach!` changes the team in place, with the mutator, rather than returning a new team as F# does, so that mutable fields are practised (Maintainer).
- Two teams are the same if they have the same name and coach's name, ignoring their stats.
  F# compares every field, which Guile's `equal?` does for records but Chez Scheme's doesn't, so neither `equal?` nor `eq?` is the answer in both (Proposed).
- Two tests check that only the coach field is mutable, by checking that `team-name-set!` and `team-stats-set!` are unbound.
  They pass against the empty stub too, so the website shows them as passing before the learner starts (Proposed).

## Tooling

### K1. A skill for each step

- **Decision**: the work was done with project skills in `.claude/skills/`: `syllabus-design`, `find-concept-exercises`, `add-concept`, `review-concept-docs`, `add-concept-exercise`, `review-concept-exercise`, `flowchart`, and `concept-cycle`, which chains the writing and review skills and applies every review finding.
  `add-concept` and `add-concept-exercise` stay separate skills.
- **Consequence**: every concept and exercise went through the same writing and review steps, and the reviews' findings were applied without the maintainer choosing between them.
  The maintainer read and committed each cycle.
- **Decided by**: Maintainer.

### K2. A generated, pruned flowchart

- **Decision**: `flowchart.md` is generated from the roadmap by the `flowchart` skill.
  Arrows implied by a longer path are left out (a transitive reduction), so the diagram shows the shortest description of the same dependencies.
- **Decided by**: Maintainer.

## Open questions

- Exercises for the docs-only concepts, `multiple-values` and `quasiquote`.
- Whether Exercism's Scheme test runner can report a per-task `task_id`; `test-util.ss` reports none.
- When to move exercises from `wip` to `beta`, and set `status.concept_exercises` to `true` in `config.json`.
