---
name: data-cleanup
description: Clean a CSV of leads, contacts or accounts. Dedupe, normalise, flag bad rows, and write a cleaned copy plus a change log without touching the original. Use when the owner says "clean this CSV", "dedupe this list", "fix this export", "this list is a mess", or "normalise these countries/titles".
---

# Clean a CSV

A cleaned copy of the file, a change log that explains every edit, and a short list of rows a human needs to decide on. The original never changes.

## When to use

- A CRM, event or enrichment export with duplicates, bad emails, mixed casing or blanks.
- Before importing a list anywhere.
- To practice: `examples/messy_leads.csv` (FICTIONAL). `examples/README.md` lists every planted problem, so you can check the result.

## Inputs (ask one at a time)

1. **The file.** "Which file? Drop it in the folder or give me the path." Read it and report: row count, column names, and the first three rows.
2. **The unique key.** "What makes two rows the same record: email, domain, or something else?" Check `knowledge_base/stack.md` first. Default for people: email, lowercased and trimmed.
3. **Formats.** Only ask if there's a choice to make: "Countries as full names or two-letter codes?" Use `knowledge_base/stack.md` if it already says.

## Steps

1. **Profile before touching.** Count rows, blanks per column, distinct values in short columns (country, title, source). Show the owner a five-line summary of what's wrong.
2. **Agree the plan.** List the fixes you'll make, in plain words. Wait for a yes.
3. **Clean into a new file.** Write a standard-library Python script in the output folder (`csv`, `re`, `datetime`) so the run is repeatable. If Python isn't available and the file is small, do it directly and say so. Fixes:
   - Trim spaces in every cell.
   - Names and company: Title Case. Keep known acronyms (CRO, SDR, VP) as is.
   - Emails: lowercase. Flag invalid ones (no `@`, two `@`, spaces, no domain ending, trailing dot). Don't guess a fix.
   - Domains: lowercase, strip `http://`, `https://`, `www.` and trailing `/`. If blank and the email has a company domain, fill it and log it.
   - Countries, titles, dates: map to one format. Keep the original title and add a `title_group` column rather than rewriting it.
4. **Deduplicate.**
   - Exact duplicates (same key after cleaning, same values): keep the first, drop the rest, log which line each matched.
   - Near duplicates (same key with conflicting values, or same name and company with a different key): keep all of them, mark them in a `review_flag` column. A human decides.
5. **Write three files** next to each other in the output folder:
   - `<name>_cleaned.csv`: the cleaned rows, with a `source_line` column pointing back to the original line and a `review_flag` column.
   - `<name>_changes.csv`: one row per change: `source_line, column, old_value, new_value, reason`.
   - `<name>_review.md`: rows that need a human, grouped by reason, each with its line number.
6. **Reconcile the counts.** Rows in = rows out + rows dropped. Show the math, for example "30 in, 2 exact duplicates dropped, 28 out". If it doesn't add up, stop and find out why.
7. **Run the core `verify` skill** on the cleaned file and the change log.

## Rules

- Never overwrite, rename or edit the original file. Confirm it's unchanged at the end (same row count, same first line).
- Every edit lands in the change log. No silent fixes.
- Never merge near duplicates on your own. Never delete a row except an exact duplicate.
- Never invent a value to fill a blank. The only fill allowed is one derived from another cell in the same row, and it's logged.
- Nothing gets imported, uploaded or written to a CRM. The owner does that by hand.

## Output

One-off: `active_work/scratch/<name>_cleanup/`. Part of a bigger project: `active_work/projects/<project>/`. Give the exact paths of all three files plus the script.

## Self-check

- [ ] Original file unchanged.
- [ ] Row math adds up and is shown.
- [ ] Every change in the cleaned file has a line in the change log.
- [ ] Near duplicates are flagged, not merged.
- [ ] No filled value without a logged reason.
