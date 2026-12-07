# Design

## Goal

Teach the `conditionals` concept: comparing numbers, and choosing between values with `cond` (or `if`).

## Learning objectives

- Compare numbers with `=`, `<`, `>`, `<=` and `>=`.
- Use `cond` with several clauses and a final `else` to choose a value.
- Know that `cond` uses the first clause whose test is true, so the order of the clauses matters.
- Know that `if` and `cond` are expressions that return a value.

## Out of scope

- `when` and `unless`, which are used for effects such as printing, and are in `about.md` only.
- An `if` with no alternative, and a `cond` with no `else`.
- Comparing values other than numbers.
- `case`.

## Concepts

- `conditionals`: comparisons, `if` and `cond`.

## Prerequisites

- `numbers`: decimals, and `floor` and `exact` for task 3.
- `booleans`: `#t` and `#f`, and that only `#f` counts as false.

## Notes for maintainers

- Adapted from the Julia exercise.
- Decimal results are compared with `approx?`, to a tolerance of `1e-6`, so `success-rate` may return `0` or `1` instead of `0.0` or `1.0`.
- Task 3 must return an exact integer, so `test.scm` checks it with `exact=?`, which fails a result such as `19.0`.
- At speed 0, `(* 221 0 0.0)` is `0.0` in Guile but exact `0` in Chez Scheme; both pass the tests.
