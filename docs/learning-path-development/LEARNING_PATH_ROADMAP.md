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
- **Docs-only concepts**: a concept with no suitable exercise in any track can be written without one, as reference docs to link to.
  Its **Concept Exercise** line says "None: docs only".
  No exercise can list it as a prerequisite, since no exercise teaches it, so its **Prerequisites** only suggest a reading order.

## Open questions

- **`conditionals` versus `numbers` (decided, 2026-12-09)**: `conditionals` comes before `numbers`, and both depend only on `booleans`.
  So neither exercise can rely on the other's concept.
- **Strings without search (decided, 2026-12-06)**: R6RS has no procedure to search inside a string (`string-contains` and `string-index` are Guile-only, and unbound in Chez).
  The `strings` exercise is adapted so that text is found by comparing the start of a line with `string=?`, and at positions worked out from `string-length`, rather than by searching.
- **A taller, narrower tree (decided, 2026-12-12)**: the user redrew the tree so that the core concepts come one after another, and the arrows do not cross.
  `strings`, `let` and `symbols` now come later (`symbols` after `lambda`), and `chars` needs `symbols`, `higher-order-procedures` and `tail-recursion`; most later concepts hang from `chars`.
  Each exercise kept every concept it relied on up its prerequisite chain; the **Prerequisites** lines list only the direct ones.

## Concepts

A ✅ marks a concept whose docs and exercise both exist, or whose docs exist for a docs-only concept.

### `basics` ✅

- **Prerequisites**: None
- **Teaches**: Prefix-notation expressions, `+`, `-`, `*` and `/` on integers, `define` for top-level values and for procedures, implicit return of the last expression, naming conventions, `(import (rnrs))`, and `;` comments.
- **Concept Exercise**: *Lasagna* (`lasagna`, existing story, forked from `julia/lasagna`): compute preparation, remaining and total cooking times with simple procedures.
- **Note**: The stub has only comments, because this concept teaches how to define a procedure; later exercises define every name with an `'implement-me!` placeholder.

### `booleans` ✅

- **Prerequisites**: `basics`
- **Teaches**: `#t` and `#f`, `and`, `or` and `not`, and the rule that only `#f` counts as false.
- **Concept Exercise**: *Annalyn's Infiltration* (`annalyns-infiltration`, existing story, from `julia/annalyns-infiltration`): decide which rescue actions are possible from boolean flags.

### `conditionals` ✅

- **Prerequisites**: `booleans`
- **Teaches**: Numeric comparisons (`=`, `<`, `>`, `<=`, `>=`), `if`, `cond` with `else`, and `when` and `unless`.
- **Concept Exercise**: *Cars, Assemble!* (`cars-assemble`, existing story, from `julia/cars-assemble`): compute success rates and production by speed band.
- **Note**: The exercise must not need `exact` or rounding, since `numbers` is not one of its prerequisites.

### `numbers` ✅

- **Prerequisites**: `booleans`
- **Teaches**: Exact integers and fractions versus inexact decimals, `exact` and `inexact`, `floor`, `ceiling`, `round` and `truncate`, `div` and `mod` (and how they differ from C-like `/` and `%` on negative numbers), `abs`, `min`, `max`, `expt` and `sqrt`.
- **Concept Exercise**: *Currency Exchange* (`currency-exchange`, existing story, from `julia/currency-exchange`): work out exchanged values, numbers of bills and leftovers.
- **Note**: The exercise must not need `if` or `cond`, since `conditionals` is not one of its prerequisites.

### `lists` ✅

- **Prerequisites**: `conditionals`, `numbers`
- **Teaches**: Pairs and proper lists, `cons`, `car` and `cdr` (and `cadr`), `list`, quoted list literals such as `'(1 2 3)`, the empty list `'()`, `null?` and `pair?`, `length`, `append`, `reverse`, `list-ref` and `member`.
- **Concept Exercise**: *Tracks on Tracks on Tracks* (`tracks-on-tracks-on-tracks`, existing story, from `elm` and `clojure`): build and query a list of programming languages.
- **Note**: Quoting is introduced here only for list literals; `symbols` covers it properly.

### `recursion` ✅

- **Prerequisites**: `lists`
- **Teaches**: Recursive procedures over lists, base cases, and building a result with `cons` on the way back.
- **Concept Exercise**: *Bird Count* (`bird-count`, existing story, from `elixir/bird-count`, plus a new task that builds a list): total and query daily bird counts held in a list.

### `strings` ✅

