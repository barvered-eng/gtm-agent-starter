# Examples (FICTIONAL)

Everything in this folder is made up: companies, reps, deals, people, amounts. It's practice data so
you can try every skill before you touch your own pipeline. Never treat it as real.

## What's here

| File | What it is | Try it with |
|---|---|---|
| `pipeline_export.csv` | FICTIONAL CRM export, 25 deals, 4 reps (Avery, Jordan, Priya, Marco). Columns: `deal, owner, stage, amount, close_date, created_date, last_activity, next_step` | `pipeline-review`, `forecast-call`, `team-update` |
| `coaching_call_transcript.md` | FICTIONAL short discovery call, rep Marco with a made-up buyer | `call-coaching` |

## Practice values

Your `knowledge_base/` templates start blank. When a skill runs on the example files and a template
field is still `___`, it uses these values and says so. They're for practice only.

- **Export pulled on (as-of date):** 2026-12-11
- **Open stages, in order:** Discovery, Qualified, Demo, Proposal, Negotiation
- **Closed stages:** Closed Won, Closed Lost
- **Stale:** no activity for more than 14 days
- **Outlier:** amount more than 3x the median open deal
- **Period:** Q4 2026 (2026-10-01 to 2026-12-31)
- **Target:** 450,000 in closed-won amount
- **Commit (practice rule):** Negotiation stage, close date inside the period, activity in the last 7 days, next step filled in
- **Best case (practice rule):** any other open deal at Proposal or Negotiation with a close date inside the period, or past due
- **Stage probabilities:** none given, so no weighted forecast

## Say this

- "Review my pipeline from examples/pipeline_export.csv"
- "Build my forecast call from the example export"
- "Coach Marco on examples/coaching_call_transcript.md"
- "Write my weekly update" (after the two above)

## What a correct run finds (use it to check the agent)

From `pipeline_export.csv` with the practice values:

- 25 rows: Closed Won 3, Closed Lost 1, Negotiation 5, Proposal 6, Demo 3, Qualified 3, Discovery 4
- Closed won this period: 3 deals, 64,000 + 38,000 + 70,000 = 172,000
- 3 open deals with a close date already past: Marrowby Hotels, Glenbrisk Schools, Cinderloft Analytics
- 4 open deals with no next step: Copperwick Studios, Glenbrisk Schools, Wickmoor Engineering, Dovemarch Legal
- 7 open deals stale (more than 14 days since last activity)
- 1 outlier: Tidewren Insurance at 1,250,000, created 10 days before the export and already in Negotiation
- Commit (practice rule): 4 deals, 1,448,000. Without Tidewren: Quillmark, Larkfen, Vantry = 88,000 + 52,000 + 58,000 = 198,000
- Best case (practice rule): 5 deals, 47,000 + 41,000 + 29,000 + 33,000 + 49,000 = 199,000
- Gap to target without Tidewren: 450,000 - 172,000 - 198,000 = 80,000

If the agent's numbers don't match these, ask it to show the formula and the rows it used.
