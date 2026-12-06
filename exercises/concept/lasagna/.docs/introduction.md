# Introduction

## Basics

Scheme is a small dialect of Lisp.
This track uses the R6RS standard, and your code is tested with GNU Guile.
Exercises are written to work with Chez Scheme too where possible, but this is not guaranteed.

### Expressions

Scheme code is written as nested lists of expressions in parentheses.
To call a procedure (Scheme's word for a function), put the procedure first and its arguments after it:

```scheme
(+ 2 3)        ; => 5
(* 2 (+ 3 4))  ; => 14
```

Every pair of parentheses is a procedure call (or a special form, such as `define`), so you cannot add extra ones for grouping: `((+ 2 3))` is an error.

In this syllabus, `; =>` in a code example shows the value that the expression returns.

### Arithmetic

The arithmetic procedures use the same prefix notation.
`+` and `*` take any number of arguments.

```scheme
(+ 1 2 3 4)  ; => 10
(- 10 4)     ; => 6
(* 2 3 4)    ; => 24
(/ 8 2)      ; => 4
(/ 8 3)      ; => 8/3 (an exact fraction)
```

### Definitions

`define` gives a name to a value:

```scheme
(define answer 42)
```

Scheme has no separate keyword for constants.
A top-level `define` that your code never changes plays that role.

### Procedures

`define` also creates named procedures.
The name and parameters go in a list, and the body follows:

```scheme
(define (square x)
  (* x x))

(define (muladd x y z)
  (+ (* x y) z))

(square 3)        ; => 9
(muladd 10 5 1)   ; => 51
```

A procedure returns the value of the last expression in its body.
There is no `return` keyword.

By convention, names are lowercase words separated by hyphens, such as `total-working-time`.

### Libraries and comments

Exercism solutions usually start with `(import (rnrs))`, which loads the R6RS standard library.

A semicolon `;` starts a comment that runs to the end of the line.
