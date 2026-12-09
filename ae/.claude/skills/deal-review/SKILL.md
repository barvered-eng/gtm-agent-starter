---
name: deal-review
description: Pressure-test one deal against MEDDICC using only what the owner knows. Asks one question at a time, flags the gaps, rates each element by evidence, and ends with the single question to ask the buyer next. Use for "review my deal with X", "pressure-test this deal", "is this deal real", "prep me for forecast", or "why is this deal stuck".
---

# Deal review

An honest second opinion on one deal, before the forecast meeting does it for you. The agent asks, the owner answers, and every rating rests on something the owner said or a file they pointed to.

## Hard rules

- **Ask, never assume.** If the owner hasn't said it and no file shows it, it's unknown.
- **Blank `___` fields are unknown.** Never fill them in.
- **Rate by evidence, not optimism.** "They loved the demo" is not a champion.
- **Quote the source** for every rating: the owner's words, or the file and line.
- Nothing is written to a CRM. The review is a file.

## When to use

Before a forecast call, before a pipeline review with a manager, when a deal has gone quiet, or when the owner asks "is this real?".

## MEDDICC, in one line each

- **Metrics:** the measurable result the buyer expects, in their numbers.
- **Economic buyer:** the person who can sign and release budget. Named, and has the owner met them?
- **Decision criteria:** what they'll judge options on.
- **Decision process:** the steps and people between now and a signature, with dates.
- **Identify pain:** the problem, in their words, and what it costs them.
- **Champion:** someone inside who sells for you when you're not in the room, and has proven it.
- **Competition:** other vendors, an internal build, or doing nothing.

## Inputs

1. **Which deal.** If the owner hasn't named it, ask: "Which deal?" Then look in `knowledge_base/my_accounts.md`, `active_work/` and any file the owner names (notes, transcripts, past follow-ups). If a CRM tool is connected, read the deal from it.
2. **What's already known.** Pre-fill each element from those files, with the source. Show the owner what you found before asking anything.
3. **The gaps.** Ask about each unknown element, **one question at a time**, in MEDDICC order. Wait for each answer. "I don't know" is a valid answer and gets recorded as a gap.

## Steps

1. Read the files. Build a scratch table: element, what's known, source.
2. Show the owner the pre-filled table in one short message.
3. Ask about the first unknown element. One question. Wait. Record the answer verbatim.
4. Repeat until every element has an answer or an "unknown". If the owner says to work from the file only, skip the questions, mark every unknown `Missing`, and say so in the verdict.
5. Rate each element:
   - **Strong:** specific, confirmed by the buyer, with a name or number.
   - **Weak:** mentioned, but vague, second-hand or unconfirmed.
   - **Missing:** nobody knows.
6. Name the **biggest risk** in one sentence: the gap most likely to kill or slip this deal.
7. Write **the one question to ask the buyer next**: the question that closes the biggest gap. Word it the way the owner would say it on a call.
8. If `knowledge_base/icp.md` is filled in, add one line on fit. If not, skip it.

Don't produce a win probability or a close date. If the owner asks for one, show what it would rest on and label it `estimate`.

## Output shape

```
# Deal review: <Company>, <date>

## Verdict
<one or two sentences: where this deal really stands>

## MEDDICC
| Element | What we know | Source | Rating |
|---|---|---|---|
| Metrics | ... | owner, <date> / file | Strong / Weak / Missing |
| ... | | | |

## Biggest risk
<one sentence>

## The one question to ask next
"<question>"

## Other gaps to close (in order)
1. ...
```

## Where it saves

`active_work/scratch/deal_review_<company>_<YYYY-MM-DD>.md`, or inside `active_work/projects/<account>/` if it exists. Give the exact path.

Offer, don't do: "Want me to add these answers to `my_accounts.md`?"

## Self-check before handing over

- [ ] Every "what we know" cell has a source: the owner's answer or a file.
- [ ] Nothing assumed. Unknowns are marked Missing, not guessed.
- [ ] I asked one question at a time.
- [ ] Exactly one "next question", and it targets the biggest risk.
- [ ] No invented probability, amount or date.
- [ ] The file is saved and I gave the path.