- **Prerequisites**: `lists`
- **Teaches**: String literals and escapes, `string-length`, `string-ref`, `substring`, `string-append`, `string=?` and `string<?`, `string-upcase` and `string-downcase`, and `number->string` and `string->number`.
- **Concept Exercise**: *Log Levels* (`log-levels`, existing story, from `julia/log-levels`, adapted): extract the level and message from log lines, and convert them to and from a short format with numeric levels.
- **Note**: R6RS has no string search, so the level is found by comparing the start of the line with each level, and the message by its position, worked out from `string-length`. `string-ref`, `string<?` and escapes are in `about.md` only.

### `let` ✅

- **Prerequisites**: `lists`
- **Teaches**: Local bindings with `let` and `let*`, internal `define`, and scope.
- **Concept Exercise**: *Mario's Marvellous Lasagna* (`marios-marvellous-lasagna`, existing story, from `elm/marios-marvellous-lasagna`): the remaining cooking time with `let`, the sauce left over with `let*`, and the cost of the shopping with an internal helper.
- **Note**: The Elm exercise has only one task, so tasks 2 and 3 are new, one for `let*` and one for internal `define`.

### `lambda` ✅

- **Prerequisites**: `let`, `recursion`, `strings`
- **Teaches**: Anonymous procedures with `lambda`, procedures as values, procedures that return procedures, and closures.
- **Concept Exercise**: *Coordinate Transformation* (`coordinate-transformation`, existing story, from `clojure/coordinate-transformation`): build, compose and bound transformation procedures.
- **Note**: Clojure's task 4 memoizes a transformation, which needs mutation, so it is replaced by `bounded-transform`, which keeps points on a canvas.

### `tail-recursion` ✅

- **Prerequisites**: `lambda`
- **Teaches**: Tail calls, accumulator arguments, named `let`, and `do`.
- **Concept Exercise**: *Piper's Pie* (`pipers-pie`, existing story, from `elm/pipers-pie`): factorials and series computed with tail-recursive loops.
- **Note**: The exercise practises accumulators and named `let`; `do` is in `about.md` only. The tests can't tell a tail-recursive solution from a plain recursive one.

### `higher-order-procedures` ✅

- **Prerequisites**: `lambda`
- **Teaches**: `map`, `for-each`, `filter`, `partition`, `find`, `for-all` and `exists`, `fold-left` and `fold-right`, and `apply`.
- **Concept Exercise**: *Cheese Club* (`cheese-club`, existing story, from `julia/cheese-club`, chosen by the user on 2026-12-07 over `common-lisp/lucys-magnificent-mapper`): wrangle the ratings of a cheese club's most emphatic customers.
- **Note**: Julia's tasks use dictionaries and a matrix, but `association-lists` and `vectors` come later, so the Scheme exercise holds customers and ratings in plain lists.
  A fifth task, `cheese-scores` (column sums with `apply` or `fold-left`), is added, since Julia's four tasks don't use a fold.

### `symbols` ✅

- **Prerequisites**: `lambda`
- **Teaches**: Symbols, `quote` and `'`, `symbol?`, `symbol->string` and `string->symbol`, and comparing symbols with `eq?`.
- **Concept Exercise**: *Port of Palermo* (`port-palermo`, existing story, from `ruby/port-palermo`, plus two new tasks): turn port names into symbol identifiers, find each ship's cargo and terminal, and check identifiers with `symbol?`.

### `chars` ✅

- **Prerequisites**: `symbols`, `higher-order-procedures`, `tail-recursion`
- **Teaches**: Character literals such as `#\a` and `#\space`, `char=?` and `char<?`, `char-alphabetic?`, `char-numeric?` and `char-whitespace?`, `char-upcase` and `char-downcase`, `char->integer` and `integer->char`, and `string->list` and `list->string`.
- **Concept Exercise**: *Squeaky Clean* (`squeaky-clean`, existing story, from `julia/squeaky-clean`): clean up identifiers character by character.
- **Note**: Code points (`char->integer` and `integer->char`) are in `about.md` only, since the exercise doesn't need them.

### `association-lists` ✅

- **Prerequisites**: `chars`
- **Teaches**: Dotted pairs, association lists, `assq`, `assv` and `assoc`, and updating by building a new list.
- **Concept Exercise**: *Inventory Management* (`inventory-management`, existing story, from `julia/inventory-management`): count, update and remove items in an inventory held as an alist.
- **Note**: Items are symbols, so `assq` is the natural lookup. Julia's task 5 sorts the items, but sorting isn't taught yet, so the tests accept entries in any order.

