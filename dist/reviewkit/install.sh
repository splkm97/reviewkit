#!/bin/bash
#
# ReviewKit Installer
#
# Usage: ./install.sh [target-directory]
#        ./install.sh              # Install to current directory
#        ./install.sh /path/to/project
#
# This script installs ReviewKit commands and templates to your project.
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Get script directory (where install.sh is located)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Target directory (default: current directory)
TARGET_DIR="${1:-.}"

# Resolve to absolute path
TARGET_DIR="$(cd "$TARGET_DIR" 2>/dev/null && pwd)" || {
    echo -e "${RED}Error: Directory '$1' does not exist.${NC}"
    exit 1
}

echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}  ReviewKit Installer${NC}"
echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
echo ""
echo -e "Target directory: ${GREEN}$TARGET_DIR${NC}"
echo ""

# Check if target is a git repository
if ! git -C "$TARGET_DIR" rev-parse --git-dir > /dev/null 2>&1; then
    echo -e "${YELLOW}Warning: Target directory is not a Git repository.${NC}"
    echo -e "${YELLOW}ReviewKit requires Git for full functionality.${NC}"
    echo ""
    read -p "Continue anyway? (y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo -e "${RED}Installation cancelled.${NC}"
        exit 1
    fi
fi

# Create directories
echo -e "${BLUE}Creating directories...${NC}"
mkdir -p "$TARGET_DIR/.claude/commands"
mkdir -p "$TARGET_DIR/.reviewkit/templates"
mkdir -p "$TARGET_DIR/.reviewkit/scripts/bash"

# Copy command files
echo -e "${BLUE}Installing commands...${NC}"

# Check for existing commands and backup
for cmd in reviewkit.conventions.md reviewkit.review.md; do
    if [ -f "$TARGET_DIR/.claude/commands/$cmd" ]; then
        echo -e "  ${YELLOW}Backing up existing $cmd${NC}"
        cp "$TARGET_DIR/.claude/commands/$cmd" "$TARGET_DIR/.claude/commands/$cmd.bak"
    fi
done

cp "$SCRIPT_DIR/.claude/commands/reviewkit.conventions.md" "$TARGET_DIR/.claude/commands/"
cp "$SCRIPT_DIR/.claude/commands/reviewkit.review.md" "$TARGET_DIR/.claude/commands/"
echo -e "  ${GREEN}✓${NC} reviewkit.conventions.md"
echo -e "  ${GREEN}✓${NC} reviewkit.review.md"

# Copy templates
echo -e "${BLUE}Installing templates...${NC}"

for tpl in conventions-template.md review-template.md; do
    if [ -f "$TARGET_DIR/.reviewkit/templates/$tpl" ]; then
        echo -e "  ${YELLOW}Backing up existing $tpl${NC}"
        cp "$TARGET_DIR/.reviewkit/templates/$tpl" "$TARGET_DIR/.reviewkit/templates/$tpl.bak"
    fi
done

cp "$SCRIPT_DIR/.reviewkit/templates/conventions-template.md" "$TARGET_DIR/.reviewkit/templates/"
cp "$SCRIPT_DIR/.reviewkit/templates/review-template.md" "$TARGET_DIR/.reviewkit/templates/"
echo -e "  ${GREEN}✓${NC} conventions-template.md"
echo -e "  ${GREEN}✓${NC} review-template.md"

# Copy utility scripts
echo -e "${BLUE}Installing utility scripts...${NC}"
cp "$SCRIPT_DIR/.reviewkit/scripts/bash/detect-directories.sh" "$TARGET_DIR/.reviewkit/scripts/bash/"
chmod +x "$TARGET_DIR/.reviewkit/scripts/bash/detect-directories.sh"
echo -e "  ${GREEN}✓${NC} detect-directories.sh"

# Success message
echo ""
echo -e "${GREEN}═══════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}  Installation Complete!${NC}"
echo -e "${GREEN}═══════════════════════════════════════════════════════════${NC}"
echo ""
echo -e "Installed files:"
echo -e "  ${BLUE}.claude/commands/${NC}"
echo -e "    ├── reviewkit.conventions.md"
echo -e "    └── reviewkit.review.md"
echo -e "  ${BLUE}.reviewkit/${NC}"
echo -e "    ├── templates/"
echo -e "    │   ├── conventions-template.md"
echo -e "    │   └── review-template.md"
echo -e "    └── scripts/bash/"
echo -e "        └── detect-directories.sh"
echo ""
echo -e "${BLUE}Next steps:${NC}"
echo -e "  1. Open your project in Claude Code"
echo -e "  2. Run ${GREEN}/reviewkit.conventions${NC} to extract conventions"
echo -e "  3. Run ${GREEN}/reviewkit.review main${NC} to review against main branch"
echo ""
