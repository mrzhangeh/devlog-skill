#!/usr/bin/env bash
# 安装 devlog skill（macOS / Linux）
# 用法: ./install.sh
set -eu
SKILL_DIR="$(cd "$(dirname "$0")" && pwd)/devlog"

for target in "$HOME/.claude/skills/devlog" "$HOME/.config/opencode/skills/devlog"; do
  mkdir -p "$(dirname "$target")"
  cp "$SKILL_DIR/SKILL.md" "$target/SKILL.md"
  echo "OK  $target/SKILL.md"
done

echo "安装完成。重启 Claude Code / opencode 后生效。"
