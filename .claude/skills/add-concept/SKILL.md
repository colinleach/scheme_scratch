---
name: add-concept
description: Write the files for a new concept in the Exercism Scheme track (about.md, introduction.md, links.json, .meta/config.json) and add it to the concepts list in config.json. Use when asked to add, draft or write up a concept, or to port a concept from another track.
---

# Add Concept

Full documentation is at <https://exercism.org/docs/building/tracks/concepts>.
Follow the Markdown and link style in `CLAUDE.md`.

A concept has no executable code, only snippets for illustration, so its files have the same layout in every track.

## Scope

Read the concept's entry in the roadmap, `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`.
Its **Teaches** list sets the scope of `about.md`, and its **Prerequisites** say what the reader already knows.
If the concept has no entry, propose one (see `syllabus-design`) and confirm it with the user before writing any files.

## Files to create

Under `concepts/<slug>/`:

- `about.md`: the full documentation of the concept, with plenty of links to further reading.
  This is the most important file.
- `introduction.md`: can start as a stub with only a `# Introduction` heading.
  Fill it in when the concept exercise is written, since the exercise's `.docs/introduction.md` is generated from it.
- `links.json`: an array of `{"url": ..., "description": ...}` objects.
- `.meta/config.json`: `blurb` (at most 350 characters), `authors` (GitHub usernames) and `contributors` (may be empty).

Then add an entry to `concepts[]` in the top-level `config.json`:

```json
{
  "uuid": "<from bin/configlet uuid>",
  "slug": "<slug>",
  "name": "<Title Case Name>"
}
```

The track has no concepts yet, so the `concepts` key may need to be created.

Finish with `bin/configlet lint`.

## Next step

Each concept is taught by exactly one concept exercise.
Once the concept is drafted, offer to write its exercise with the `add-concept-exercise` skill.

## Sources

Never start from a blank sheet.
Find the same concept on other tracks with the `find-concept-exercises` skill, or with `grep -i '^<slug>' ../../exclones/concept_exercises.md`.
The source files are at `../../exclones/<track>/concepts/<slug>/`.

Look at Julia and R first: the user wrote most of those, so they show the house style.
For other Lisps, see Clojure and Common Lisp.

## Translating from another language

Adapted text will contain claims that are not true of Scheme.

- Rewrite every snippet in Scheme, and run each one under `guile`, which the test runner uses, and under `scheme` (Chez).
- Keep to R6RS where possible.
  Where Chez and Guile differ, say so explicitly rather than describing one of them as "Scheme".
  Guile is the one the track guarantees; Chez is supported only where possible.
- Drop sections about features Scheme does not have, rather than forcing an analogy.
