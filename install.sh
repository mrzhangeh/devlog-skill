#!/usr/bin/env bash
# Install devlog skill (macOS / Linux)
# Usage:
#   ./install.sh                  # Install to ~/.agents/skills and detected tool dirs
#   ./install.sh --all            # Install to all supported user-level skill dirs
#   ./install.sh --project <dir>  # Install to <dir>/.agents/skills/devlog
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SKILL_FILE="$SCRIPT_DIR/devlog/SKILL.md"

install_to() {
  local target="$1"
  mkdir -p "$target"
  cp "$SKILL_FILE" "$target/SKILL.md"
  echo "OK  $target/SKILL.md"
}

if [[ "${1:-}" == "--project" ]]; then
  if [[ -z "${2:-}" ]]; then
    echo "Usage: ./install.sh --project <project-dir>" >&2
    exit 1
  fi
  install_to "$2/.agents/skills/devlog"
  echo "Done. Project-level devlog skill installed."
  exit 0
fi

INSTALL_ALL=false
if [[ "${1:-}" == "--all" ]]; then
  INSTALL_ALL=true
fi

# Always install to standard shared Agent Skills directory
install_to "$HOME/.agents/skills/devlog"

# Tool-specific directories: install if parent config exists, or when --all is set
TOOL_CONFIGS=(
  "$HOME/.claude:$HOME/.claude/skills/devlog"
  "$HOME/.config/opencode:$HOME/.config/opencode/skills/devlog"
  "$HOME/.gemini/config:$HOME/.gemini/config/skills/devlog"
  "$HOME/.zcode:$HOME/.zcode/skills/devlog"
)

matched=0
for entry in "${TOOL_CONFIGS[@]}"; do
  parent="${entry%%:*}"
  target="${entry#*:}"
  if [[ "$INSTALL_ALL" == true || -d "$parent" ]]; then
    install_to "$target"
    matched=$((matched + 1))
  fi
done

if [[ "$matched" -eq 0 ]]; then
  install_to "$HOME/.claude/skills/devlog"
  install_to "$HOME/.config/opencode/skills/devlog"
fi

echo "Done. Restart your AI coding client to pick up the updated skill."
