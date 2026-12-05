#!/bin/bash
# Quick check script to see current versions for all 5 AI CLIs
# This can be run standalone to see if updates are available

echo "=== AI CLI Version Check ==="
echo ""

for pkg in "@github/copilot" "@openai/codex" "@anthropic-ai/claude-code" "@earendil-works/pi-coding-agent"; do
  version=$(curl -s "https://registry.npmjs.org/${pkg}/latest" | grep -o '"version":"[^"]*"' | head -1 | cut -d'"' -f4)
  echo "${pkg}: v${version}"
done

# Antigravity CLI is a native binary with no npm package; versions are GitHub releases (tags have no "v" prefix)
version=$(curl -s "https://api.github.com/repos/google-antigravity/antigravity-cli/releases/latest" | grep -o '"tag_name": *"[^"]*"' | head -1 | cut -d'"' -f4)
echo "antigravity-cli (agy): v${version}"

echo ""
echo "=== Vendor Documentation Links ==="
echo "Copilot CLI commands:      https://docs.github.com/en/copilot/reference/cli-command-reference"
echo "Codex CLI commands:        https://developers.openai.com/codex/cli/slash-commands"
echo "Claude Code commands:      https://code.claude.com/docs/en/commands"
echo "Antigravity CLI commands:  https://antigravity.google/docs/cli/reference"
echo "Pi commands:               https://pi.dev/docs/latest/slash-commands"
