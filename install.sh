#!/bin/bash
#
# Engineering Journal Installer (Claude Code + Codex)
#
# Usage (one-liner):
#   bash <(curl -fsSL https://raw.githubusercontent.com/stussysenik/engineering-journal-universal/main/install.sh)
#
# Or after cloning:
#   ./install.sh
#

set -euo pipefail

echo ""
echo "╔════════════════════════════════════════════════════════════════╗"
echo "║                                                                ║"
echo "║           🚀 Engineering Journal Universal Installer           ║"
echo "║                                                                ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""

INSTALL_ROOT="$HOME/.engineering-journal"
PROJECT_NAME="engineering-journal-universal"
JOURNAL_DIR="$INSTALL_ROOT/$PROJECT_NAME"
REPO_URL="${ENGINEERING_JOURNAL_REPO_URL:-https://github.com/stussysenik/engineering-journal-universal.git}"

# Clone if running from curl (not already in repo)
if [ ! -f "./sync-universal-logs.py" ]; then
    mkdir -p "$INSTALL_ROOT"
    if [ ! -d "$JOURNAL_DIR/.git" ]; then
        echo "📦 Cloning $PROJECT_NAME..."
        git clone "$REPO_URL" "$JOURNAL_DIR"
    else
        echo "📦 Updating $PROJECT_NAME..."
        git -C "$JOURNAL_DIR" pull --ff-only || true
    fi
else
    JOURNAL_DIR="$(pwd)"
fi

echo ""

# 1. Install Claude slash command files (with path substitution)
echo "📝 Installing slash commands to ~/.claude/commands/..."
COMMANDS_DIR="$HOME/.claude/commands"
mkdir -p "$COMMANDS_DIR"

for cmd in "$JOURNAL_DIR/commands/"*.md; do
    if [ -f "$cmd" ]; then
        name=$(basename "$cmd" .md)
        target="$COMMANDS_DIR/$(basename "$cmd")"
        sed "s|__JOURNAL_DIR__|$JOURNAL_DIR|g" "$cmd" > "$target"
        echo "   ✓ /$name"
    fi
done

echo ""

# 2. Install Codex skill
SKILL_SRC="$JOURNAL_DIR/skills/engineering-journal"
CODEX_HOME_DIR="${CODEX_HOME:-$HOME/.codex}"
CODEX_SKILLS_DIR="$CODEX_HOME_DIR/skills"

if [ -d "$SKILL_SRC" ]; then
    echo "🧠 Installing Codex skill to $CODEX_SKILLS_DIR/..."
    mkdir -p "$CODEX_SKILLS_DIR"
    rm -rf "$CODEX_SKILLS_DIR/engineering-journal"
    cp -R "$SKILL_SRC" "$CODEX_SKILLS_DIR/engineering-journal"
    echo "   ✓ engineering-journal"
else
    echo "⚠️  Codex skill folder not found at $SKILL_SRC"
fi

echo ""

# 3. Sync native logs
echo "🔄 Syncing Claude + Codex activity logs..."
echo "   (Reads from ~/.claude/projects and ~/.codex/sessions)"
echo ""
python3 "$JOURNAL_DIR/sync-universal-logs.py" --reset

echo ""

# 4. Show stats
echo "📊 Current usage snapshot:"
python3 "$JOURNAL_DIR/sync-universal-logs.py" --stats

echo ""
echo "╔════════════════════════════════════════════════════════════════╗"
echo "║                   ✅ Installation Complete!                    ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""
echo "💡 Claude slash commands:"
echo "   /summary            Today's engineering journal"
echo "   /summary-quick      Compact quick-glance view"
echo "   /summary-range 7d   Last 7 days"
echo "   /summary-pick       Browse all available dates"
echo "   /stats              Token usage snapshot"
echo ""
echo "💡 Codex skill:"
echo '   Use $engineering-journal in Codex after restart'
echo ""
echo "🔄 To update logs anytime:"
echo "   python3 $JOURNAL_DIR/sync-universal-logs.py"
echo ""
