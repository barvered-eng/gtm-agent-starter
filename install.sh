#!/bin/bash
# GTM Agent Starter installer for macOS and Linux.
# Usage: curl -fsSL https://raw.githubusercontent.com/barvered-eng/gtm-agent-starter/main/install.sh | bash -s ae
# Roles: ae, sales-leader, gtm-engineer
set -e
ROLE="${1:-}"
KIT_ZIP="${KIT_ZIP:-https://github.com/barvered-eng/gtm-agent-starter/archive/refs/heads/main.zip}"
say() { printf '\n\033[1m%s\033[0m\n' "$1"; }

case "$ROLE" in
  ae|sales-leader|gtm-engineer) ;;
  *) echo "Add your role at the end: ae, sales-leader or gtm-engineer"; exit 1 ;;
esac

# 1. Claude Code (skipped if already installed)
export PATH="$HOME/.local/bin:$PATH"
if ! command -v claude >/dev/null 2>&1; then
  say "Step 1 of 3: installing Claude Code (one time, about a minute)..."
  curl -fsSL https://claude.ai/install.sh | bash
  export PATH="$HOME/.local/bin:$PATH"
  if [ -f "$HOME/.zshrc" ] || [ "$(basename "${SHELL:-}")" = "zsh" ]; then
    grep -qs '.local/bin' "$HOME/.zshrc" || echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.zshrc"
  fi
else
  say "Step 1 of 3: Claude Code is already installed."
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
say "Step 3 of 3: starting your agent."
echo "  1. It asks if you trust this folder: press the DOWN arrow, then Enter."
echo "  2. Log in with your Claude account when it asks."
echo "  3. Type: hi"
echo
echo "Next time, open Terminal and type:  cd ~/$(basename "$DEST") && claude"
echo
exec claude < /dev/tty
