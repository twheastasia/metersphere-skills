#!/bin/bash
set -e

# 检测目标平台
detect_platform() {
  if [ -n "$SKILL_PLATFORM" ]; then
    echo "$SKILL_PLATFORM"
    return
  fi

  # 检查当前目录结构
  if [ -d ".opencode/skills" ]; then
    echo "opencode"
  elif [ -d ".openclaw/workspace/skills" ]; then
    echo "openclaw"
  elif [ -d "skills" ]; then
    # 默认检测 opencode
    echo "opencode"
  else
    echo "opencode"
  fi
}

PLATFORM=$(detect_platform)
SRC_DIR="$(cd "$(dirname "$0")" && pwd)"

if [ "$PLATFORM" = "opencode" ]; then
  # OpenCode 安装路径
  TARGET_DIR="$HOME/.config/opencode/skills/metersphere"
  echo "📦 安装 MeterSphere Skill 到 OpenCode..."
elif [ "$PLATFORM" = "openclaw" ]; then
  # OpenClaw 安装路径
  TARGET_DIR="$HOME/.openclaw/workspace/skills/metersphere"
  echo "📦 安装 MeterSphere Skill 到 OpenClaw..."
else
  echo "❌ 不支持的平台: $PLATFORM"
  exit 1
fi

mkdir -p "$(dirname "$TARGET_DIR")"
rm -rf "$TARGET_DIR"

# 统一从 .opencode/skills/metersphere 复制（OpenClaw 和 OpenCode 使用相同的技能文件）
cp -R "$SRC_DIR/.opencode/skills/metersphere" "$TARGET_DIR"

echo "✅ 已安装到: $TARGET_DIR"
echo "📝 下一步: 复制 .env.example 到 $TARGET_DIR/.env 并填写 MeterSphere 地址、认证信息和实际接口路径。"
echo ""
echo "   cp $TARGET_DIR/.env.example $TARGET_DIR/.env"
echo "   vim $TARGET_DIR/.env"
