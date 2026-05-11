#!/usr/bin/env bash
# install.sh - One-click installer for claude-web-fallback skills
# Usage: curl -fsSL https://raw.githubusercontent.com/<user>/claude-web-fallback/main/install.sh | bash
# Or:   git clone ... && cd claude-web-fallback && bash install.sh

set -euo pipefail

CLAUDE_DIR="${HOME}/.claude"
SKILLS_DIR="${CLAUDE_DIR}/skills"
CLAUDE_MD="${CLAUDE_DIR}/CLAUDE.md"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "=== claude-web-fallback installer ==="
echo ""

# Create skills directory
mkdir -p "${SKILLS_DIR}"

# Copy skill files
echo "[1/4] Installing search skill..."
cp -r "${SCRIPT_DIR}/skills/search" "${SKILLS_DIR}/search"

echo "[2/4] Installing fetch skill..."
cp -r "${SCRIPT_DIR}/skills/fetch" "${SKILLS_DIR}/fetch"

# Install Python dependencies
echo "[3/4] Installing Python dependencies..."
pip install requests beautifulsoup4 2>/dev/null || pip3 install requests beautifulsoup4 2>/dev/null || {
    echo "Warning: Could not install Python packages. Please run manually:"
    echo "  pip install requests beautifulsoup4"
}

# Append CLAUDE.md instructions
echo "[4/4] Configuring CLAUDE.md fallback rules..."
SNIPPET_FILE="${SCRIPT_DIR}/claude-md-snippet.md"

if [ ! -f "${CLAUDE_MD}" ]; then
    touch "${CLAUDE_MD}"
fi

if grep -q "Web Fallback Rules" "${CLAUDE_MD}" 2>/dev/null; then
    echo "  -> CLAUDE.md already contains fallback rules, skipping."
else
    echo "" >> "${CLAUDE_MD}"
    cat "${SNIPPET_FILE}" >> "${CLAUDE_MD}"
    echo "  -> Fallback rules appended to ${CLAUDE_MD}"
fi

echo ""
echo "=== Installation complete! ==="
echo ""
echo "Skills installed:"
echo "  - search: python ~/.claude/skills/search/scripts/search.py \"<query>\""
echo "  - fetch:  python ~/.claude/skills/fetch/scripts/fetch.py \"<url>\""
echo ""
echo "Restart Claude Code to activate the new skills."
