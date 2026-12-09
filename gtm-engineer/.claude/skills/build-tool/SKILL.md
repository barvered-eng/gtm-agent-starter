---
name: build-tool
description: Scope, build and check a small internal tool for the revenue team, such as a script, a single HTML page or a CSV transformer. Use when the owner says "build me a tool", "can you make a script that", "I need a page that", "automate this spreadsheet step", or "turn this into a tool".
---

# Build a small tool

A working tool someone on the revenue team will actually use, built small, tested on real data, saved as a project.

## When to use

- Someone asked the owner for a tool, script, calculator, page or file transformer.
- The owner keeps doing the same spreadsheet step by hand.
- An entry in `knowledge_base/requests.md` is ready to build.

If the ask is a one-time CSV cleanup, use `data-cleanup`. If it's a whole process with triggers and several systems, use `automate-workflow` first.

## Inputs (ask one at a time, skip what you already know)

1. **The problem.** "What's broken or slow today?" Push past the solution they asked for to the pain behind it.
2. **Who has it.** "Who hits this, and how often?" One named role and a frequency. If nobody can be named, say so and suggest parking it in `knowledge_base/requests.md`.
3. **A real sample.** "Can you drop in a real example of the input?" A CSV, a pasted table, a screenshot description. Fictional is fine for a first pass, but say it's fictional.
4. **What done looks like.** "When this works, what does the person see or get?" One sentence.

Check `knowledge_base/stack.md` for the systems involved. Treat any `___` there as unknown.

## Steps

1. **Play it back.** One short paragraph: problem, who has it, input, output, what's out of scope. Get a yes before building.
2. **Create the project.** Run the core `new-project` skill with a short kebab-case name. It creates `active_work/projects/<name>/` with a `STATUS.md`. Don't make the folder by hand.
3. **Pick the smallest form.** In order of preference:
   - A Python script using only the standard library (`csv`, `json`, `re`, `datetime`, `pathlib`).
   - A single HTML file with plain JS that runs by double-clicking it. Good for anyone who won't open a terminal.
   - A written procedure, if code isn't needed at all.
   No installs, no packages, no accounts. If Python isn't available, go with HTML.
4. **Build version one.** One input, one output, end to end. No config, no options, no extra features. Read the input file, never edit it. Write output to a new file in the project folder.
5. **Test it on the sample.** Run it. Show the owner three to five rows of before and after. Try one ugly case on purpose: an empty field, a weird character, an empty file.
6. **Write the how-to.** Add a `README.md` in the project folder: what it does, how to run it (exact command or "double-click the file"), what input it expects, known limits.
7. **Verify.** Run the core `verify` skill on the actual output file, not on your description of it.
8. **Update `STATUS.md`** with what's built, what's tested, and what's next. If it came from `knowledge_base/requests.md`, update that row's status.

## Rules

- Problem and person first. No code until both are named.
- Never overwrite or edit the input file.
- Nothing sends, posts, emails or writes to a CRM or shared system. If the tool would need to, it writes a file the owner uploads by hand, and the README says so.
- No credentials in code or in chat. If an API key is ever needed, stop and use the core `connect-tool` skill.
- Don't add features nobody asked for. Write extra ideas in `STATUS.md` under "Later".
- Don't claim it works until you've run it and seen the output.

## Output

`active_work/projects/<name>/` containing the tool, `README.md`, a sample output file, and `STATUS.md`. Give the owner the exact path and the one command (or file) to open.

## Self-check

- [ ] Problem and the person who has it are written in `STATUS.md`.
- [ ] The tool ran on a real or labelled sample and the output file exists.
- [ ] The input file is unchanged.
- [ ] No installs needed. Standard library Python or plain HTML/JS only.
- [ ] Nothing gets sent or written to an outside system.
- [ ] `verify` was run on the output.
