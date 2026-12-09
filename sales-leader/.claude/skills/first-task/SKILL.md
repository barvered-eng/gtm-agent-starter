---
name: first-task
description: Guide the owner through their first useful task after the starter interview. Use when they say "let's do my first task", "what should I try", "help me get started", or accept the post-interview task offer.
---

# First useful task

Start with a real piece of the owner's work and leave them with an output they can find and use.

1. Read the AGENT and OWNER sections of `CLAUDE.md`. If the interview is unfinished, continue `_interview.md` first. Do not replace it with this workflow.
2. Use their recorded **First thing they'd hand off**. Don't ask them to repeat it. If they chose another task, follow that choice. Ask only for the next missing input, one question at a time.
3. Read `knowledge_base/knowledge_map.md`, the files it points to, and anything in `examples/`. Blank template fields are unknown, not facts. Offer to record a confirmed project, recurring responsibility or useful link as it emerges; don't require another interview.
4. Agree on a small useful result: a draft from supplied notes, an explained spreadsheet, a brief, or another concrete deliverable. Say where you'll save it. Follow the existing multi-step plan rule in `CLAUDE.md`.
5. Prefer working with zero tools connected: pasted text, a file dropped in the folder, a CSV export, or the public web. If they have nothing handy, offer the sample in `examples/` so they see the skill work first. If a connected tool is truly needed, use `connect-tool`. If setup is blocked or the owner wants to skip it, offer to work from an approved local file or pasted notes. Never invent inaccessible source material.
6. Use the relevant bundled skill: a role skill from the table in `CLAUDE.md` first, then `distill` or `my-voice`. Keep external writes subject to explicit owner approval; creating a local draft does not authorize sending it.
7. Run the `verify` skill on the actual output. Save project work under `active_work/projects/<project-name>/`, or a one-off under `active_work/scratch/`. Provide the exact path and a way to open it. Never say a file was uploaded or sent unless that actually happened and was checked.
8. Ask what they'd change about the result. Apply their feedback. If this will recur, offer the existing `new-skill` workflow; don't create an unsolicited skill. If they taught you something about how they work, offer `learn`.

Done means a usable artifact exists and the owner knows where it is. If an input or connection is missing, identify it without describing the task as complete.
