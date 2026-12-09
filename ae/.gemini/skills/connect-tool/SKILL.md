---
name: connect-tool
description: Walk the owner through connecting an external tool (Slack, Gmail, Google Calendar, Google Drive, HubSpot, Salesforce, Notion, GitHub, or anything else) to this agent via MCP or claude.ai connectors. Use when the owner says "connect me to X", "hook up Slack", "can you read my email", "connect my CRM", "add an MCP", or asks whether a tool can be connected.
---

# Connect a Tool

**First, which AI tool is running this folder?** The steps below are written for Claude Code. In Codex, add a server with `codex mcp add <name> --url <server-url>` (HTTP servers) or `codex mcp add <name> -- <command>` (local servers), then check with `codex mcp list`. In Cursor, add it under Settings, MCP. In any other tool, look up its MCP setup docs before giving steps. The rules at the bottom (one tool at a time, tokens never in chat, reads before writes) apply everywhere.

Give this agent access to a tool the owner already uses. One tool at a time. Never pre-declare anything they didn't ask for.

## Two paths

| Path | Works for | Effort | Needs |
|---|---|---|---|
| **A. claude.ai connectors** | Gmail, Google Calendar, Google Drive, Slack, and anything else in the Anthropic directory at `claude.ai/directory` | Browser sign-in; admin approval may be needed | Logged into Claude Code with a claude.ai account (not an API key) |
| **B. `claude mcp add`** | HubSpot, GitHub, and any tool with an MCP server | Depends on the tool and permissions | OAuth or an API token, depending on the server |

For Gmail, Calendar, Drive and Slack, start with path A.

## Guide the owner through it

Finish or continue the starter interview before launching tool setup on a new profile. Once the owner chooses a connection, read the matching guide and explain only the next unfinished step. Ask what they see when a Console screen differs. The owner enters credentials in their own terminal and completes browser consent. After a successful read, return to their original task; upload tests require the guide's explicit test-write approval.

Check current vendor documentation before running the non-Google recipes below; authentication requirements and package availability can change. Confirm the named package exists and include a server name in every `claude mcp add` command. If access is blocked, record the exact missing permission and offer a local-file task instead of repeating setup.

## Path A: claude.ai connectors

1. Check the login: run `claude auth status` in a terminal. You want `"authMethod": "claude.ai"`. If it says API key, path A is off, go to path B or fix the login with `/login`.
2. Open `claude.ai/customize/connectors` in a browser (or Settings → Connectors). Find the tool. Click Connect. Approve the Google or Slack permission screen.
3. Quit and restart `claude`. Connectors load at session start only, so a mid-session add won't appear.
4. Run `/mcp` inside Claude Code. The connector shows as `claude.ai <Name>`.
5. Prove it with one read: "what's on my calendar today" or "search my inbox for [subject]".

Connectors are account-level: they follow the owner's claude.ai login into every Claude Code folder, not just this one.

## Path B: `claude mcp add`

Ask for the token one question at a time. Have them paste it into the command themselves, in their own terminal. Don't ask them to paste a token into the chat.

Scope: use `--scope local` for personal connections. Configuration stays in the owner's local Claude settings for this folder, outside the portable starter. Reconnect on a different machine. `--scope project` writes `.mcp.json` into the folder and is only appropriate for intentionally shared configuration without embedded credentials.

### HubSpot

Token: HubSpot → Settings → Integrations → Private Apps → Create. Read scopes for contacts, companies, deals are enough to start.

```
claude mcp add --scope local -e PRIVATE_APP_ACCESS_TOKEN=<TOKEN> hubspot -- npx -y @hubspot/mcp-server
```

Read operations are safe. Tell the owner: any write (create, update, delete) runs under their token and shows in HubSpot's audit log under their name, so the agent confirms before every write.

### GitHub

Token: github.com → Settings → Developer settings → Personal access tokens. Or connect GitHub as a claude.ai connector (path A) if it's in the directory.

```
claude mcp add --transport http --scope local github https://api.githubcopilot.com/mcp --header "Authorization: Bearer <TOKEN>"
```

Use the [official GitHub MCP setup guide](https://github.com/github/github-mcp-server/blob/main/docs/installation-guides/install-claude.md). The old `@modelcontextprotocol/server-github` package is deprecated; do not install it for a new connection.

### Slack

Path A. Slack is in the claude.ai directory. The token route needs a Slack app and admin approval; don't start there.

### Any other tool

1. Check `claude.ai/directory` first. If it's there, path A.
2. Search the tool's own docs for "MCP server". Most vendors ship one now, usually an HTTP URL: `claude mcp add --transport http --scope local <name> <url>`.
3. Search npm for `mcp-server-<tool>` or `@<vendor>/mcp-server`.
4. If nothing exists and the tool has a REST API, tell the owner it's buildable (that's a GTM engineering project, not an onboarding step). Don't build one in the onboarding session.

## After any connection

1. Restart `claude` (path A needs it; path B usually doesn't, but it's the reliable check).
2. Run `/mcp` and confirm the server is listed and connected.
3. Do one read-only action out loud so the owner sees it work.
4. Say the rule once: **reads happen freely; writes (send, create, update, delete) get a yes from the owner first.** When Claude Code asks permission for a tool that sends or writes, tell them to pick **allow once**, never **always allow**: that way the yes is checked by Claude Code itself, not just by these instructions. Then offer "save that as a rule" so it lands in `AGENTS.md`.

## Never

- Never paste a token into the chat, a file in `knowledge_base/`, or `AGENTS.md`. Personal tokens stay in the owner's private local configuration; never embed them in the distributed starter. If a token must be entered in a terminal command, explain that shell history may retain it and prefer the vendor's supported browser sign-in or private credential setup when available.
- Never connect a tool the owner didn't ask for.
- Never send, post, or write through a new connection until the owner has seen a read work and said yes.
