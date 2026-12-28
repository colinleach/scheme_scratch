# Review tracker

This file tracks the review of the concept syllabus.
`REVIEW_GUIDE.md` says how to review a concept or an exercise, and `DECISIONS.md` explains the choices behind them.

Update this file in the same commit as the fixes it records, so that its history shows who reviewed what, and when.

## Status marks

| Mark | Meaning                                              |
| ---- | ---------------------------------------------------- |
| ⬜   | not started                                          |
| 🔍   | in review                                            |
| ⚠️   | reviewed, with findings still open (see Findings)    |
| ✅   | reviewed, and every finding resolved                 |
| n/a  | doesn't apply: the concept is docs only              |

## Concepts and exercises

The columns:

- **Docs**: the concept's `introduction.md`, `about.md` and `links.json`.
- **Exercise**: the exercise's instructions, hints, stub, tests and exemplar, and its `.meta/design.md`.
- **Solved**: someone has solved the exercise from the stub, as a student would, using only the introduction, instructions and hints.
- **Beta**: ready to move from `wip` to `beta` in `config.json`: Docs, Exercise and Solved are all ✅, and every decision about the exercise under **Decisions to confirm** is confirmed.
- **Reviewers**: GitHub usernames, with the date of the last review.

| #  | Concept                  | Exercise                     | Docs | Exercise | Solved | Beta | Reviewers | Notes |
| -- | ------------------------ | ---------------------------- | ---- | -------- | ------ | ---- | --------- | ----- |
| 1  | `basics`                 | `lasagna`                    | ✅   | ✅       | ⬜     | ⬜   | AI review, 2026-12-07 | Findings 1–5 fixed; still needs a person to solve it |
| 2  | `booleans`               | `annalyns-infiltration`      | ✅   | ✅       | ⬜     | ⬜   | AI review, 2026-12-07 | Findings 10–11 fixed; exercise had no findings |
| 3  | `conditionals`           | `cars-assemble`              | ✅   | ✅       | ⬜     | ⬜   | AI review, 2026-12-07 | Findings 12–14 fixed; task 3 changed after the review, 2026-12-09 (S2) |
| 4  | `numbers`                | `currency-exchange`          | ✅   | ✅       | ⬜     | ⬜   | AI review, 2026-12-07 | Findings 6–9 fixed |
| 5  | `lists`                  | `tracks-on-tracks-on-tracks` | ✅   | ✅       | ⬜     | ⬜   | AI review, 2026-12-07 | Findings 15–16 and 69 fixed |
| 6  | `recursion`              | `bird-count`                 | ✅   | ✅       | ⬜     | ⬜   | AI review, 2026-12-07 | Findings 17–19 fixed; tests can't check that a solution recurses |
| 7  | `strings`                | `log-levels`                 | ✅   | ✅       | ⬜     | ⬜   | AI review, 2026-12-07 | Findings 20–22 fixed |
| 8  | `let`                    | `marios-marvellous-lasagna`  | ✅   | ✅       | ⬜     | ⬜   | AI review, 2026-12-08 | Findings 27–29 and 71 fixed; tests can't check which form is used |
| 9  | `lambda`                 | `coordinate-transformation`  | ✅   | ✅       | ⬜     | ⬜   | AI review, 2026-12-08 | Findings 30–33 and 70 fixed |
| 10 | `tail-recursion`         | `pipers-pie`                 | ✅   | ✅       | ⬜     | ⬜   | AI review, 2026-12-08 | Findings 40–42 fixed; tests can't check tail recursion |
| 11 | `higher-order-procedures` | `cheese-club`                | ✅   | ✅       | ⬜     | ⬜   | AI review, 2026-12-08 | Findings 34–39 fixed |
| 12 | `symbols`                | `port-palermo`               | ✅   | ✅       | ⬜     | ⬜   | AI review, 2026-12-07 | Findings 23–25 fixed; tests can't check that task 4 compares symbols |
| 13 | `chars`                  | `squeaky-clean`              | ✅   | ✅       | ⬜     | ⬜   | AI review, 2026-12-07 | Finding 26 fixed; exercise had no findings |
| 14 | `association-lists`      | `inventory-management`       | ✅   | ✅       | ⬜     | ⬜   | AI review, 2026-12-08 | Findings 43–46 fixed |
| 15 | `hash-tables`            | `high-score-board`           | ✅   | ✅       | ⬜     | ⬜   | AI review, 2026-12-08 | Findings 47–50 fixed |
| 16 | `vectors`                | `elyses-enchantments`        | ✅   | ✅       | ⬜     | ⬜   | AI review, 2026-12-08 | Findings 51–55 fixed |
| 17 | `sorting`                | `ordering-ordeal`            | ✅   | ✅       | ⬜     | ⬜   | AI review, 2026-12-08 | Findings 61–62 fixed |
| 18 | `equality`               | `key-comparison`             | ✅   | ✅       | ⬜     | ⬜   | AI review, 2026-12-08 | Findings 56–58 fixed |
| 19 | `records`                | `bandwagoner`                | ✅   | ✅       | ⬜     | ⬜   | AI review, 2026-12-08 | No findings |
| 20 | `errors`                 | `factory-sensors`            | ✅   | ✅       | ⬜     | ⬜   | AI review, 2026-12-08 | Finding 59 fixed |
| 21 | `rational-numbers`       | `problematic-probabilities`  | ✅   | ✅       | ⬜     | ⬜   | AI review, 2026-12-08 | Finding 60 fixed |
| 22 | `bitwise-operations`     | `secrets`                    | ✅   | ✅       | ⬜     | ⬜   | AI review, 2026-12-08 | Finding 63 fixed |
| 23 | `multiple-values`        | none                         | ✅   | n/a      | n/a    | n/a  | AI review, 2026-12-08 | Findings 67–68 fixed; docs only |
| 24 | `string-ports`           | `reporting-for-duty`         | ✅   | ✅       | ⬜     | ⬜   | AI review, 2026-12-08 | Finding 64 fixed |
| 25 | `quasiquote`             | none                         | ✅   | n/a      | n/a    | n/a  | AI review, 2026-12-08 | No findings; docs only |
| 26 | `macros`                 | `signal-stencils`            | ✅   | ✅       | ⬜     | ⬜   | AI review, 2026-12-08 | Findings 65–66 fixed |