### `hash-tables` ✅

- **Prerequisites**: `association-lists`
- **Teaches**: R6RS hash tables: `make-eqv-hashtable`, `make-hashtable` with `equal-hash` and `equal?`, `hashtable-set!`, `hashtable-ref`, `hashtable-update!`, `hashtable-delete!`, `hashtable-contains?` and `hashtable-keys`.
- **Concept Exercise**: *High Score Board* (`high-score-board`, existing story, from `common-lisp/high-scores`): a table of players' scores, keyed by name.
- **Exercise note**: Names are strings, so the table needs `equal-hash`. Two tasks are added to Common Lisp's five: `add-points` (`hashtable-update!`) and `players` (`hashtable-keys` with `vector->list`). `hashtable-contains?` is in the docs only.
- **Note**: R6RS has no `make-equal-hashtable` (it is a Chez extension, unbound in Guile); use `(make-hashtable equal-hash equal?)`.

### `vectors` ✅

- **Prerequisites**: `chars`
- **Teaches**: Vector literals, `make-vector`, `vector-ref`, `vector-set!`, `vector-length`, `vector->list` and `list->vector`, `vector-map` and `vector-for-each`.
- **Concept Exercise**: *Elyse's Enchantments* (`elyses-enchantments`, existing story, from `julia/elyses-enchantments`; the R version has the same tasks): manage a stack of cards, with seven tasks: `get-card`, `set-card!`, `make-stack`, `enchant`, `swap-top-and-bottom!`, `find-card` and `stack-total`.
- **Note**: Julia's tasks mostly insert and remove cards, but R6RS vectors have a fixed length, so the user chose on 2026-12-07 to keep the story and tasks 1 and 2, and replace the rest with tasks that suit vectors (`vector-length`, `make-vector`, `vector-map`, swapping with `vector-set!`, converting to a list). `higher-order-procedures` must be up the prerequisite chain (it is, through `chars`), because `vector-map` and `vector-for-each` take procedures.

### `sorting` ✅

- **Prerequisites**: `vectors`, `association-lists`
- **Teaches**: `list-sort` and `vector-sort` from R6RS, with custom comparison procedures.
- **Concept Exercise**: *Ordering Ordeal* (`ordering-ordeal`, existing story, from `julia/ordering-ordeal`).
- **Decision**: the user chose to adapt the story to Scheme rather than follow Julia's sort permutations (`sortperm`), which R6RS lacks: the tasks sort quantities with `list-sort`, a vector in place with `vector-sort!`, and `(customer . quantity)` orders with a custom comparison. `vectors` and `association-lists` (for pairs) were added as prerequisites.

### `equality` ✅

- **Prerequisites**: `vectors`
- **Teaches**: `eq?`, `eqv?` and `equal?`, and the type-specific `=`, `char=?` and `string=?`.
- **Concept Exercise**: *Key Comparison* (`key-comparison`, existing story, from `common-lisp/key-comparison`): a key (predicate) for each room of a maze.
- **Note**: Scheme has no `equalp`, so the keys that ignore case or exactness inside pairs and vectors combine `char-ci=?`, `=` and `for-all`. Pairs are explained in the introduction, since `association-lists` is not a prerequisite.

### `records` ✅

- **Prerequisites**: `chars`
- **Teaches**: R6RS `define-record-type` with `fields`, `mutable` fields, constructors, predicates, accessors and mutators.
- **Concept Exercise**: *Bandwagoner* (`bandwagoner`, existing story, from `fsharp/bandwagoner`): model sports teams and their coaches.
- **Decision**: the user chose the F# version over Elm's, and a team's coach is replaced in place with a mutator (`replace-coach!`), so that mutable fields are practised.
- **Note**: Guile also has SRFI-9 `define-record-type` (with `(use-modules (srfi srfi-9))`), with a different syntax; the R6RS form works because solutions start with `(import (rnrs))`. Guile's `equal?` compares record fields, but Chez Scheme's (following R6RS) doesn't.

### `errors` ✅

- **Prerequisites**: `records`
- **Teaches**: `error`, `assertion-violation`, `raise`, `assert`, `guard`, and conditions with `error?`, `assertion-violation?`, `condition-message`, `condition-who` and `condition-irritants`.
- **Concept Exercise**: *Factory Sensors* (`factory-sensors`, existing story, from `julia/factory-sensors`).
- **Note**: Julia's log messages are dropped: checks return `#t`, and the `machine-error` record carries the problems as symbols. `machine-monitor` names both problems with `let` before deciding whether to raise; `let` is up the prerequisite chain through `records`.

