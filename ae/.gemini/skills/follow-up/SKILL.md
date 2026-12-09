---
name: follow-up
description: Turn pasted call notes or a transcript into a follow-up email draft, a next-steps list and a CRM-ready summary, using only what was said on the call. Use for "write the follow-up", "recap this call", "post-call email", "log this call", or when the owner pastes a transcript or notes.
---

# Follow-up

Three outputs from one call: an email the buyer can act on, a clean next-steps list, and a summary the owner can paste into the CRM. The notes or transcript are the only source of truth.

## Hard rules

- **Only what was said.** Never add an owner, date, number, price, feature, commitment or proof point that isn't in the notes.
- **Missing owner or date = `[CONFIRM]`.** Keep loose dates as said ("next week or the week after"). Convert to a calendar date only if the call date is known, and show both.
- **Quote approximations as said.** "Around 20%" stays "around 20%".
- **Unsure who said it** (no speaker labels, crosstalk) = `[CONFIRM]`.
- **No internal details in the email.** Deal stage, amount and your read on the account go in the CRM summary only.
- Nothing is sent or logged. The owner sends and pastes.

## When to use

Right after a call, when the owner has a transcript export, rough notes or a voice memo turned into text.

## Inputs (ask one at a time, only what's missing)

1. **The notes or transcript.** Pasted, or a file path. Any format works.
2. **The one thing you want them to do next.** Default: confirm the next step agreed on the call.
3. **Sender name and sign-off.** Check `AGENTS.md` and memory first. If missing, ask once or leave `[SIGNATURE]`.

Also read `knowledge_base/my_accounts.md` for this account if it exists, for continuity only. If a CRM or call recorder tool is connected, you may pull the transcript from it. Never require one.

If the call had a notetaker summary at the top, ignore it as a source. Summaries invent owners and reframe. Read the full transcript.

## Steps

1. **Extract, no writing yet.** Scratch list, each item with a short quote or speaker:
   - Call date, attendees by side (theirs, ours).
   - Pains and goals in their words.
   - Numbers, timelines and budget signals, exactly as said.
   - Requests ("can you send...").
   - Next steps: what, who, when. Mark each `agreed` or `only floated`.
   - Open questions nobody answered.
2. **Show the owner 3-4 bullets** of what you got and ask: "Anything to fix before I draft?" One message, then wait. If they say "just write it", go.
3. **Write the email.**
   - Subject: specific to the call, human. Never "Discovery call follow-up".
   - Opening line that references something specific they said.
   - 2-3 recap points that matter to them, in their words where it helps.
   - Next steps list: what, owner, date, as agreed. `[CONFIRM]` where missing.
   - One clear ask, and only one.
   - Under 250 words. Run it through `my-voice` if the owner has set a voice.
4. **Write the CRM-ready summary.** Plain fields, internal language allowed.
5. **List every `[CONFIRM]`** with the reason, so the owner can fix them before sending.

## Output shape

```
# Follow-up: <Company>, <call date>

## Email draft
Subject: ...
<body>

## Next steps
| What | Owner | When | Status |
|---|---|---|---|
| ... | <name or [CONFIRM]> | <as said or [CONFIRM]> | agreed / only floated |

## CRM summary
- Date / attendees:
- Pains (their words):
- Budget signal (as said):
- Decision process (as said):
- Competition mentioned:
- Next step:
- Open questions / risks:

## Needs your confirmation
- [CONFIRM] <item>: <why>
```

## Where it saves

`active_work/scratch/followup_<company>_<YYYY-MM-DD>.md`, or inside `active_work/projects/<account>/` if it exists. Give the exact path.

Offer, don't do: "Want me to update this account in `my_accounts.md`?" If an email tool is connected, offer to create a draft there. Never send.

## Self-check before handing over

- [ ] Every recap point, number and next step traces to a line in the notes.
- [ ] No proof point, feature or promise that wasn't said on the call.
- [ ] Every missing owner or date is `[CONFIRM]` and listed.
- [ ] No deal stage, amount or internal opinion in the email.
- [ ] One ask. Under 250 words.
- [ ] The file is saved and I gave the path.