## Track-wide items

| Item                                                               | Status | Reviewers | Notes |
| ------------------------------------------------------------------ | ------ | --------- | ----- |
| Syllabus order and prerequisites (`LEARNING_PATH_ROADMAP.md`, `flowchart.md`) | ⬜ | | Redrawn as a taller, narrower tree by the maintainer, 2026-12-12 (S6, upstream #461); every exercise keeps its earlier prerequisites up the new chain. The rows above follow the new order. The maintainer checked the tree on the website (maintainer login), 2026-12-12: it matches |
| Links between concepts (`concept-` labels, `DECISIONS.md` C3)      | ⬜     |           | Unchecked until the track is published |
| `test-util.ss`, identical in every exercise                        | ⬜     |           | Reports no per-task `task_id`; `process-condition` calls `condition-message` without checking `message-condition?`, so a Guile condition with no message (such as from the R6RS hashtable procedures) crashes the harness, and `--docker` writes nothing (finding 47) |
| `REVIEW_GUIDE.md` and `DECISIONS.md`                               | ⬜     |           |       |
| Skills in `.claude/skills/`                                        | ⬜     |           |       |

## Decisions to confirm

These decisions in `DECISIONS.md` are marked **Proposed**: they were accepted when committed, but never discussed on their own.
Tick each one once a reviewer agrees with it, or record a finding to change it.

### Syllabus

- [x] **S2**: the order `numbers` and `booleans`, then `conditionals` (marked Maintainer, but provisional). Confirmed by the maintainer, 2026-12-07, after the AI review of the first four exercises. Replaced by the maintainer, 2026-12-09: `conditionals` now comes before `numbers`, and both depend only on `booleans`.
- [x] **S6**: the taller, narrower concept tree. Decided by the maintainer, 2026-12-12.

### Tests and stubs

- [ ] **T1**: comment-only stubs for record types (`bandwagoner`, `factory-sensors`), and the `(_ . anything)` placeholder for macros (`signal-stencils`).
- [ ] **T3**: the test-writing rules.
- [ ] **T4**: `run-macro` in `signal-stencils/test.scm`.

### Tasks added (E1)

- [ ] `bird-count` task 6, `fix-counts`.
- [ ] `log-levels` tasks 4 and 5.
- [ ] `port-palermo` task 3, `ship-cargo`, and task 5, `valid-identifier?`.
- [ ] `marios-marvellous-lasagna` tasks 2 and 3.
- [ ] `cheese-club` task 5, `cheese-scores`.
- [ ] `high-score-board` tasks 6 and 7.
- [ ] `problematic-probabilities` task 5, `simplest-ratio`.
- [ ] `secrets` task 5, `bit-on?`.
- [ ] `reporting-for-duty` task 4, `read-two-quarters`.
- [ ] `signal-stencils` task 4, `signal-case`.

### Tasks replaced or dropped (E2)

- [ ] `coordinate-transformation`: `bounded-transform` replaces Clojure's `memoize-transform`.
- [ ] `signal-stencils`: `repeat-quot` dropped; `compose-many` becomes `chain`, and `each-literal` becomes `collect`.
- [ ] `tracks-on-tracks-on-tracks`: Elm's "exciting list" task left out.

### Data adapted (E3)

- [ ] `inventory-management`: items are symbols.
- [ ] `high-score-board`: names are strings, so the table needs `equal-hash` and `equal?`.
- [ ] `coordinate-transformation`: coordinates are lists.
- [ ] `factory-sensors`: `#f` for a broken sensor, an assertion violation and an error for Julia's two exceptions, and checks that return `#t`.
- [ ] `secrets`: only non-negative values, and `2150633639` for Julia's negative 32-bit value.
- [ ] `reporting-for-duty`: `display`, `write` and `newline` for Common Lisp's `format`; no symbols in the tests.

### Prerequisites (E4)

- [ ] `factory-sensors` needs `let`, now up the chain through `records` (S6).

### `bandwagoner` (E5)

- [ ] "The same team" means the same name and coach's name, ignoring stats.
- [ ] The two tests that mutators for the name and stats are unbound, which pass against the stub.

## Findings

Record one finding per row, numbered in order.
**Kind** is one of: *correction* (something is wrong), *gap* (something is missing, or not yet taught), or *taste* (a matter of style or preference).
**Status** is *open*, *fixed* (with the commit), or *won't fix* (with the reason in Notes).

| #  | File and line | Kind | Finding | Reported by | Status | Notes |
| -- | ------------- | ---- | ------- | ----------- | ------ | ----- |
| 1  | `concepts/basics/about.md:50` | correction | Said `div` and `mod` differ from `/` and `%` in "C-like languages", which isn't true of Python's `//` and `%`. | AI review | fixed | Now compares with Python, and with C, Java and JavaScript |
| 2  | `concepts/basics/introduction.md:22`, `about.md:20` | gap | "Special form" used without explanation. | AI review | fixed | Explained where first used |
| 3  | `concepts/basics/about.md:104` | taste | "`<=?` is an ordinary name" suggested that `<=?` exists. | AI review | fixed | Now "valid names" |
| 4  | `concepts/basics/introduction.md:70` | taste | "Calls your own `muladd`", though the example defined it. | AI review | fixed | Now "defined just above" |
| 5  | `exercises/concept/lasagna/.docs/hints.md:7` | correction | The error named "a later task", but names a procedure, in Guile's wording. | AI review | fixed | Quotes Guile's actual message |
| 6  | `concepts/numbers/introduction.md:20` | correction | Said multiplying by exact `0` is an exception to inexact contagion; in Guile, `(* 0 1.5)` is `0.0`. | AI review | fixed | Removed; `about.md` has the details |
| 7  | `concepts/numbers/introduction.md:70` | correction | Contrasted `mod` with `%` in "C-like languages", but Python's `-7 % 2` is `1` too. | AI review | fixed | Now "C, Java and JavaScript" |
| 8  | `concepts/numbers/introduction.md:58` | taste | Said `div` rounds down, which holds only for a positive divisor. | AI review | fixed | Qualified |
| 9  | `concepts/numbers/about.md:75` | taste | Called multiplying by exact `0` "the one common exception", then said Guile doesn't follow it. | AI review | fixed | Now says it happens in Chez Scheme only |
| 10 | `concepts/booleans/about.md:20` | gap | Mentioned the empty string and empty list without saying which concepts teach them. | AI review | fixed | Links to the Strings and Lists concepts |
| 11 | `concepts/booleans/about.md:100` | gap | "Procedures that return a useful value or `#f`" gave no example or pointer. | AI review | fixed | Names `assq`, with a link to the Association Lists concept |
| 12 | `concepts/conditionals/introduction.md:34`, `about.md:61` | gap | Used strings, which the learner hasn't met: `strings` comes after `conditionals`. | AI review | fixed | Introduction uses numbers; `about.md` says where strings are taught |
| 13 | `concepts/conditionals/about.md:46` | gap | "Other comparisons come later" didn't say where. | AI review | fixed | Links to the Strings, Chars and Equality concepts |
| 14 | `exercises/concept/cars-assemble/.docs/hints.md:21` | taste | Mentioned the Numbers concept without a link. | AI review | fixed | Linked |
| 15 | `concepts/lists/introduction.md:11` | gap | Used strings, which no introduction up the chain mentions, and the exercise is built on them. | AI review | fixed | One sentence says what a string is, and that strings come later |
| 16 | `concepts/lists/about.md:60` | taste | "The procedures that do, which come later" was hard to parse, and didn't say where. | AI review | fixed | Names `set-car!`, with a link to the Association Lists concept |
| 17 | `concepts/recursion/about.md:6` | gap | Said `do` "comes later in the syllabus" without saying where. | AI review | fixed | Links to the Tail Recursion concept |
| 18 | `exercises/concept/bird-count/.docs/hints.md:6` | taste | Mentioned the Lists concept without a link. | AI review | fixed | Linked |
| 19 | `exercises/concept/bird-count/test.scm:23` | taste | "The first day without birds" read the wrong way round, since the list starts with today. | AI review | fixed | Now "only the oldest day without birds" |
| 20 | `concepts/strings/introduction.md:66`, `about.md:157` | correction | Said every uppercase letter comes before every lowercase one; `(string<? "Ä" "a")` is `#f`. | AI review | fixed | Now `A` to `Z` before `a` to `z` |
| 21 | `concepts/strings/about.md:134` | correction | Said the procedures that change a string "come later", but no concept teaches `string-set!`. | AI review | fixed | Names `string-set!`, and says the syllabus doesn't cover it |
| 22 | `exercises/concept/log-levels/.meta/exemplar.scm:10` | taste | The offset 4 in `message` was unexplained. | AI review | fixed | Comment added |
| 23 | `concepts/symbols/about.md:104` | taste | Said `eq?` gives reliable answers only for symbols, booleans and the empty list, which suggests it is unreliable at testing identity. | AI review | fixed | Now says when "the same object" means "equal" |
| 24 | `exercises/concept/port-palermo/.docs/hints.md:6` | taste | Mentioned the Strings concept without a link. | AI review | fixed | Linked |
| 25 | `exercises/concept/port-palermo/.meta/design.md:33` | gap | Task 4 can be solved by comparing strings, and the tests can't tell. | AI review | fixed | Noted in `design.md` and `REVIEW_GUIDE.md`, for mentors |
| 26 | `concepts/chars/about.md:52` | correction | Said every uppercase letter comes before every lowercase one; `(char<? #\À #\a)` is `#f`. | AI review | fixed | Now `A` to `Z` before `a` to `z`, as in `strings` (finding 20) |
| 27 | `concepts/let/about.md:48` | gap | Mentioned printing, which no concept up the chain teaches, without saying where it is taught. | AI review | fixed | Now names `display` and links the String Ports concept |
| 28 | `concepts/let/about.md:185` | taste | Referred to the R6RS section on binding constructs without a link. | AI review | fixed | Linked |
| 29 | `exercises/concept/marios-marvellous-lasagna/.docs/hints.md:18` | taste | Mentioned the Numbers concept without a link. | AI review | fixed | Linked |
| 30 | `concepts/lambda/about.md:185` | correction | Said a procedure made by `lambda` must get exactly as many arguments as it has parameters, which the section on any number of arguments contradicts. | AI review | fixed | Now "a procedure with a fixed list of parameters" |
| 31 | `exercises/concept/coordinate-transformation/.docs/hints.md:7` | gap | Suggested `cadr`, which the Lists concept's `introduction.md` doesn't teach (only its `about.md`). | AI review | fixed | Now `car` of the `cdr`, with `cadr` as a shortcut from the linked Lists concept; `design.md:27` adjusted |
| 32 | `exercises/concept/coordinate-transformation/test.scm:56` | gap | No test of the lower edge, 0, so `(< 0 new-x)` passed. | AI review | fixed | Added a move to the left edge |
| 33 | `exercises/concept/coordinate-transformation/test.scm:62` | taste | Called y below 0 "the bottom" and y past the height "the top", the wrong way round for a web page. | AI review | fixed | Now "below 0 along y" and "past the height along y" |
| 34 | `concepts/higher-order-procedures/introduction.md:5` | gap | Referred to "the recursion you have written for lists", but `recursion` isn't up this concept's prerequisite chain. | AI review | fixed | Now "many jobs on a list become a single call" |
| 35 | `concepts/higher-order-procedures/introduction.md:13` | gap | Used symbols, `(a b c)`, which aren't up the prerequisite chain. | AI review | fixed | Now numbers, `(map car '((1 2) (3 4) (5 6)))`; same in `about.md:37` |
| 36 | `concepts/higher-order-procedures/about.md:7` | gap | Assumed recursion was learned in "earlier concepts", and didn't link the Recursion concept (also at `:249`). | AI review | fixed | Both now link the Recursion concept |
| 37 | `concepts/higher-order-procedures/about.md:114` | taste | Explained `let-values` without linking the Multiple Values concept. | AI review | fixed | Linked |
| 38 | `concepts/higher-order-procedures/about.md:201` | taste | "Many other tracks call these `reduce`, `foldl` and `foldr`" didn't name the languages. | AI review | fixed | Now names Python, JavaScript, Haskell and Elm |
| 39 | `exercises/concept/cheese-club/.meta/design.md:27` | taste | Said the Lists concept teaches `cadr`, which only its `about.md` does (as in finding 31). | AI review | fixed | Now "`car` and `cdr`, or `cadr` from its `about.md`" |
| 40 | `exercises/concept/pipers-pie/.docs/hints.md:27` | taste | Mentioned the Numbers concept without a link. | AI review | fixed | Linked |
| 41 | `exercises/concept/pipers-pie/.meta/design.md:38` | correction | Said `(double-factorial 30)` needs an integer larger than 64 bits; 42849873690624000 fits. | AI review | fixed | Now names only `(factorial 25)` |
| 42 | `exercises/concept/pipers-pie/.docs/hints.md:14` | gap | A `factorial` loop that stops at 1 never ends for 0, so the tests hang instead of failing; the hints warned only for task 2. | AI review | fixed | Task 1's hints now say to stop for 0 too |
| 43 | `concepts/association-lists/about.md:98` | correction | Said `assq` can't find a string key; in a file Guile has compiled, equal string constants are merged, so `(assq "b" '(("a" . 1) ("b" . 2)))` gives `("b" . 2)`. | AI review | fixed | Now "may or may not", with both results shown |
| 44 | `concepts/association-lists/about.md:180` | correction | Said Chez Scheme provides `set-car!` after `(import (rnrs))`; in an R6RS program it is unbound without `(rnrs mutable-pairs)`. | AI review | fixed | Now distinguishes the REPL and scripts from R6RS programs |
| 45 | `exercises/concept/inventory-management/.meta/exemplar.scm:27` | taste | `remove-item` used `remp`, which only the Higher-Order Procedures concept's `about.md` teaches, while the introduction and hints point to `filter`. | AI review | fixed | Now `filter` with `not` |
| 46 | `concepts/association-lists/introduction.md:38` | gap | Mentioned characters, which aren't up the prerequisite chain. | AI review | fixed | Now "compares numbers by value" |
| 47 | `exercises/concept/high-score-board/test.scm:26` | correction | Task 1's tests called `hashtable-size` and `hashtable-set!` on the stub's `'implement-me!`; Guile's message-less condition crashed `test-util.ss`, and `--docker` wrote no results. | AI review | fixed | New `if-table` helper passes a non-table through, so the stub fails cleanly; the harness issue is noted under Track-wide items |
| 48 | `concepts/hash-tables/introduction.md:22` | gap | Mentioned characters, which aren't up the prerequisite chain. | AI review | fixed | Now "for numbers" |
| 49 | `concepts/hash-tables/about.md:39` | correction | Said an `eq?` table can't find a string key; it may, for literals in a file Guile has compiled. | AI review | fixed | Now "may not find … and doesn't here" |
| 50 | `concepts/hash-tables/about.md:142` | taste | Used `list-sort` without linking the Sorting concept. | AI review | fixed | Linked |
| 51 | `concepts/vectors/about.md:88` | correction | Said neither Guile nor Chez Scheme reports an error for changing a quoted vector literal; in a file Guile has compiled, `vector-set!` fails with "expecting mutable vector". | AI review | fixed | Corrected; `introduction.md:54` now says Guile reports an error |
| 52 | `concepts/vectors/introduction.md:22` | gap | Used symbols (`'x`, `'#(red green blue)`), which aren't up the prerequisite chain. | AI review | fixed | Now numbers and strings |
| 53 | `exercises/concept/elyses-enchantments/.docs/hints.md:39` | taste | Mentioned the Higher-Order Procedures concept without a link. | AI review | fixed | Linked |
| 54 | `exercises/concept/elyses-enchantments/test.scm:36` | gap | "2. exchange a card for the same card" passed against the stub, and tested nothing new. | AI review | fixed | Now "2. exchange the only card"; the two unavoidable stub-passing tests are listed in `REVIEW_GUIDE.md` |
| 55 | `concepts/vectors/about.md:134` | taste | Introduced `vector-sort` without linking the Sorting concept. | AI review | fixed | Linked |
| 56 | `concepts/equality/about.md:37` | correction | Said `eq?` gives `#f` for large integers and inexact numbers, and `(eq? "" "")` is `#f` in Guile; in a file Guile has compiled, all three are `#t`, since Guile merges equal constants. | AI review | fixed | Now says the answer varies, even within Guile, and shows `#f or #t` |
| 57 | `concepts/equality/about.md:162` | correction | Said every type-specific predicate reports an error for the wrong type; in Guile, `symbol=?` and `boolean=?` return `#f`. | AI review | fixed | Now distinguishes `=`, `char=?` and `string=?` from `symbol=?` and `boolean=?` |
| 58 | `concepts/equality/about.md:179` | taste | Said `for-all` requires lists of the same length, without saying that Guile returns `#f` where Chez Scheme reports an error. | AI review | fixed | Now says both |
| 59 | `exercises/concept/factory-sensors/.docs/hints.md:20` | taste | Mentioned the Records concept without a link. | AI review | fixed | Linked |
| 60 | `concepts/rational-numbers/about.md:5` | correction | Said integer division "rounds down" in C and Java; they truncate toward zero, so `-7 / 2` is `-3`. | AI review | fixed | Now "drops the fractional part", as in finding 7 |
| 61 | `concepts/sorting/about.md:34` | correction | Said every uppercase letter comes before every lowercase one; `(string<? "Ärger" "apple")` is `#f`. | AI review | fixed | Now `A` to `Z` before `a` to `z`, as in findings 20 and 26 |
| 62 | `exercises/concept/ordering-ordeal/.meta/design.md:36` | gap | Said one task 2 test passes against the stub; `--docker` shows two, "already sorted" and "no quantities". | AI review | fixed | Both named in `design.md`, and the count corrected in `REVIEW_GUIDE.md` |
| 63 | `concepts/bitwise-operations/about.md:147` | taste | The comment "3, the lowest 1 bit" could be read as the bit's value; `bitwise-first-bit-set` returns its position. | AI review | fixed | Now "the position of the lowest 1 bit" |
| 64 | `concepts/string-ports/about.md:215` | correction | Called `open-output-string` and `get-output-string` Guile's; Chez has them too, and its `get-output-string` empties the port while Guile's doesn't. | AI review | fixed | Now names both, and the difference |
| 65 | `exercises/concept/signal-stencils/test.scm` | gap | A `signal-case` without `otherwise` as a literal passed every test, so the learning objective on literals went unpractised. | AI review | fixed | New test-error "the last clause must be otherwise", and a sentence in task 4 of the instructions |
| 66 | `concepts/macros/introduction.md:18` | gap | The introduction and task 4 use symbols, but `symbols` was up the chain only through docs-only `quasiquote`. | AI review | fixed | `symbols` added to the prerequisites in `config.json`, the roadmap and `design.md` |
| 67 | `concepts/multiple-values/about.md:109` | taste | Two blank lines before the table. | AI review | fixed | One |
| 68 | `concepts/multiple-values/about.md:150` | gap | The `apply values` example used symbols, which aren't up this concept's chain. | AI review | fixed | Now uses numbers |
| 69 | `exercises/concept/tracks-on-tracks-on-tracks/.docs/hints.md:44` | taste | Task 8's hint said exactly how to get `#t` or `#f` from `member`, with an `if`, so students could not work it out themselves; `cond` and `not` also work. | Student | fixed | The hint now points to what `member` returns and to truth values; the same giveaway is removed from `concepts/lists/introduction.md` |
| 70 | `concepts/lambda/introduction.md:58`, `about.md:139` | correction | Said a procedure keeps its bindings, then defined a closure as the procedure together with those bindings, so it was unclear whether the bindings are part of the procedure. | Student (upstream #445) | fixed | Now "a procedure that remembers names from the place where it was made" |
| 71 | `exercises/concept/marios-marvellous-lasagna/.docs/instructions.md:6` | gap | Every task can be solved with top-level definitions, and nothing said why to use the form asked for. | Student | fixed | Each task now gives its reason, and `concepts/let/introduction.md` says when to use each form. No task was added: the best candidate, a recursive maximum, would make `recursion` a prerequisite of `let` |

### Known before review

These were noticed while writing, and are not yet resolved:

| #  | File and line                    | Kind | Finding                                                                                         | Status |
| -- | -------------------------------- | ---- | ----------------------------------------------------------------------------------------------- | ------ |
| K1 | `concepts/strings/about.md`      | gap  | "A later concept shows how to process a string one character at a time" doesn't say which.     | fixed  |
| K2 | `concepts/let/about.md`          | gap  | Points to R6RS for `let-values`, which now has its own concept, `multiple-values`.             | fixed  |
| K3 | `concepts/hash-tables/about.md`  | gap  | Says `let-values` is described in the Higher-Order Procedures concept; `multiple-values` covers it fully. | fixed |
| K4 | `bin/verify-exercises-chez`      | gap  | A full run stops at the practice exercise `house`, whose example has an unquoted vector literal; this predates the fork. | won't fix: the track is Guile-first, and Chez Scheme is supported only where possible |
