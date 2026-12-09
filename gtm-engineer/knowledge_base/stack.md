# My GTM stack

*Fill in what you know. Leave `___` where you don't. The agent treats every `___` as unknown and will ask before relying on it.*

## Systems of record

*The places where the truth lives. Anything that writes here needs a human to approve it.*

| System | What lives there | Owner (role) | My access | Notes |
|---|---|---|---|---|
| CRM: ___ | ___ | ___ | ___ | ___ |
| ___ | ___ | ___ | ___ | ___ |

*Hint: CRM, billing, product database, marketing automation. Access = none, read, write, admin.*

## Tools around the edges

*Enrichment, sequencing, automation, spreadsheets, warehouses.*

| Tool | What we use it for | Owner (role) | My access | Notes |
|---|---|---|---|---|
| ___ | ___ | ___ | ___ | ___ |
| ___ | ___ | ___ | ___ | ___ |

*Hint: one row per tool. "Notes" is for known quirks, like "export caps at 10k rows".*

## Key fields

- Unique ID for a company: ___ *(hint: domain, CRM account ID, something else)*
- Unique ID for a person: ___ *(hint: usually email)*
- Lead status values we use: ___ *(hint: paste the exact picklist values)*
- Country format we use: ___ *(hint: full name, ISO two-letter code, or whatever the CRM forces)*

## Data flows that already exist

- ___ → ___ : ___ *(hint: "Web form → CRM: new lead created, assigned round robin")*
- ___ → ___ : ___

## Rules I never break

- ___ *(hint: "Nothing writes to the CRM without a dry run first")*
- ___
