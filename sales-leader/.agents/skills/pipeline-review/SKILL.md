---
name: pipeline-review
description: Turn a CRM pipeline export (CSV) into a stage, age and slippage review with deals at risk and questions for each rep, with the formula behind every number. Use for "review my pipeline", "pipeline review", "which deals are at risk", "what should I ask my reps", or when the owner drops a CRM export in the folder.
---

# Pipeline review

One export in, one review out: where the pipeline stands, which deals need attention, and the
questions to ask each rep. Every number shows its formula and inputs. The agent flags, the owner judges.

## Hard rules

- **The export is the only source for deal facts.** Never invent a reason a deal is stuck. "No activity in 31 days" is a fact. "Champion went quiet" is a guess, and guesses stay out.
- **Every number is labelled:** calculated (formula + inputs), from the file (column + row), or estimated (basis). Defaults you applied are listed as assumptions.
- **No blame language.** Flags describe the data, questions ask the rep. Never "Avery is sandbagging".
- Nothing is sent. The review is a file the owner reads before the meeting.

## Inputs (ask one at a time, only what's missing)

1. **The export.** A file path, or a drop in the folder. Practice: `examples/pipeline_export.csv`. If a CRM tool is connected, you may pull from it, but a CSV is always enough.
2. **As-of date.** "What day was this pulled?" If they don't know, use today and say so. Every age depends on it.
3. **Last week's export (optional).** Needed for real slippage. Without it you can only see close dates already in the past.

Read `knowledge_base/pipeline_rules.md` and `knowledge_base/team.md` first. Blank `___` = unknown.
On the example file, use the practice values in `examples/README.md` and say you did. That README
also lists what a correct run finds: compute from the CSV first, compare after, show both if they differ.

## Steps

1. **Check the columns once.** Show the header and the first 3 rows as you read them. Map their
   columns to: deal, owner, stage, amount, close_date, created_date, last_activity, next_step.
   Confirm the date format if it's ambiguous (03/04/2027). If `pipeline_rules.md` is blank, list
   the distinct stage values you found and confirm which ones are closed and their order. Ask once, then go.
2. **Write the math as a script.** Save `pipeline_math.py` in the output folder, Python standard
   library only (`csv`, `datetime`, `statistics`). Run it with `python3`. If python3 isn't available,
   do it by hand and show the working per deal in a table. Same formulas either way.
3. **Compute, with these exact definitions:**
   - Open deal = stage is not a closed stage.
   - By stage: count and sum of `amount`, open deals only.
   - Deal age = as-of date minus `created_date`, in days.
   - Days quiet = as-of date minus `last_activity`, in days.
   - Stale = days quiet > stale threshold (from `pipeline_rules.md`, default 14).
   - Past due = open and `close_date` < as-of date.
   - No next step = `next_step` is blank.
   - Outlier = amount > 3 x median open amount (or the owner's rule). Report totals with and without it.
   - Slipped = same deal, later `close_date` than last week's export. Only if they gave one.
   - Per rep: open count, open amount, and how many of each flag.
   - There's no stage-entered date in a basic export, so don't report time in stage. Say so if asked.
4. **Rank the risk list.** Deals with 2+ flags first, then by amount. One line each: deal, rep,
   amount, the flags with their numbers.
5. **Write questions per rep.** 1 to 3 per rep, each tied to a named deal and a flag. Ask for the
   fact you're missing: "What's the next step on Copperwick, and when?" Not "Why is this stuck?"
6. **Check the totals.** Re-add stage totals and confirm they equal the open total. Confirm row
   count matches the file.

## Output shape

```
# Pipeline review: <team or owner>, as of <date>

Source: <file path>, <N> rows. Assumptions: <defaults used, or "none">

## Headline
<2-3 lines: open total, how much is flagged, the one thing to look at first>

## By stage
| Stage | Deals | Amount |  (+ total row, with and without outlier)

## Flags
| Flag | Deals | Amount | Rule |

## Deals at risk
| Deal | Rep | Amount | Close date | Flags (with numbers) |

## By rep
| Rep | Open deals | Open amount | Stale | Past due | No next step |

## Questions for each rep
### <Rep>
- <question tied to a deal>

## How the numbers were made
<each formula, inputs, and the script path>
```

## Where it saves

`active_work/projects/pipeline-review/<YYYY-MM-DD>/review.md` with `pipeline_math.py` beside it.
Use the as-of date in the folder name. Give the exact path.

## Self-check before handing over

- [ ] Row count and stage totals tie back to the file.
- [ ] Every number has a formula or a source column.
- [ ] Defaults I applied are listed as assumptions.
- [ ] No reason, quote or opinion that isn't in the export.
- [ ] Outlier shown with and without.
- [ ] Script saved next to the review, and I gave the path.
