# Examples

**Everything in this folder is FICTIONAL.** The companies, people, emails and domains are made up. Every domain ends in `.example`, which is reserved and never points to a real site.

## messy_leads.csv

A lead list that looks like a real CRM or event export on a bad day: 30 leads plus a header row, 9 columns (`first_name, last_name, email, company, domain, job_title, country, lead_source, created_date`).

**Use it to try `data-cleanup`.** Say "clean examples/messy_leads.csv" and check the result against the list below.

**Don't use it for `enrich-list`.** The companies don't exist, so web research will (correctly) find nothing and the cells stay blank. Try `enrich-list` on a short list of your own target accounts instead.

## Problems planted in the file

Line numbers match a spreadsheet: line 1 is the header, the first lead is on line 2.

| Problem | Lines | What a good cleanup does |
|---|---|---|
| Exact duplicates | 3 (copy of 2), 17 (copy of 16) | Removes them, logs which line they matched |
| Near duplicates | 4 (same person as 2: caps, `www.` domain, other title and country format) | Flags for a human, keeps both until confirmed |
| | 10 (same person as 9: trailing space in email, "Ltd", other title and country spelling) | Flags for a human |
| | 25 (same name and company as 24, different email) | Flags for a human. Could be one person with two addresses, could be two people. Never auto-merge |
| Malformed emails | 5 (no domain ending), 7 (double `@`), 12 (space inside), 14 (trailing dot), 22 (no `@`) | Flags as invalid, keeps the row, doesn't guess a fix |
| Blank email | 8 | Flags as missing |
| Blank job title | 18, 27 | Leaves blank, flags |
| Blank domain | 23 | Can fill it from the email domain, and must log that it did |
| Blank lead source | 26 | Leaves blank, flags |
| No name, role address | 27 (`info@`) | Flags as not a person |
| Mixed casing | 4, 6, 21, 28 (names or company) | Normalises to Title Case, logs it |
| Country variants | Israel / ISR / IL, USA / united states / U.S., UK / United Kingdom / England, Sweden / sweden, Turkey / Turkiye | Maps to one format the owner picks, logs each change |
| Job title variants | VP Sales / VP, Sales / VP of Sales / vp sales, Account Executive / Account Exec / AE, SDR / sales development rep | Optional: adds a normalised `title_group` column, keeps the original title |
| Date format | 30 (`11/18/2026`, the rest are `YYYY-MM-DD`) | Converts to `YYYY-MM-DD` and logs it |

A good run ends with 28 rows in the cleaned file (30 minus the 2 exact duplicates), a change log that names every edit by line, and a review list holding the near duplicates and bad rows. The original file stays exactly as it is.
