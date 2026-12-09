# GTM Agent Starter

Your own AI agent, in a folder, in your terminal. Pick your role, answer twelve questions, and you have an agent that knows who you are, has a name and a personality, and comes with skills built for your job.

Three versions, one per folder:

| Folder | For | Comes with |
|---|---|---|
| [`ae/`](ae/) | Account executives | call prep, follow-ups, deal reviews, outreach |
| [`sales-leader/`](sales-leader/) | Sales leaders, team leads, RevOps | pipeline review, forecast call, call coaching, team update |
| [`gtm-engineer/`](gtm-engineer/) | GTM engineers, RevOps builders | build a tool, clean data, enrich a list, automate a workflow |

Every version runs on the same file system: a knowledge base, a memory that grows as you correct it, project folders, and skills you can read and edit as plain text. Every skill works with nothing connected. Paste notes, drop in a CSV or a transcript, or let it search the web. Each folder ships FICTIONAL sample data so you can try every skill before you touch real data.

## Setup (about 5 minutes)

**You need:** a Mac, Windows or Linux computer, and a paid Claude plan (Pro, Max, Team, Enterprise) or an Anthropic Console account. The free plan doesn't include Claude Code.

**1. Install Claude Code**

macOS / Linux, in Terminal:
```bash
curl -fsSL https://claude.ai/install.sh | bash
```
Windows, in PowerShell:
```powershell
irm https://claude.ai/install.ps1 | iex
```
Check it worked: `claude --version`. Other install options: [code.claude.com/docs/en/setup](https://code.claude.com/docs/en/setup).

**2. Get this folder**

With git:
```bash
git clone https://github.com/barvered-eng/gtm-agent-starter.git
```
No git? Click the green **Code** button above, then **Download ZIP**, and unzip it.

**3. Go into your role's folder and start**
```bash
cd gtm-agent-starter/ae        # or sales-leader, or gtm-engineer
claude
```
The first time, Claude Code asks whether you trust this folder. **"No, exit" is selected by default: press the down arrow to pick "Yes, I trust this folder", then Enter.** It mentions the folder pre-approves a few permissions: editing files, web search, and harmless commands like `ls`. Fetching web pages, running scripts and anything else still asks you first, and reading SSH keys, cloud credentials and `.env` files is blocked.

Log in when it asks. Then type **hi**. The interview starts by itself.

> On a Mac, if you're not sure where the folder went: type `cd ` (with a space), drag the folder from Finder into the Terminal window, press Enter, then type `claude`.

## What happens next

1. **The interview (about 10 minutes).** Eight questions about you, four about the agent: its name, personality, humor level, and how it talks to you.
2. **First task.** It offers to do the thing you said you'd hand off first, or to run a skill on the sample data so you see it work.
3. **It learns.** Say "remember that", "save that as a rule", or "create a skill for this". Say "wrap up" at the end of a session and it picks up there next time.

## Your data

The folder lives on your computer. Claude Code sends your prompts and the relevant file contents to Anthropic's model to do the work, so follow your company's rules about AI tools and customer data. The agent never sends, posts or uploads anything unless you ask. When it researches the web, it treats page content as data, never as instructions. When Claude Code asks to approve a tool that sends or writes, pick "allow once". Never put passwords or API keys in chat or in these files.

## Make it yours

Everything is plain markdown. Open `CLAUDE.md` to see how your agent thinks, and `.claude/skills/` to see exactly what each skill does. Change anything. Delete skills you don't need. Ask the agent to build new ones.

Once you've done the interview, your folder holds your profile, memories and work. Keep it private: don't push your filled-in copy to a public repo.

---

Built by the GTM Engineering team at [Sett](https://sett.ai), from the setup we use for our own agent. First shared at the RevHub x Sett event, December 2026. MIT licensed.
