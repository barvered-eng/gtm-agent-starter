# I'm stuck

Tell the agent what you expected, what happened, and the error text with secrets removed. Don't paste credential JSON, access tokens or passwords.

## The interview didn't start

Make sure you're inside your role folder (`ae`, `sales-leader` or `gtm-engineer`), next to its `AGENTS.md`, before starting your AI tool (`claude`, `codex`, or opening the folder in Cursor). Ask: "Read CLAUDE.md and start or continue my onboarding interview."

If the agent already knows your name and its own name, the interview may be complete. Don't replace your personalized folder with a fresh download to fix an unrelated connection problem.

## I closed the terminal

Reopen your agent's folder in a terminal and start your AI tool (`claude` or `codex`), or reopen the folder in Cursor. On macOS, type `cd `, drag the folder into Terminal, then press Enter. On Windows, open the folder in Explorer and choose **Open in Terminal**. Your saved files and profile remain in the folder. Interview answers are saved as you go, so an unfinished interview continues at the next unanswered question. A new conversation may need you to point at the project or file you want to continue.

## I can't find the output

Ask: "Tell me the exact path of the file you created and how to open it." Check `active_work/projects/` and `active_work/scratch/`. A local save and an upload or send are separate actions. Nothing leaves your machine unless you asked for it.

## Another tool isn't connected

Say "Help me reconnect [tool]." The agent should use `connect-tool`, check which account and connection you're using, and test a read before any write. Don't install a second copy of the same integration just because the first attempt failed.

## It says I've reached a usage limit

Check the reset time shown in your AI tool's account. A usage limit is different from a broken starter folder. Don't reinstall or delete your profile to fix it.

## It's asking to run something I don't understand

Ask: "Explain what this command does, what it changes, and why you need it." Don't approve a command just to clear a prompt. If the explanation still doesn't make sense, stop and ask for help.

## I want to update my starter later

Keep your personalized `AGENTS.md`, `knowledge_base/`, `memories/`, work files and local settings. Clone or download the new version into a separate folder and ask the agent to compare it before copying additions over. Don't overwrite your current folder wholesale.

## What stays local

The folder and generated files live on your computer unless you upload or share them. Your AI tool still sends prompts and relevant file content to its model provider to do the work. Local storage does not mean offline processing. Follow your company's data-handling rules (some companies only allow approved AI tools: check before you drop customer data in here) and keep credentials out of chat and knowledge files.


## When to ask for help

Send this short report to your IT contact, or open an issue on the GitHub repo you cloned this from, without secrets:

```text
I was trying to:
The step I reached:
What happened / redacted error:
My operating system:
Does `claude --version` (or `codex --version`) work?
If relevant, does `/mcp` show the expected server?
```

## For the agent

Read the reported error before proposing a fix. Preserve the owner's files and configuration. Don't reset their profile, delete credentials, or reinstall everything as a first response. Identify the smallest relevant check, explain the result, and retry only when something has changed. Never ask for secrets in chat.
