---
name: learn
description: Save something the owner taught you so you never need telling twice. Use when the owner says "remember that", "remember [X]", "save that as a rule", "note that", "don't forget", or corrects you in a way that will matter again.
---

# Learn

Write it down now, not at the end of the session.

## Decide where it goes

| The owner said | Kind | Goes to |
|---|---|---|
| "Save that as a rule" / "always" / "never" | rule | append one line to `.claude/rules/my_rules.md` |
| "Remember that [person] ..." | person | `memories/people/<first-last>.md` (create or update) |
| "Remember ..." / a correction / a preference | learning | `memories/learnings/<short-name>.md` + one line in `memories/MEMORY.md` |
| A repeatable procedure | skill | hand over to `new-skill` |

If it's unclear, ask once: "Rule, memory, or skill?"

## Steps

1. Check whether a file already covers it (`grep` the folder or read `memories/MEMORY.md`). Update that file instead of making a duplicate.
2. Write it in plain words, in the format from `memories/learnings/README.md`: the lesson, **Why**, **How to apply**. Dates as real dates (2026-12-13), never "yesterday".
3. For a learning, add one line to `memories/MEMORY.md`: `- [Title](learnings/file.md): hook`. Keep it under ~150 characters.
4. Confirm in one line: "Saved." plus where, if they'd want to know.

## Never

- Save passwords, tokens or anything secret.
- Save a guess about a person as a fact.
- Turn one remark into a rule the owner didn't ask for. A preference stated once is a learning; it becomes a rule when they say so.
