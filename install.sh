#!/usr/bin/env bash
# Orbit v2 Installer
# Installs rules, skills, and knowledge base to ~/.claude/
#
# Usage: ./install.sh [--uninstall]

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="$HOME/.claude"

GREEN='\033[0;32m' RED='\033[0;31m' YELLOW='\033[1;33m' NC='\033[0m'

info()  { echo -e "${GREEN}[+]${NC} $1"; }
warn()  { echo -e "${YELLOW}[!]${NC} $1"; }
error() { echo -e "${RED}[x]${NC} $1"; }

# Uninstall mode
if [[ "${1:-}" == "--uninstall" ]]; then
    echo "Uninstalling Orbit v2..."
    for rule in 10 11 12 13 14; do
        rm -f "$CLAUDE_DIR/rules/${rule}-"*.md && info "Removed rule $rule"
    done
    for skill in orbit audit verify research simulate deploy qa; do
        rm -rf "$CLAUDE_DIR/skills/$skill" && info "Removed /$skill skill"
    done
    rm -rf "$CLAUDE_DIR/orbit" && info "Removed orbit knowledge base"
    echo -e "\n${GREEN}Orbit v2 uninstalled.${NC} Forge (00-04) and Cortex (20-24) untouched."
    exit 0
fi

echo "Installing Orbit v2..."
echo "══════════════════════"

# Verify prerequisites
[[ ! -d "$CLAUDE_DIR" ]] && error "~/.claude/ not found. Is Claude Code installed?" && exit 1

# Create directories
mkdir -p "$CLAUDE_DIR/rules"
mkdir -p "$CLAUDE_DIR/orbit/agents"
mkdir -p "$CLAUDE_DIR/orbit/memory"
mkdir -p "$CLAUDE_DIR/orbit/knowledge"
mkdir -p "$CLAUDE_DIR/orbit/templates"
mkdir -p "$CLAUDE_DIR/orbit/lib"

# Install rules (10-14)
info "Installing rules..."
for rule in "$SCRIPT_DIR"/rules/*.md; do
    filename=$(basename "$rule")
    cp "$rule" "$CLAUDE_DIR/rules/$filename"
    info "  $filename"
done

# Install skills
info "Installing skills..."
for skill_dir in "$SCRIPT_DIR"/skills/*/; do
    skill_name=$(basename "$skill_dir")
    mkdir -p "$CLAUDE_DIR/skills/$skill_name"
    cp "$skill_dir/SKILL.md" "$CLAUDE_DIR/skills/$skill_name/SKILL.md"
    info "  /$skill_name"
done

# Install agents
info "Installing agents..."
for agent in "$SCRIPT_DIR"/orbit/agents/*.md; do
    filename=$(basename "$agent")
    cp "$agent" "$CLAUDE_DIR/orbit/agents/$filename"
    info "  $filename"
done

# Install knowledge base
info "Installing knowledge base..."
for kb in "$SCRIPT_DIR"/orbit/knowledge/*.json; do
    filename=$(basename "$kb")
    cp "$kb" "$CLAUDE_DIR/orbit/knowledge/$filename"
    info "  $filename"
done

# Install stack config
cp "$SCRIPT_DIR/orbit/stack-config.json" "$CLAUDE_DIR/orbit/stack-config.json"
info "  stack-config.json"

# Install templates
info "Installing templates..."
cp -r "$SCRIPT_DIR"/orbit/templates/* "$CLAUDE_DIR/orbit/templates/" 2>/dev/null || true
info "  templates copied"

# Install lib scripts
info "Installing lib scripts..."
for script in "$SCRIPT_DIR"/lib/*.sh; do
    filename=$(basename "$script")
    cp "$script" "$CLAUDE_DIR/orbit/lib/$filename"
    chmod +x "$CLAUDE_DIR/orbit/lib/$filename"
    info "  $filename"
done

# Install memory (don't overwrite existing)
info "Installing memory..."
for memfile in decisions.md patterns.md errors.md; do
    if [[ -f "$CLAUDE_DIR/orbit/memory/$memfile" ]]; then
        warn "  memory/$memfile exists, skipping (preserving data)"
    else
        cp "$SCRIPT_DIR/orbit/memory/$memfile" "$CLAUDE_DIR/orbit/memory/$memfile"
        info "  memory/$memfile"
    fi
done

# Verification
echo ""
echo "Verification"
echo "────────────"

RULES_COUNT=$(ls "$CLAUDE_DIR"/rules/1[0-4]*.md 2>/dev/null | wc -l)
[[ "$RULES_COUNT" -eq 5 ]] && info "Rules: $RULES_COUNT/5 installed" || error "Rules: $RULES_COUNT/5 (expected 5)"

SKILLS_COUNT=0
for skill in orbit audit verify research simulate deploy qa; do
    [[ -f "$CLAUDE_DIR/skills/$skill/SKILL.md" ]] && SKILLS_COUNT=$((SKILLS_COUNT + 1))
done
[[ "$SKILLS_COUNT" -eq 7 ]] && info "Skills: $SKILLS_COUNT/7 installed" || error "Skills: $SKILLS_COUNT/7 (expected 7)"

[[ -f "$CLAUDE_DIR/orbit/stack-config.json" ]] && info "Stack config: present" || error "Stack config: missing"
[[ -d "$CLAUDE_DIR/orbit/knowledge" ]] && info "Knowledge: present" || error "Knowledge: missing"
[[ -d "$CLAUDE_DIR/orbit/memory" ]] && info "Memory: initialized" || error "Memory: missing"

echo ""
echo -e "${GREEN}Orbit v2 installed successfully.${NC}"
echo ""
echo "Rules 10-14 will load automatically in every Claude Code session."
echo "Skills: /orbit, /audit, /verify, /research, /simulate, /deploy, /qa"
echo ""
echo "Other toolkits untouched:"
echo "  Forge (00-04)"
echo "  Cortex (20-24)"
