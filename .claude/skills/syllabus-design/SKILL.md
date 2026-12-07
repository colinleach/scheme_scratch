---
name: syllabus-design
description: Propose an ordered syllabus of concepts and concept exercises for the Exercism Scheme track, based on the syllabi of other tracks. Use when asked to plan, outline, extend or reorder the Scheme syllabus, or to decide which concept comes next.
---

# Syllabus design

This never starts from a blank sheet.
Many other tracks have a syllabus, and they are not all equally successful.

## Tracks to copy from, best first

All are under `../../exclones/<track>/`; read `config.json` (`concepts[]` and `exercises.concept[]`) and `concepts/`.

1. **Julia** and **R**: the user wrote most of these, so they show the user's style.
   For the more advanced concepts, large parts of the introductions can be adapted, for example on Unicode characters or dates and times.
2. **Clojure**: a good syllabus structure, but the content lacks detail.
3. **Common Lisp**: some good write-ups, but many exercises teach several concepts at once, which this track does not allow.

To see which tracks teach a concept, use the `find-concept-exercises` skill or `../../exclones/concept_exercises.md`.

## Rules

These are enforced by `bin/configlet lint` or are track policy:

- The first concept is `basics`, taught by an exercise named `lasagna` (not a longer name such as `lucians-luscious-lasagna`).
- Concepts and concept exercises are strictly 1:1, as in Julia and R: each exercise teaches exactly one concept, and each concept is taught by exactly one exercise.
- Every exercise except `lasagna` has one or more `prerequisites`, and each prerequisite must be a concept taught by some other exercise.
- The prerequisite graph has no cycles.
- Each exercise must be solvable with its own concept plus those up its prerequisite chain.

The 1:1 rule makes the start of the syllabus harder to design: `conditionals` and `numbers` tend to compete for which comes first.
The roadmap records the user's provisional choice (Julia's order: `numbers` and `booleans` side by side, then `conditionals`) under **Open questions**.
The user may revisit it; don't change it without asking.

## Scheme-specific constraints

The test runner uses only Guile, so exercises must run under Guile.
Chez Scheme is not fully supported, but exercises should also work under it where possible.
Keep to what R6RS covers and both implementations support.
Some topics vary by implementation, such as hash tables, string ports, records (R6RS `define-record-type` versus SRFI-9), and `format`.
Call out each exception where a concept depends on one of these.

## What to produce

The plan lives in `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`, which the other skills read.
Read it first, and propose changes to it rather than starting again.

1. Show the proposal as an ordered table with the columns: concept slug, exercise slug, prerequisites, source track/exercise to adapt.
2. Once the user agrees, write it into the roadmap: one ``### `<concept>` `` entry per concept, in syllabus order, each with **Prerequisites**, **Teaches**, **Concept Exercise** and, where needed, **Note** lines, following the `basics` entry.
   Don't change entries marked ✅ without asking, since their docs and exercise already exist.
   Record undecided choices under **Open questions**.
3. After changing the roadmap, run the `flowchart` skill to regenerate `docs/learning-path-development/flowchart.md`.
4. On request, a draft of `concepts[]` and `exercises.concept[]` for `config.json`, with `status: "wip"` and placeholder UUIDs that `bin/configlet uuid` will replace.
