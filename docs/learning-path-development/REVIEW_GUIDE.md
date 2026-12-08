# Reviewing the concept syllabus

The Scheme track had practice exercises but no concept syllabus.
This fork now has one: 26 concepts and 24 concept exercises, all written but none yet reviewed by anyone other than the maintainer.
This guide says what exists, where to find it, how to check it, and what to look out for.
`DECISIONS.md` explains why things are the way they are, and `REVIEW_TRACKER.md` records the review's progress.

## What exists

Every exercise has the status `wip` in `config.json`, and `status.concept_exercises` is still `false`, so none of them is visible to students yet.

| #  | Concept                  | Exercise                     | Prerequisites                                   | Adapted from                       |
| -- | ------------------------ | ---------------------------- | ----------------------------------------------- | ---------------------------------- |
| 1  | `basics`                 | `lasagna`                    | none                                            | Julia                              |
| 2  | `numbers`                | `currency-exchange`          | basics                                          | Julia                              |
| 3  | `booleans`               | `annalyns-infiltration`      | basics                                          | Julia                              |
| 4  | `conditionals`           | `cars-assemble`              | numbers, booleans                               | Julia                              |
| 5  | `lists`                  | `tracks-on-tracks-on-tracks` | conditionals                                    | Elm, Clojure                       |
| 6  | `recursion`              | `bird-count`                 | lists                                           | Elixir                             |
| 7  | `strings`                | `log-levels`                 | conditionals                                    | Julia                              |
| 8  | `symbols`                | `port-palermo`               | lists, strings                                  | Ruby                               |
| 9  | `chars`                  | `squeaky-clean`              | strings, recursion                              | Julia                              |
| 10 | `let`                    | `marios-marvellous-lasagna`  | numbers                                         | Elm                                |
| 11 | `lambda`                 | `coordinate-transformation`  | let, lists                                      | Clojure                            |
| 12 | `higher-order-functions` | `cheese-club`                | lambda                                          | Julia                              |
| 13 | `tail-recursion`         | `pipers-pie`                 | recursion, let                                  | Elm                                |
| 14 | `association-lists`      | `inventory-management`       | symbols, higher-order-functions                 | Julia                              |
| 15 | `hash-tables`            | `high-scores`                | association-lists                               | Common Lisp                        |
| 16 | `vectors`                | `elyses-enchantments`        | lists, tail-recursion, higher-order-functions   | Julia                              |
| 17 | `equality`               | `key-comparison`             | chars, symbols, vectors                         | Common Lisp                        |
| 18 | `records`                | `bandwagoner`                | symbols, conditionals                           | F#                                 |
| 19 | `errors`                 | `factory-sensors`            | records, let                                    | Julia                              |
| 20 | `rational-numbers`       | `problematic-probabilities`  | numbers, higher-order-functions                 | Julia                              |
| 21 | `sorting`                | `ordering-ordeal`            | higher-order-functions, vectors, association-lists | Julia                           |
| 22 | `bitwise-operations`     | `secrets`                    | numbers, conditionals                           | Julia                              |
| 23 | `multiple-values`        | none: docs only              | (let, lambda)                                   |                                    |
| 24 | `string-ports`           | `reporting-for-duty`         | strings, higher-order-functions                 | Common Lisp                        |
| 25 | `quasiquote`             | none: docs only              | (symbols, lists)                                |                                    |
| 26 | `macros`                 | `signal-stencils`            | lambda                                          | Factor                             |

The prerequisites of docs-only concepts are only a suggested reading order, in brackets, since no exercise teaches those concepts.
`flowchart.md` draws the same graph, without the arrows that a longer path already implies.

## Where things are

