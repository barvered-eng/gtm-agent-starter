---
name: automate-workflow
description: Turn a described manual process into a written automation spec (trigger, steps, systems, failure handling, human checkpoints), then optionally a first dry-run script. Use when the owner says "automate this", "we do this by hand every week", "can this run on its own", "spec out an automation", or "how would I build a workflow for this".
---

# Automate a workflow

A one-page automation spec the owner can build from, hand to someone, or paste into any automation tool. Optionally, a first script that runs in dry-run mode.

## When to use

- A repeated manual process: "every Monday I export X, fix Y, send Z".
- Before building anything in an automation tool, so the logic is written down first.
- When an ask in `knowledge_base/requests.md` turns out to be a process, not a single tool.

For one small tool with one input and one output, use `build-tool` instead.

## Inputs (ask one at a time)

1. **The process today.** "Walk me through it the last time you did it, step by step." Get the real version, including the workarounds.
2. **Who has the problem.** "Who does this now, how often, and how long does it take?" Write down what they say. Don't turn it into a time-saved number they didn't give.
3. **The systems.** "Which tools does each step touch?" Check `knowledge_base/stack.md` for owners and access. Treat `___` as unknown and ask.
4. **What goes wrong.** "When this breaks today, how does it break?"

## Steps

1. **Play back the process** as a numbered list. Get a yes.
2. **Write the spec** using the template below. Mark every step that sends a message or writes to a system of record as a **human checkpoint**: the automation prepares it, a person approves it.
3. **Call out what you don't know.** Missing access, unclear owners, fields you've never seen. List them under "Open questions". Don't fill them with assumptions.
4. **Offer a first script, only if wanted.** Python standard library or plain HTML/JS, no installs. It reads local files (exports, pasted data), does the logic, and writes its result to a file. Dry run is the default: it prints and saves what it *would* send or write, and does nothing else. If Python isn't available, write the spec only and say so.
5. **Test the script** on a real or clearly labelled sample. Show the dry-run output.
6. **Run the core `verify` skill** on the spec and on any script output.

## Spec template

```markdown
# Automation: <name>

**Problem:** <what hurts today>  **Who has it:** <role>  **How often:** <their words>

## Trigger
<what starts it: a schedule, a new file, a form submission, a status change>

## Steps
1. <step> · system: <tool> · reads/writes: <what> · human checkpoint: yes/no
2. ...

## Systems and access
| System | Read or write | Owner | Access confirmed? |

## Failure handling
- If <step> fails: <retry / stop / alert whom>. Never fail silently.
- Bad or missing data: <skip the row and log it / stop the run>.

## Human checkpoints
<every send and every write to a system of record, and who approves it>

## Open questions
- <unknowns to resolve before building>

## Smallest first version
<the one slice to build first, and how we'll know it works>
```

## Rules

- Write the spec before any code.
- Every send (email, Slack, message) and every write to a system of record gets a human checkpoint. No exceptions in a first version.
- Scripts never send, post or write to an outside system. They write files. Turning that into a live automation is the owner's call, made later, in their own tools.
- No credentials in the spec, the script or the chat. If a connection is needed, use the core `connect-tool` skill.
- Don't invent volumes, time saved or error rates. Use the owner's numbers, labelled as theirs, or leave them out.

## Output

`active_work/projects/<name>/spec.md`, plus `script.py` or `tool.html` and a sample dry-run output if built. If the folder doesn't exist, create it with the core `new-project` skill.

## Self-check

- [ ] Trigger, steps, systems, failure handling and human checkpoints are all filled.
- [ ] Every send or write is marked as a human checkpoint.
- [ ] Unknowns are listed under "Open questions", not guessed.
- [ ] Any script runs dry by default and was tested.
