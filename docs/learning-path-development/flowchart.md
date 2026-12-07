# Concept tree for the Scheme syllabus

Each box is a concept exercise, and each arrow is labelled with the concept that exercise teaches.
An arrow comes from each prerequisite concept's exercise.

Green boxes have the concept and its exercise written and committed; white boxes are still planned.

The diagram is generated from `LEARNING_PATH_ROADMAP.md`, which is the source of truth.

Docs-only concepts have no exercise, so they don't appear: `multiple-values`, `quasiquote`.

```mermaid
graph TD

start(("Start")) --basics--> basics["lasagna"]
style basics fill:#0f0

basics --numbers--> numbers["currency-exchange"]
style numbers fill:#0f0

basics --booleans--> booleans["annalyns-infiltration"]
style booleans fill:#0f0

numbers --conditionals--> conditionals["cars-assemble"]
booleans --conditionals--> conditionals["cars-assemble"]
style conditionals fill:#0f0

conditionals --lists--> lists["tracks-on-tracks-on-tracks"]
style lists fill:#0f0

lists --recursion--> recursion["bird-count"]
style recursion fill:#0f0

conditionals --strings--> strings["log-levels"]
style strings fill:#0f0

lists --symbols--> symbols["port-palermo"]
strings --symbols--> symbols["port-palermo"]
style symbols fill:#0f0

strings --chars--> chars["squeaky-clean"]
recursion --chars--> chars["squeaky-clean"]
style chars fill:#0f0

numbers --let--> let["marios-marvellous-lasagna"]
style let fill:#0f0

let --lambda--> lambda["coordinate-transformation"]
lists --lambda--> lambda["coordinate-transformation"]
style lambda fill:#0f0

lambda --higher-order-functions--> higher-order-functions["cheese-club"]
style higher-order-functions fill:#0f0

recursion --tail-recursion--> tail-recursion["pipers-pie"]
let --tail-recursion--> tail-recursion["pipers-pie"]
style tail-recursion fill:#0f0

symbols --association-lists--> association-lists["inventory-management"]
higher-order-functions --association-lists--> association-lists["inventory-management"]
style association-lists fill:#0f0

association-lists --hash-tables--> hash-tables["high-scores"]
style hash-tables fill:#0f0

lists --vectors--> vectors["elyses-enchantments"]
tail-recursion --vectors--> vectors["elyses-enchantments"]
higher-order-functions --vectors--> vectors["elyses-enchantments"]
style vectors fill:#0f0

chars --equality--> equality["key-comparison"]
symbols --equality--> equality["key-comparison"]
vectors --equality--> equality["key-comparison"]
style equality fill:#0f0

symbols --records--> records["bandwagoner"]
conditionals --records--> records["bandwagoner"]
style records fill:#0f0

records --errors--> errors["factory-sensors"]
let --errors--> errors["factory-sensors"]
style errors fill:#0f0

numbers --rational-numbers--> rational-numbers["problematic-probabilities"]
higher-order-functions --rational-numbers--> rational-numbers["problematic-probabilities"]
style rational-numbers fill:#0f0

higher-order-functions --sorting--> sorting["ordering-ordeal"]
vectors --sorting--> sorting["ordering-ordeal"]
association-lists --sorting--> sorting["ordering-ordeal"]
style sorting fill:#0f0

numbers --bitwise-operations--> bitwise-operations["secrets"]
conditionals --bitwise-operations--> bitwise-operations["secrets"]
style bitwise-operations fill:#0f0

strings --string-ports--> string-ports["reporting-for-duty"]
higher-order-functions --string-ports--> string-ports["reporting-for-duty"]
style string-ports fill:#0f0

lambda --macros--> macros["signal-stencils"]
style macros fill:#0f0
```
