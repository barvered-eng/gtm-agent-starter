---
name: new-project
description: Start a new piece of ongoing work in its own folder with a status file. Use when the owner says "new project", "start a project for X", "let's set up X", or a task will clearly take more than one session.
---

# New project

## Steps

1. Ask for the name if it isn't obvious. Make a short kebab-case slug (`q1-pipeline-cleanup`).
2. Check `active_work/projects/` and `_archive/` for an existing project on the same thing. If one exists, offer to continue it instead.
3. Create `active_work/projects/<slug>/` with a `STATUS.md`:

```markdown
# <Project name>

**What:** one line, in the owner's words.
**For whom:** who has the problem.
**Done when:** what a person will be able to see when it's done.
**Started:** YYYY-MM-DD

## Status
- YYYY-MM-DD: started.

## Next step
- ___

## Files
- (list as they're created)
```

4. Ask one question if "Done when" is unclear: "When this is done, what will you be able to see or do that you can't now?"
5. Confirm with the path. Then get to work.

## Rules

- Every file for the project lives in its folder.
- Update `STATUS.md` whenever the state changes, not just at the end.
- When the owner says it's done, move the folder to `_archive/` (never delete).
