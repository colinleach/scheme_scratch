# Design

## Goal

Teach the `basics` concept: enough Scheme to understand the structure of an Exercism exercise.

## Learning objectives

- Read and write prefix-notation expressions.
- Use `+`, `-` and `*` on integers.
- Define a top-level value with `define`.
- Define a procedure with one or more parameters, and know that it returns its last expression.
- Call a procedure, including from inside another procedure.

## Out of scope

- `lambda` as a separate form, `let`, and local definitions.
- Conditionals and booleans.
- Rational and floating-point arithmetic beyond a mention in the introduction.
- Strings, lists, and anything else beyond the minimum for a first exercise.

## Concepts

- `basics`: expressions, arithmetic, and defining values and procedures.

## Prerequisites

There are no prerequisites.

## Notes for maintainers

- The stub defines every name with the placeholder `'implement-me!`, so that a student who has finished only some tasks sees those tasks' tests pass.
  If a student deletes a stub definition, the whole test file fails with an unbound-variable error.
- `test.scm` has one suite per task, and each description starts with its task number.
