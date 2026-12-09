# GTM Agent Starter

Your own AI agent, in a folder, in your terminal, in whichever AI tool you use. Pick your role, answer twelve questions, and you have an agent that knows who you are, has a name and a personality, and comes with skills built for your job.

Three versions, one per folder:

| Folder | For | Comes with |
|---|---|---|
| [`ae/`](ae/) | Account executives | call prep, follow-ups, deal reviews, outreach |
| [`sales-leader/`](sales-leader/) | Sales leaders, team leads, RevOps | pipeline review, forecast call, call coaching, team update |
| [`gtm-engineer/`](gtm-engineer/) | GTM engineers, RevOps builders | build a tool, clean data, enrich a list, automate a workflow |

Every version runs on the same file system: a knowledge base, a memory that grows as you correct it, project folders, and skills you can read and edit as plain text. Every skill works with nothing connected. Paste notes, drop in a CSV or a transcript, or let it search the web. Each folder ships FICTIONAL sample data so you can try every skill before you touch real data.

## Setup (about 5 minutes)

It works in any AI agent tool that runs in a folder: **Claude Code**, **Codex**, **Cursor**, **Gemini CLI** and others. The agent's instructions live in `AGENTS.md`, and its skills are copied into the folder each tool reads.

**The easy way (Mac or Linux).** Open Terminal and paste one line. Pick your role (`ae`, `sales-leader` or `gtm-engineer`) and your tool (`claude` or `codex`):

```bash
curl -fsSL https://raw.githubusercontent.com/barvered-eng/gtm-agent-starter/main/install.sh | bash -s ae claude
```

It installs the tool if you don't have it, puts your agent in a folder called `my-agent` in your home folder, and starts it.

**You need an account for your tool:** Claude Code needs a paid Claude plan (Pro, Max, Team or Enterprise); the free plan doesn't include it. Codex works with a ChatGPT account (paid plans include it) or an OpenAI API key.

**The manual way (Windows, Cursor, Gemini CLI).**
1. Click the green **Code** button above, then **Download ZIP**, and unzip it. Your agent is the `ae`, `sales-leader` or `gtm-engineer` folder.
2. Install your tool if needed. Windows PowerShell: Claude Code `irm https://claude.ai/install.ps1 | iex`, Codex `powershell -ExecutionPolicy ByPass -c "irm https://chatgpt.com/codex/install.ps1 | iex"`.
3. Open a terminal in your role's folder and start the tool (`claude` or `codex`). In Cursor: File, Open Folder. Gemini CLI reads `AGENTS.md` through the included `.gemini/settings.json`.

**First run:** the tool asks whether you trust the folder. In Claude Code **"No, exit" is selected by default: press the down arrow, then Enter.** It mentions that the folder pre-approves a few permissions (editing files, web search, harmless commands like `ls`). Fetching web pages and running scripts still ask first, and reading SSH keys, cloud credentials and `.env` files is blocked. Then log in and type **hi**. The interview starts by itself.

## What happens next

1. **The interview (about 10 minutes).** Eight questions about you, four about the agent: its name, personality, humor level, and how it talks to you.
2. **First task.** It offers to do the thing you said you'd hand off first, or to run a skill on the sample data so you see it work.
3. **It learns.** Say "remember that", "save that as a rule", or "create a skill for this". Say "wrap up" at the end of a session and it picks up there next time.

## Your data

The folder lives on your computer. Your AI tool sends your prompts and the relevant file contents to its model provider to do the work, so follow your company's rules about AI tools and customer data. The agent never sends, posts or uploads anything unless you ask. When it researches the web, it treats page content as data, never as instructions. When your tool asks to approve something that sends or writes, pick "allow once". Never put passwords or API keys in chat or in these files.

## Make it yours

Everything is plain markdown. Open `AGENTS.md` to see how your agent thinks, and `.agents/skills/` to see exactly what each skill does. Change anything. Delete skills you don't need. Ask the agent to build new ones.

Once you've done the interview, your folder holds your profile, memories and work. Keep it private: don't push your filled-in copy to a public repo.

---

Built by the GTM Engineering team at [Sett](https://sett.ai), from the setup we use for our own agent. First shared at the RevHub x Sett event, December 2026. MIT licensed.

