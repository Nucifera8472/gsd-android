#!/usr/bin/env bash
# GSD Android — Shell Installer for Claude Code
# No npx/npm required. Copies GSD files to target Claude config directory.
#
# Usage:
#   ./install.sh                    # Install globally (~/.claude)
#   ./install.sh --local            # Install to current project (.claude)
#   ./install.sh --dir /path/to/.claude  # Install to custom directory
#   ./install.sh --uninstall        # Remove GSD files from target directory
#
# The installer is Claude Code-only. For other runtimes (OpenCode, Gemini, Codex)
# use the Node.js installer: node bin/install.js

set -euo pipefail

# ── Colours ────────────────────────────────────────────────────────────────
CYAN='\033[0;36m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
DIM='\033[2m'
RESET='\033[0m'

# ── Script location (source of truth for GSD files) ────────────────────────
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# ── Parse arguments ─────────────────────────────────────────────────────────
MODE="global"       # global | local | custom
UNINSTALL=false
CUSTOM_DIR=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --local|-l)  MODE="local";  shift ;;
    --global|-g) MODE="global"; shift ;;
    --dir|-d)    MODE="custom"; CUSTOM_DIR="$2"; shift 2 ;;
    --uninstall|-u) UNINSTALL=true; shift ;;
    --help|-h)
      echo "Usage: ./install.sh [--global|--local|--dir <path>] [--uninstall]"
      echo ""
      echo "  --global, -g        Install to ~/.claude (default)"
      echo "  --local,  -l        Install to .claude in current directory"
      echo "  --dir,    -d PATH   Install to custom directory"
      echo "  --uninstall, -u     Remove GSD files from target directory"
      exit 0
      ;;
    *) echo -e "${RED}Unknown argument: $1${RESET}"; exit 1 ;;
  esac
done

# ── Resolve target directory ────────────────────────────────────────────────
if [[ "$MODE" == "global" ]]; then
  TARGET_DIR="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
elif [[ "$MODE" == "local" ]]; then
  TARGET_DIR="$(pwd)/.claude"
else
  TARGET_DIR="$CUSTOM_DIR"
fi

echo -e "${CYAN}GSD Android Installer${RESET}"
echo -e "${DIM}Source: $SCRIPT_DIR${RESET}"
echo -e "${DIM}Target: $TARGET_DIR${RESET}"
echo ""

# ── Uninstall ───────────────────────────────────────────────────────────────
if [[ "$UNINSTALL" == true ]]; then
  echo -e "${YELLOW}Uninstalling GSD from $TARGET_DIR...${RESET}"

  removed=0

  if [[ -d "$TARGET_DIR/commands/gsd" ]]; then
    rm -rf "$TARGET_DIR/commands/gsd"
    echo -e "  ${GREEN}✓${RESET} Removed commands/gsd/"
    ((removed++)) || true
  fi

  for agent in "$TARGET_DIR/agents/gsd-"*.md; do
    [[ -f "$agent" ]] || continue
    rm -f "$agent"
    echo -e "  ${GREEN}✓${RESET} Removed agents/$(basename "$agent")"
    ((removed++)) || true
  done

  for hook in gsd-context-monitor.js gsd-statusline.js gsd-check-update.js; do
    if [[ -f "$TARGET_DIR/hooks/$hook" ]]; then
      rm -f "$TARGET_DIR/hooks/$hook"
      echo -e "  ${GREEN}✓${RESET} Removed hooks/$hook"
      ((removed++)) || true
    fi
  done

  # Remove get-shit-done directory symlink/copy
  if [[ -d "$TARGET_DIR/get-shit-done" ]]; then
    rm -rf "$TARGET_DIR/get-shit-done"
    echo -e "  ${GREEN}✓${RESET} Removed get-shit-done/"
    ((removed++)) || true
  fi

  if [[ $removed -eq 0 ]]; then
    echo -e "${YELLOW}No GSD files found in $TARGET_DIR${RESET}"
  else
    echo ""
    echo -e "${GREEN}GSD uninstalled ($removed items removed).${RESET}"
  fi
  exit 0
fi

# ── Create directories ──────────────────────────────────────────────────────
mkdir -p "$TARGET_DIR/commands/gsd"
mkdir -p "$TARGET_DIR/agents"
mkdir -p "$TARGET_DIR/hooks"
mkdir -p "$TARGET_DIR/get-shit-done"

# ── Copy commands ───────────────────────────────────────────────────────────
echo -e "${CYAN}Installing commands...${RESET}"
cmd_count=0
for f in "$SCRIPT_DIR/commands/gsd/"*.md; do
  [[ -f "$f" ]] || continue
  cp "$f" "$TARGET_DIR/commands/gsd/"
  ((cmd_count++)) || true
done
echo -e "  ${GREEN}✓${RESET} $cmd_count command files → commands/gsd/"

# ── Copy agents ─────────────────────────────────────────────────────────────
echo -e "${CYAN}Installing agents...${RESET}"
agent_count=0
for f in "$SCRIPT_DIR/agents/gsd-"*.md; do
  [[ -f "$f" ]] || continue
  cp "$f" "$TARGET_DIR/agents/"
  ((agent_count++)) || true
done
echo -e "  ${GREEN}✓${RESET} $agent_count agent files → agents/"

# ── Copy hooks (Node.js utilities — still work without npm install) ──────────
echo -e "${CYAN}Installing hooks...${RESET}"
hook_count=0
for hook in gsd-context-monitor.js gsd-statusline.js gsd-check-update.js; do
  if [[ -f "$SCRIPT_DIR/hooks/$hook" ]]; then
    cp "$SCRIPT_DIR/hooks/$hook" "$TARGET_DIR/hooks/"
    ((hook_count++)) || true
  fi
done
echo -e "  ${GREEN}✓${RESET} $hook_count hook files → hooks/"

# ── Copy GSD runtime files (templates, workflows, references, bin) ──────────
echo -e "${CYAN}Installing GSD runtime...${RESET}"
cp -r "$SCRIPT_DIR/get-shit-done/." "$TARGET_DIR/get-shit-done/"
echo -e "  ${GREEN}✓${RESET} get-shit-done/ (templates, workflows, references)"

# Copy gsd-tools binary
if [[ -f "$SCRIPT_DIR/bin/gsd-tools.cjs" ]]; then
  mkdir -p "$TARGET_DIR/get-shit-done/bin"
  cp "$SCRIPT_DIR/bin/gsd-tools.cjs" "$TARGET_DIR/get-shit-done/bin/"
  echo -e "  ${GREEN}✓${RESET} bin/gsd-tools.cjs"
fi

# ── Configure hooks in settings.json ────────────────────────────────────────
SETTINGS_FILE="$TARGET_DIR/settings.json"

if [[ ! -f "$SETTINGS_FILE" ]]; then
  cat > "$SETTINGS_FILE" <<'SETTINGS_EOF'
{
  "hooks": {}
}
SETTINGS_EOF
  echo -e "  ${GREEN}✓${RESET} Created settings.json"
fi

echo ""
echo -e "${GREEN}GSD Android installed successfully!${RESET}"
echo ""
echo -e "${CYAN}Next steps:${RESET}"
echo -e "  1. Open an Android project in Claude Code"
echo -e "  2. Run ${CYAN}/gsd:new-project${RESET} to start a new project"
echo -e "     OR ${CYAN}/gsd:map-codebase${RESET} to map an existing project"
echo ""
echo -e "${DIM}Hooks (context monitor, statusline) require Node.js.${RESET}"
echo -e "${DIM}Configure in $SETTINGS_FILE if desired.${RESET}"
