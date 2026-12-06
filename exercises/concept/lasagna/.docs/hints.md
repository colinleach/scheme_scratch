# Hints

## General

- Values and procedures are both created with [`define`][ref-r6rs-define].
- Arithmetic uses prefix notation: the [procedure][ref-r6rs-arithmetic] comes first, as in `(+ 1 2)`.

## 1. Define the expected bake time

- Use `define` to give the name `expected-bake-time` to a number.

## 2. Calculate the preparation time in minutes

- Define a procedure with one parameter, `(define (preparation-time layers) ...)`.
- Multiply the number of layers by `2` with `*`.

## 3. Calculate the remaining oven time in minutes

- You can use `expected-bake-time` inside a procedure body.
- Subtract with `-`.

## 4. Calculate the total working time in minutes

- Call the `preparation-time` procedure you defined in task 2.
- Add with `+`.

[ref-r6rs-define]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.2
[ref-r6rs-arithmetic]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.7
