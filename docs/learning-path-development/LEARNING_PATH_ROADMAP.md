# Scheme Track Learning Path Roadmap

This document is the plan for the Scheme track's concepts and concept exercises.
It lists every planned concept in syllabus order, with what it teaches and which exercise teaches it.
It is a working document for maintainers, and is not shown on the Exercism website.

The `syllabus-design` skill writes and updates it.
The `add-concept` and `add-concept-exercise` skills read it.

## Design principles

- **One concept per exercise**: each concept is taught by exactly one concept exercise, and each exercise teaches exactly one concept.
- **Prerequisites form a graph**: every concept except `basics` has one or more prerequisites, and each exercise must be solvable with its own concept plus those up its prerequisite chain.
- **Portable R6RS**: the test runner uses only Guile, so every exercise must work under Guile.
  Exercises should also work under Chez Scheme where possible; any exception is noted on its concept below.
- **Reuse existing Exercism stories** where they fit, and invent new stories only where none does.

## Open questions

- Whether `conditionals` or `numbers` comes first after `basics` has not been decided.

## Concepts

A ✅ marks a concept whose docs and exercise both exist.

### `basics` ✅

- **Prerequisites**: None
- **Teaches**: Prefix-notation expressions, `+`, `-`, `*` and `/` on integers, `define` for top-level values and for procedures, implicit return of the last expression, naming conventions, `(import (rnrs))`, and `;` comments.
- **Concept Exercise**: *Lasagna* (`lasagna`, existing story, forked from `julia/lasagna`): compute preparation, remaining and total cooking times with simple procedures.
- **Note**: The stub has only comments, because this concept teaches how to define a procedure; later exercises define every name with an `'implement-me!` placeholder.
