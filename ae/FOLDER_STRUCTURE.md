# Folder structure

This is the file system your agent works in. It's the same layout the GTM Engineering team at Sett uses for its own agent, stripped down. Every folder is plain files you can open, edit, move or back up.

```
./
├── CLAUDE.md               who your agent is, who you are, how it works. Loaded every session.
├── _interview.md           the first-run interview. Leave it; it only fires when CLAUDE.md has blanks.
├── START_HERE.md           what to do after the interview
├── TROUBLESHOOTING.md      when something breaks
├── FOLDER_STRUCTURE.md     this file
│
├── knowledge_base/         WHAT THE AGENT KNOWS: you, your company, your market
│   ├── knowledge_map.md    the index. The agent starts here.
│   └── *.md                fill-in templates. A `___` blank is unknown, never a fact.
│
├── memories/               WHAT THE AGENT HAS LEARNED working with you
│   ├── MEMORY.md           the index, one line per memory. Loaded every session.
│   ├── last_session.md     where you left off (written by `wrap-up`)
│   ├── learnings/          one file per lesson: a correction, a preference, a pattern
│   ├── people/             one file per person you work with (colleagues, customers, prospects)
│   └── sessions/           a short record of each working session
│
├── active_work/            WORK IN FLIGHT
│   ├── projects/<name>/    ongoing work, each with a STATUS.md (made by `new-project`)
│   ├── research/           research briefs and sources
│   └── scratch/            one-off outputs and drafts
│
├── _archive/               finished work. Moved here only when you say it's done. Nothing is deleted.
├── examples/               FICTIONAL sample inputs to try the skills on
│
└── .claude/
    ├── settings.json       default permissions: what runs without asking, what is blocked
    ├── rules/              standing rules, loaded every session
    │   ├── validation.md   no fabrication, cite sources, show the math
    │   └── my_rules.md     YOUR rules ("save that as a rule" lands here)
    └── skills/             one folder per skill, each a SKILL.md you can read and edit
```

## The three ways it gets smarter

| You say | Where it goes | Loaded |
|---|---|---|
| "Remember that ..." | `memories/learnings/<name>.md` + one line in `memories/MEMORY.md` | index every session, file when relevant |
| "Save that as a rule" | `.claude/rules/my_rules.md` | every session |
| "Create a skill for this" | `.claude/skills/<name>/SKILL.md` | when the task comes up |

## House rules for files

- Projects go in `active_work/projects/<name>/`. One-offs in `active_work/scratch/`.
- Never overwrite an original. Cleaned or edited versions get a new name.
- Nothing is deleted. Finished work moves to `_archive/`.
- No passwords, tokens or API keys in any file here.
