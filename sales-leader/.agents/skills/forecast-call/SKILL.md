---
name: forecast-call
description: Build the commit, best case and pipeline view for a forecast call from a CRM export plus the owner's notes, with the math shown and every assumption listed. Use for "build my forecast", "prep my forecast call", "what's my commit", "where do I land this quarter", or "gap to number".
---

# Forecast call

Gets the owner ready to call a number: what's closed, what's commit, what's best case, the gap to
target, and what has to be true. The owner calls the number. The agent shows the math.

## Hard rules

- **Never assume a target, a period or a probability.** They come from `knowledge_base/my_number.md` or from the owner. No stage probabilities given = no weighted forecast.
- **Every number shows formula and inputs.** Category totals list the deals that make them up.
- **The category rule is always stated.** Owner's notes beat `pipeline_rules.md`, which beats the default. Defaults are labelled as assumptions.
- **Outliers are shown separately.** One giant deal can make a miss look like a beat.
- Nothing is sent. The owner calls the number.

## Inputs (ask one at a time, only what's missing)

1. **The export.** A file path, or reuse the latest `active_work/projects/pipeline-review/` run if it's from the same export. Practice: `examples/pipeline_export.csv`.
2. **Period and target.** From `my_number.md`. If blank: "What period are we calling, and what's the target?"
3. **As-of date.** Export date, or today, said out loud.
4. **Notes on specific deals (optional).** Pasted from 1:1s or rep updates, e.g. "<deal>: verbal yes from <buyer role>". These can move a deal between categories. Quote the note when you use it.

Read `knowledge_base/pipeline_rules.md` for commit and best case definitions. On the example file,
use the practice values in `examples/README.md` and say you did. That README also lists what a
correct run finds: compute from the CSV first, compare after, and show both if they differ. If a CRM or forecasting tool is
connected, you may read its categories, but an export is always enough.

## Steps

1. **Load and map columns** the same way as `pipeline-review` step 1. Write the math as
   `forecast_math.py` (standard library only) in the output folder and run it with `python3`. No
   python3: do it by hand with a per-deal table.
2. **Closed won in period** = sum of `amount` where stage is closed won and `close_date` is inside
   the period. Use `my_number.md` "closed so far" only if the owner filled it in, and show both if they differ.
3. **In-play deals** = open deals with `close_date` inside the period, plus open deals already past due.
4. **Categorise each in-play deal** as commit, best case or pipeline, and write the reason next to it:
   - Rule from the owner's note (quoted), else `pipeline_rules.md`, else the default.
   - Default when nothing is defined (an assumption, say so): commit = last open stage, close date in
     period, activity in the last 7 days, next step filled; best case = any other deal in the last two
     open stages; pipeline = the rest.
   - A past-due deal is never commit unless a note says the close date was confirmed.
5. **Totals and gap:**
   - Commit total, best case total, pipeline total, each with the deal list.
   - Floor = closed won + commit.
   - Upside = closed won + commit + best case.
   - Gap to target = target minus floor. If negative, say "above target by X".
   - Coverage of the gap = (best case + pipeline in period) / gap. Show it as "X.Xx". If the gap
     is zero or below, skip coverage and say why.
   - Weighted forecast only if `my_number.md` has stage probabilities: sum of amount x probability.
6. **Outlier check.** Any in-play deal above 3 x the median open amount (or the owner's rule) gets
   its own line and every total is shown with and without it.
7. **What has to be true.** For the floor: the 2-4 commit deals that matter most and the one fact
   that would confirm each. Risks: commit or best case deals that are stale, past due or missing a next step.
8. **What changed (optional).** If there's a previous `forecast.md`, show deals that moved category,
   amount or close date since then.

## Output shape

```
# Forecast: <period>, as of <date>

Target: <X> (source). Source export: <path>. Assumptions: <list>

| Line | Amount | How |
|---|---|---|
| Closed won | | sum of N deals |
| Commit | | sum of N deals (with / without outlier) |
| Best case | | sum of N deals |
| Floor (closed + commit) | | a + b |
| Upside (floor + best case) | | |
| Gap to target | | target - floor |
| Coverage of gap | | (best case + pipeline) / gap |

## Commit deals          | Deal | Rep | Amount | Close | Why commit |
## Best case deals       | Deal | Rep | Amount | Close | Why not commit |
## Outlier               <the deal, why it's flagged, totals without it>
## What has to be true   <deal: the fact that confirms it>
## Risks                 <deal: flag with number>
## Questions before the call  <1 per deal that's on the line>
```

## Where it saves

`active_work/projects/forecast/<period>_<as-of-date>/forecast.md` with `forecast_math.py` beside it.
Give the exact path.

## Self-check before handing over

- [ ] Target and period have a source (file or owner), never a guess.
- [ ] Category totals equal the sum of the deals listed under them.
- [ ] Every deal's category has a stated reason and rule source.
- [ ] Assumptions listed. No invented probabilities.
- [ ] Outlier shown with and without.
- [ ] Script saved, path given.
