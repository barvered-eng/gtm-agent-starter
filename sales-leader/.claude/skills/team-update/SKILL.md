---
name: team-update
description: Draft a short weekly update for the team or for leadership from the owner's notes and the latest pipeline review or forecast, covering wins, risks and asks. Use for "write my weekly update", "team update", "update for my boss", "leadership update", or "what do I send this Thursday".
---

# Team update

A short weekly update the owner can send in under a minute of editing. Wins, risks, asks. Numbers
come from saved files, never from memory.

## Hard rules

- **Numbers come from a file.** The latest `review.md` or `forecast.md`, or the owner's notes. Each number in the draft traces to one. If there's no file, either run `pipeline-review` first or leave `[NUMBER]`.
- **Wins and asks come from the owner.** Don't promote a deal to a win because its stage moved. Ask.
- **Short.** Leadership version under 200 words. Team version under 250.
- **Team version praises in public, flags in private.** Never name a rep next to a risk in a team-wide update. Deal-level risks go in the leadership version.
- Nothing is sent or posted. The draft is a file. If an email or chat tool is connected, offer to create a draft there, never send.

## Inputs (ask one at a time, only what's missing)

1. **Who's it for.** Team, leadership, or both. Check `knowledge_base/team.md` ("Who reads my weekly update") first.
2. **This week's wins.** "What went well this week?" Deals closed, a rep who stepped up, a process fix. Their words.
3. **Anything you need.** "Any ask for leadership?" Headcount, a pricing call, help on a deal, a decision. Fine if none.

Then look for the latest files under `active_work/projects/pipeline-review/` and
`active_work/projects/forecast/`. Say which ones you're using and their as-of dates. If they're
more than 7 days old, say so and offer to rerun.

## Steps

1. **Pull the numbers** you'll use from the files: closed won, commit, gap to target, flagged deals.
   Copy them exactly, with the file they came from. No new math here. If you need a number that
   isn't in a file, compute it with the formula shown, or leave `[NUMBER]`.
2. **Pick the risks.** Top 2-3 from the review or forecast: the deals that move the number most.
   Each risk gets the flag and what's being done about it, only if the owner said so. Otherwise
   `[WHAT'S THE PLAN?]`.
3. **Write the headline.** One line that answers "are we on track?" with the number behind it,
   e.g. "Floor at <floor> of <target>. Gap <gap>, with <best case> in best case." Every figure is
   copied from the forecast file, formula in the sources note.
4. **Draft both shapes below** if they said both. Use `my-voice` if the owner has set a voice.
5. **List every placeholder** at the bottom so nothing ships with a blank.

## Output shape

```
# Weekly update: <team>, week of <date>

## Leadership version
**<headline with the number>**

Wins
- <win, in the owner's words>

Risks
- <deal or theme>: <flag with number>. <plan, or [WHAT'S THE PLAN?]>

Asks
- <ask, or "None this week">

Numbers: closed <X> · commit <X> · gap <X> (from <file>, as of <date>)

## Team version
<2-3 lines: where we stand, a shout-out per win, the one focus for next week. No rep named next to a risk.>

## Sources
- <number>: <file>, <line or formula>

## Placeholders to fill
- <placeholder>: <what's needed>
```

## Where it saves

`active_work/projects/team-updates/<YYYY-MM-DD>.md`. Give the exact path.

## Self-check before handing over

- [ ] Every number traces to a named file or a shown formula.
- [ ] Every win and ask came from the owner, not from me.
- [ ] No rep named next to a risk in the team version.
- [ ] Leadership version under 200 words, team version under 250.
- [ ] Placeholders listed. Nothing sent.
- [ ] File saved, path given.
