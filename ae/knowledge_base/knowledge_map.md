# Knowledge map

The agent reads this first when a question needs context. One line per file: what it holds and when to read it.

| File | Holds | Read when |
|---|---|---|
| `my_work.md` | your current projects, recurring tasks, useful links, examples of good work | any task about your own work |
| `icp.md` | Ideal customer profile (ICP) | tasks that need it |
| `my_accounts.md` | My accounts | tasks that need it |
| `my_product.md` | My product | tasks that need it |

## Adding your own

Drop any file in `knowledge_base/` (a product one-pager, a battlecard, a pricing sheet, a methodology doc) and add a row above. Say "add this to my knowledge base" and the agent will do it for you.

Blank `___` fields are unknown. The agent asks for them when it needs them, one at a time, and never fills them with guesses.
