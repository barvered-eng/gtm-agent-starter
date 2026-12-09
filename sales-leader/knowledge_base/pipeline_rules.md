# Pipeline rules

*How your pipeline works, so I judge deals by your rules and not by mine. Fill in the blanks (`___`)
or say "help me fill in pipeline_rules.md". A blank means unknown: I'll ask, or use a default and
label it as an assumption.*

## Stages

*In order, earliest first. Use the exact names your CRM export uses.*

| Stage (exact name in export) | What's true when a deal enters it | Exit criteria |
|---|---|---|
| ___ | ___ | ___ |
| ___ | ___ | ___ |
| ___ | ___ | ___ |
| ___ | ___ | ___ |
| ___ | ___ | ___ |

- **Closed won stage name:** ___
- **Closed lost stage name:** ___

## Forecast categories

- **Commit means:** ___ *(e.g. "Negotiation, close date this period, verbal yes from the economic buyer")*
- **Best case means:** ___ *(e.g. "Proposal or later, close date this period, no verbal yet")*
- **Everything else is pipeline unless:** ___
- **Does your CRM export have its own forecast category column?** ___ *(if yes, its column name)*

## Health rules

- **Stale after:** ___ days with no activity *(default if blank: 14, labelled as an assumption)*
- **Outlier:** ___ *(default if blank: amount more than 3x the median open deal)*
- **Must be filled in on every open deal:** ___ *(e.g. next step, close date, amount)*
- **A deal is too old when:** ___ *(e.g. "older than 2x our average sales cycle")*

## Export details

- **Where the export comes from:** ___ *(e.g. "HubSpot deals view 'My team, open'")*
- **Date format in the export:** ___ *(YYYY-MM-DD, DD/MM/YYYY or MM/DD/YYYY. This matters: 03/04 is two different days.)*
- **Currency:** ___
- **Column names, if different from the defaults:** ___ *(defaults: deal, owner, stage, amount, close_date, created_date, last_activity, next_step)*