| Path                                                    | What it is                                                                  |
| ------------------------------------------------------- | --------------------------------------------------------------------------- |
| `docs/learning-path-development/LEARNING_PATH_ROADMAP.md` | The plan: each concept's prerequisites, what it teaches, and its exercise |
| `docs/learning-path-development/flowchart.md`           | The prerequisite graph as a Mermaid diagram, generated from the roadmap     |
| `docs/learning-path-development/DECISIONS.md`           | Why things are as they are, and who decided                                 |
| `docs/learning-path-development/REVIEW_TRACKER.md`      | What has been reviewed, decisions to confirm, and findings                  |
| `concepts/<concept>/about.md`                           | The full reference, read after the exercise                                 |
| `concepts/<concept>/introduction.md`                    | The short version, read before and during the exercise                      |
| `concepts/<concept>/links.json`                         | Further reading                                                             |
| `exercises/concept/<slug>/.docs/instructions.md`        | The story and tasks                                                         |
| `exercises/concept/<slug>/.docs/hints.md`               | Hints for each task                                                         |
| `exercises/concept/<slug>/<slug>.scm`                   | The stub the student starts from                                            |
| `exercises/concept/<slug>/test.scm`                     | The tests, one suite per task                                               |
| `exercises/concept/<slug>/.meta/exemplar.scm`           | The reference solution                                                      |
| `exercises/concept/<slug>/.meta/design.md`              | Learning objectives, scope, and notes on what changed from the source       |
| `config.json`                                           | The `concepts` and `exercises.concept` entries                              |
| `.claude/skills/`                                       | The skills used to write and review everything                              |

Some files are generated, and must not be edited by hand:

- Each exercise's `.docs/introduction.md` is built from its concept's `introduction.md` by `bin/configlet generate -u -y`.
  Review the concept's file instead.
- `flowchart.md` is built from the roadmap by `python3 .claude/skills/flowchart/generate_flowchart.py`.

`test-util.ss` and the `Makefile` are identical copies in every exercise.

## How the content was made

Each concept went through the same steps, using the skills in `.claude/skills/`:

1. Write the concept's docs, starting from the same concept on another track, usually Julia's, R's or Common Lisp's.
2. Review the docs as a learner who knows only the prerequisite concepts, and apply every finding.
3. Write the exercise, adapting an existing exercise from another track.
4. Review the exercise (instructions, hints, stub, tests and exemplar), and apply every finding.
5. The maintainer reads the result, and commits it.

Every snippet in the docs was run under Guile 3.0.9 and Chez Scheme 9.5.8.
Every exercise was checked by running:

- its exemplar under both implementations;
- its stub, which must fail cleanly;
- partial solutions, one more task at a time;
- a few deliberately wrong solutions, each of which had to fail at the right task.

The drafts were written with an AI assistant.
The checks above catch code that doesn't run, but not prose that is plausible and wrong, so the most useful review is a careful human reading.

## How to review a concept

1. Read the concept's roadmap entry: its **Prerequisites** and **Teaches** list.
2. Read `introduction.md` as a learner who knows only the concepts up the prerequisite chain (see the table above, or `flowchart.md`).
   Then read the exercise's `instructions.md`: does the introduction prepare for every task, without giving the solution away?
3. Read `about.md` as someone who has finished the exercise and wants a reference.
4. Check any claim you doubt in a REPL, under `guile`, and under `scheme` (Chez) where the docs mention it.
5. Check the links in `links.json` and at the bottom of each file.
   Links with a `concept-` label point to the Exercism website, and are broken until the track is published.

## How to review an exercise

Run these from the repository root:

```sh
bin/verify-exercises -e <slug>                    # the exemplar passes under Guile
bin/verify-exercises-chez -e <slug>               # and under Chez Scheme
bin/verify-exercises --validate-output -e <slug>  # the test runner's output is valid
make -k -C exercises/concept/<slug> check-all     # the stub fails cleanly
bin/configlet lint
```

The stub should report `Passed 0/N tests` for task 1, not an unbound variable or a read error.
`lasagna` is the exception: its stub is only comments.

The best review is to solve the exercise as a student would:

1. Copy the stub somewhere outside the repository.
2. Read only the generated `.docs/introduction.md` and `instructions.md`, and use `hints.md` only when stuck.
3. Run the tests against your solution, from the exercise's directory:

   ```sh
   guile test.scm /absolute/path/to/your-solution.scm
   scheme --script test.scm /absolute/path/to/your-solution.scm
   ```

4. Compare your solution with `.meta/exemplar.scm`.
   Is the exemplar the solution a mentor would hope to see?
   Would a reasonable different solution fail a test?

Then read `.meta/design.md`: each learning objective should be taught by the introduction, instructions or hints, and practised by a task.

## What to look out for

### Plausible but wrong claims

Several wrong claims were caught and fixed during writing, such as that Guile reads SRFI-9 records without `use-modules`, that Java has a built-in fraction class, and that Chez Scheme always evaluates arguments right to left.
Others may remain.
Be most suspicious of:

- statements about what Guile or Chez Scheme does, especially error messages and printed output;
- statements about other languages, made for comparison;
- "always" and "never".

### Knowledge the learner doesn't have yet

Each introduction should use only what its prerequisite chain teaches.
Reviews caught many slips, such as `apply`, `display`, characters and symbols used before they were taught.
Check the chain in `flowchart.md`; a concept on another branch is as unknown to the learner as a later one.
`about.md` may mention later concepts, but should say which concept teaches them.

### Exercises that differ from their source

`DECISIONS.md` lists the tasks added, replaced or changed (E1 to E5).
Decisions marked **Proposed** were never discussed on their own, so check that each one makes sense.
In particular:

- new tasks added to practise a procedure: are they natural, or bolted on?
- `bandwagoner`'s definition of "the same team", and its tests of unbound mutators;
- `secrets` with only non-negative values;
- `signal-stencils`, one of only two macros exercises on Exercism (the other is Factor's, its source), and its unusual test structure.

### What the tests can't check

- That a solution recurses (`bird-count`), is tail-recursive (`pipers-pie`), uses the form a task asks for (`marios-marvellous-lasagna`), or compares symbols rather than strings (`port-palermo` task 4).
  Mentors and any future analyzer must check these.
- `inventory-management`'s task 1 passes on its own only if `create-inventory` doesn't call task 2's `add-items`; the hints suggest doing task 2 first.
- Two tests in `bandwagoner`, three in `high-scores` and two in `elyses-enchantments` (each checks that something is left unchanged), and one in `ordering-ordeal`, pass against the stub, so the website shows them as passing before the student starts.

### Guile and Chez Scheme

The track guarantees Guile.
Exercises also pass under Chez Scheme, but a student's own solution may not: for example, `make-equal-hashtable` works only in Chez Scheme, and an unquoted vector literal only in Guile.
`DECISIONS.md` (P3) lists the differences that the docs mention.

### Style

- One sentence per line, and the other Markdown rules in `CLAUDE.md`.
- Consistent terms: "procedure" rather than "function", "list" rather than "array", and so on.
- Examples show results with `; =>`.

## Known gaps

- The order of `numbers`, `booleans` and `conditionals` is provisional (`DECISIONS.md`, S2).
- `multiple-values` and `quasiquote` have no exercise.
- `test-util.ss` reports no per-task `task_id`, and it isn't known whether the test runner could use one.
- `bin/verify-exercises-chez`, run on every exercise, stops at the practice exercise `house`, whose example has an unquoted vector literal; this was so before the fork.
- `strings/about.md` mentions "a later concept" for processing a string one character at a time, without saying which.

## Suggested order

1. The first four exercises, `lasagna` to `cars-assemble`, which every student sees, together with the open question of their order.
2. `lists`, `recursion`, `strings` and `symbols`, where Scheme differs most from the C-like languages that students know.
3. The rest, in syllabus order.
4. The docs-only concepts, and `signal-stencils`, which has only Factor's very different exercise to compare with.

Record progress and findings in `REVIEW_TRACKER.md`: each finding against its file and line, saying whether it is a correction (wrong), a gap (missing or untaught), or a matter of taste.
