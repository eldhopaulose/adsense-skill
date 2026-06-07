#!/usr/bin/env bash
# Installs the AdSense Claude Code skill into ~/.claude/skills/adsense
set -euo pipefail

REPO="https://github.com/<your-username>/adsense-skill.git"
DEST="${HOME}/.claude/skills"
TMP="$(mktemp -d)"

echo "Cloning AdSense skill..."
git clone --depth 1 "$REPO" "$TMP"

mkdir -p "$DEST"
rm -rf "$DEST/adsense"
cp -r "$TMP/adsense" "$DEST/adsense"
rm -rf "$TMP"

echo "Installed to $DEST/adsense"
echo "Restart Claude Code, then run: /adsense https://example.com"
