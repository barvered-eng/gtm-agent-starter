#!/bin/bash
# GTM Agent Starter installer for macOS and Linux.
# Usage: curl -fsSL https://raw.githubusercontent.com/barvered-eng/gtm-agent-starter/main/install.sh | bash -s <role> <tool>
#   role: ae | sales-leader | gtm-engineer
#   tool: claude | codex   (optional; default: whichever is installed, else claude)
set -e
ROLE="${1:-}"
TOOL="${2:-}"
KIT_ZIP="${KIT_ZIP:-https://github.com/barvered-eng/gtm-agent-starter/archive/refs/heads/main.zip}"
say() { printf '\n\033[1m%s\033[0m\n' "$1"; }

case "$ROLE" in
  ae|sales-leader|gtm-engineer) ;;
  *) echo "Add your role at the end: ae, sales-leader or gtm-engineer"; exit 1 ;;
esac
export PATH="$HOME/.local/bin:$PATH"
if [ -z "$TOOL" ]; then
  if command -v claude >/dev/null 2>&1; then TOOL=claude
  elif command -v codex >/dev/null 2>&1; then TOOL=codex
  else TOOL=claude; fi
fi
case "$TOOL" in
  claude) NAME="Claude Code"; INSTALL="curl -fsSL https://claude.ai/install.sh | bash" ;;
  codex)  NAME="Codex";       INSTALL="curl -fsSL https://chatgpt.com/codex/install.sh | CODEX_NON_INTERACTIVE=true sh" ;;
  *) echo "Tool must be claude or codex. For Cursor or Gemini CLI, download your agent from the guide page and open the folder."; exit 1 ;;
esac

# 1. The AI tool (skipped if already installed)
if ! command -v "$TOOL" >/dev/null 2>&1; then
  say "Step 1 of 3: installing $NAME (one time, about a minute)..."
  bash -c "$INSTALL"
  export PATH="$HOME/.local/bin:$PATH"
  if [ -f "$HOME/.zshrc" ] || [ "$(basename "${SHELL:-}")" = "zsh" ]; then
    grep -qs '.local/bin' "$HOME/.zshrc" || echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.zshrc"
  fi
  command -v "$TOOL" >/dev/null 2>&1 || { echo "$NAME installed, but this window can't see it yet. Close Terminal, open a new one, and paste the line again."; exit 1; }
else
  say "Step 1 of 3: $NAME is already installed."
fi

# 2. Your agent's folder (never overwrites an existing one)
DEST="$HOME/my-agent"; n=2
while [ -e "$DEST" ]; do DEST="$HOME/my-agent-$n"; n=$((n+1)); done
say "Step 2 of 3: setting up your agent in $DEST ..."
TMP="$(mktemp -d)"
curl -fsSL "$KIT_ZIP" -o "$TMP/kit.zip"
unzip -q "$TMP/kit.zip" -d "$TMP"
SRC="$(find "$TMP" -maxdepth 2 -type d -name "$ROLE" | head -1)"
[ -n "$SRC" ] || { echo "Could not find the $ROLE folder in the download."; exit 1; }
mv "$SRC" "$DEST"
rm -rf "$TMP"

# 3. Start it
cd "$DEST"
say "Step 3 of 3: starting your agent in $NAME."
echo "  1. It asks if you trust this folder. Pick yes (in Claude Code: press the DOWN arrow, then Enter)."
echo "  2. Log in when it asks."
echo "  3. Type: hi"
echo
echo "Next time, open Terminal and type:  cd ~/$(basename "$DEST") && $TOOL"
echo
exec "$TOOL" < /dev/tty
