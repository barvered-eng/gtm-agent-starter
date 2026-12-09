---
name: new-skill
description: Scaffold a new skill in .agents/skills/ from a workflow the owner just walked through or described. Use when the owner says "create a skill for this", "make this a skill", "save this workflow", "I want to do this the same way every time", or "/new-skill".
---

# New Skill

Turn something the owner does repeatedly into a skill: a markdown file your agent reads whenever the task comes up. No code. Just a written-down procedure.

## When to use

- "Create a skill for this" after a task you just did together
- "Make this a skill" / "save this workflow" / "I want this the same way every time"
- `/new-skill <name>`

## What a skill is

A folder in `.agents/skills/` with one file, `SKILL.md`. Two parts:

1. **Frontmatter** (the bit between `---` lines): `name` and `description`. The description is what makes the agent pick this skill at the right moment, so it lists the exact phrases the owner will say.
2. **The body**: the procedure. Steps, rules, what good looks like, what to never do.

That's it. Optional `references/` folder for long material and `assets/` for templates.

## The three questions

If you just did the task together, you already know most of this. Ask only what's missing. One at a time.

1. **Trigger.** "What will you say when you want this? Give me two or three phrasings." These go in the description verbatim.
2. **The steps.** "Walk me through it once more, in order. What comes first, what do you check, what does done look like?" If you just did it, play back your version of the steps and let them correct it.
3. **The never list.** "What should I never do here? What went wrong last time someone did this?"

## Write it

Path: `.agents/skills/<kebab-case-name>/SKILL.md`. Then copy the same folder into `.claude/skills/` and `.gemini/skills/`, so the skill works whichever AI tool the owner opens this folder with. The folder name and the `name` field must match exactly, lowercase, hyphens only.

```markdown
---
name: <kebab-case-name>
description: <One sentence on what it does. Use when the owner says "<phrase 1>", "<phrase 2>", or "<phrase 3>".>
---

# <Title>

<One line: what this produces and for whom.>

## Steps

1. <First thing. Concrete. Names the file or the input.>
2. <...>
3. <What done looks like. The check that proves it worked.>

## Rules

- <Something they told you to always do>
- <Something they told you to never do>

## Output

<Where the result goes. A path under active_work/, or "paste into Slack", or "open in browser".>
```

Keep it under 60 lines. A skill nobody reads is a skill nobody maintains. If the procedure needs a long reference (a template, a checklist with 40 items), put it in `references/` and point at it.

## Verify

1. Show the owner the file. One line: "Here's the skill. Want to change anything?"
2. Tell them to test it in a fresh session by saying one of the trigger phrases. If the agent doesn't pick it up, the description is too vague: add the exact phrases they used.

## Rules for you

- Don't invent steps the owner didn't describe. If you're unsure whether a step belongs, ask.
- Don't make the skill generic. The value is that it's THEIR way.
- Don't put credentials or personal data in a skill file. Skills get copied and shared.
- One skill per workflow. If they describe two things, make two skills.