### `rational-numbers` ✅

- **Prerequisites**: `higher-order-procedures`
- **Teaches**: Exact fractions as Scheme's default, `numerator` and `denominator`, `exact` and `inexact` on fractions, and `rationalize`.
- **Concept Exercise**: *Problematic Probabilities* (`problematic-probabilities`, existing story, from `julia/problematic-probabilities`).
- **Note**: Julia's `rationalize` task is renamed `success-ratios`, since `rationalize` is an R6RS procedure; a new task 5, `simplest-ratio`, practises `rationalize`.

### `bitwise-operations` ✅

- **Prerequisites**: `higher-order-procedures`
- **Teaches**: `bitwise-and`, `bitwise-ior`, `bitwise-xor`, `bitwise-not`, `bitwise-arithmetic-shift-left` and `-right`, and `bitwise-bit-set?`.
- **Concept Exercise**: *Secrets* (`secrets`, existing story, from `julia/secrets`).
- **Note**: every value is non-negative, since R6RS integers have no fixed size and no logical shift; a new task 5, `bit-on?`, practises `bitwise-bit-set?`.

### `multiple-values` ✅

- **Prerequisites**: `let`, `lambda`
- **Teaches**: `values`, `call-with-values`, `let-values` and `let*-values`, with procedures that return several values, such as `div-and-mod` and `exact-integer-sqrt`.
- **Concept Exercise**: None: docs only.
- **Note**: No track has a suitable exercise: Common Lisp's `gigasecond-anniversary` needs date functions that R6RS lacks, and Swift's and Ruby's exercises are about tuples and variadic arguments. `define-values` works in Guile and Chez but is not R6RS.

### `string-ports` ✅

- **Prerequisites**: `chars`
- **Teaches**: output to a port with `display`, `write` and `newline`; string output ports with `call-with-string-output-port` and `open-string-output-port`; string input ports with `open-string-input-port` and `read`; and the difference between `display` and `write`.
- **Concept Exercise**: *Reporting for Duty* (`reporting-for-duty`, existing story, from `common-lisp/reporting-for-duty`): build report lines as strings, write them to a port passed as an argument, and write them in a form that `read` can read back; a new task 4 reads such a report back with `read`.
- **Note**: `format` works in both Guile and Chez but is not R6RS, so it stays in `about.md`. R6RS leaves the order in which arguments are evaluated unspecified, and Chez evaluates `(list (read port) (read port) (read port))` out of order, giving `(2 3 1)`, so reads from a port must be sequenced with `let*`. `open-string-output-port` returns two values, but `multiple-values` is docs only and can't be a prerequisite, so the exercise uses `call-with-string-output-port`.

### `quasiquote` ✅

- **Prerequisites**: `symbols`, `lists`
- **Teaches**: `quasiquote`, `unquote` and `unquote-splicing`, in their long forms and as `` ` ``, `,` and `,@`; building lists and nested data from a template; and quasiquoted vectors.
- **Concept Exercise**: None: docs only.
- **Note**: No track has an exercise on quasiquotation.

### `macros` ✅

- **Prerequisites**: `equality`, `quasiquote`
- **Teaches**: `define-syntax` with `syntax-rules`: patterns, templates, ellipses (`...`), literals, recursive macros, and hygiene; when to write a macro rather than a procedure.
- **Concept Exercise**: *Signal Stencils* (`signal-stencils`, existing story, from `factor/signal-stencils`): `twice` evaluates an expression twice, `collect` evaluates a body for each of several values, `chain` threads a value through steps (recursive), and `signal-case` chooses a result by a numeric code (literals and hygiene).
- **Note**: `quasiquote` is docs only, so the exercise lists only `equality` as a prerequisite, and doesn't need quasiquote; `lambda` and `symbols`, which the introduction and task 4 use, are up the chain through `equality`. Factor's `repeat-quot` needs a literal count, which `syntax-rules` can't count with, so it is dropped; `signal-case` is new. `syntax-case` (hygienic, but able to break hygiene on purpose) and Guile's non-hygienic `define-macro` belong in `about.md` only.

## Later ideas

Not planned, because R6RS does not cover them: dates and times, regular expressions, and random numbers.
Continuations (`call/cc`) are left out for now as too advanced.
