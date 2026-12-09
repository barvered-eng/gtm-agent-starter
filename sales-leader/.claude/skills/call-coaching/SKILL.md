---
name: call-coaching
description: Score a pasted sales call transcript against a methodology the owner picks and write 3 coaching points backed by exact quotes. Use for "coach [rep] on this call", "score this call", "review this transcript", "what should I tell [rep] about this call", or when the owner pastes a call recording transcript.
---

# Call coaching

A transcript in, a scorecard and 3 coaching points out. Every point is anchored to a verbatim quote
with its timestamp or line, so the rep can find the moment. The owner decides what to share.

## Hard rules

- **Quotes are verbatim.** Copy them exactly from the transcript, with the timestamp or line number. Never paraphrase inside quote marks.
- **No evidence, no score.** If the transcript doesn't show it, the criterion is "not observed", never a guessed number.
- **Talk ratio is an estimate.** It's counted in words, so it can't measure time. Label it as an estimate every time it appears.
- **Text only.** Don't judge tone, pace or energy. A transcript can't show them.
- **About the call, not the person.** Coach the behaviour in this call. No character judgements.
- Nothing is sent to the rep. The owner reads it first.

## Inputs (ask one at a time, only what's missing)

1. **The transcript.** Pasted or a file path. Practice: `examples/coaching_call_transcript.md`. If a call recorder tool is connected, you may pull from it. Never require one.
2. **Which speaker is the rep.** Only ask if the labels don't make it obvious.
3. **The methodology.** Check `knowledge_base/team.md` first ("Methodology we use"). If blank, ask:
   "Score against our default (discovery, next steps, talk ratio), or a method you use like MEDDICC
   or SPIN?" If they name their own scorecard, use its criteria exactly as they give them.

Also read the rep's "Coaching focus" in `team.md`. If one is set, give it one extra line of attention.

## Steps

1. **Extract first, judge second.** Scratch list with timestamps:
   - Every question the rep asked, verbatim.
   - Every time the buyer stated a pain, a number, a process or a person.
   - What the rep did right after each of those (asked a follow-up, pitched, moved on).
   - How the call ended: the exact next step words, who owns it, whether there's a date.
2. **Talk ratio (estimate).** Rep words / all words, x 100. Show both word counts. If a script is
   handy, count with `python3` (standard library); otherwise count by hand and say "approximate".
3. **Score each criterion 1 to 5** with one quote as evidence. Default criteria:
   - **Discovery quality:** did the rep ask open questions and follow the buyer's answers deeper,
     or pitch? Count rep questions and how many were follow-ups to something the buyer said.
   - **Next steps:** is there an agreed action, an owner and a date? Quote the closing lines.
   - **Talk ratio (estimate):** the number from step 2, plus one line on where the rep talked longest.
   - For MEDDICC, SPIN or a custom scorecard, swap these for that method's criteria. Same rules: score + quote, or "not observed".
4. **Pick 3 coaching points.** The 3 moments that would change the outcome most. For each:
   - **What happened:** the quote and timestamp.
   - **Why it matters:** one line, tied to the deal, not to theory.
   - **Try next time:** a specific line the rep could say, written out.
5. **One thing they did well,** with a quote. Real, not filler. If nothing stands out, say so.
6. **Deal facts learned (optional).** Pains, people, process the buyer stated, quoted. Useful for
   the pipeline, but only what was said.

## Output shape

```
# Call coaching: <rep>, <company>, <call date>

Transcript: <path or "pasted">. Method: <default / MEDDICC / ...>

## Scorecard
| Criterion | Score (1-5) | Evidence (verbatim, timestamp) |
| Talk ratio (estimate) | | rep <n> words / total <n> words = <x>% |

## 3 coaching points
### 1. <short title>
- What happened: "<quote>" [<timestamp>]
- Why it matters:
- Try next time: "<line>"

## What went well
"<quote>" [<timestamp>]: <why>

## Deal facts heard on the call
- <fact> ("<quote>" [<timestamp>])
```

## Where it saves

`active_work/projects/coaching/<rep>/<YYYY-MM-DD>_<company>.md`. Give the exact path. Offer, don't
do: "Want a short version written for <rep>?"

## Self-check before handing over

- [ ] Search the transcript for every quote. Each one appears exactly.
- [ ] Every score has a quote, or reads "not observed".
- [ ] Talk ratio shows both word counts and says "estimate".
- [ ] Each coaching point has a written-out line to try.
- [ ] No tone, pace or personality judgements.
- [ ] File saved, path given.
