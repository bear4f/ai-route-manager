#!/usr/bin/env bash
set -euo pipefail

REPO="${AI_ROUTE_MANAGER_REPO:-bear4f/ai-route-manager}"
BRANCH="${AI_ROUTE_MANAGER_BRANCH:-main}"
INSTALL_PATH="${INSTALL_PATH:-/usr/local/bin/ai}"

if [ "$(id -u)" -ne 0 ]; then
  echo "请使用 root 运行：sudo bash install.sh"
  exit 1
fi

tmp="$(mktemp)"
cleanup() {
  rm -f "$tmp"
}
trap cleanup EXIT

if [ -f "./ai" ]; then
  install -m 755 ./ai "$INSTALL_PATH"
else
  if command -v curl >/dev/null 2>&1; then
    curl -fsSL "https://raw.githubusercontent.com/${REPO}/${BRANCH}/ai" -o "$tmp"
  elif command -v wget >/dev/null 2>&1; then
    wget -qO "$tmp" "https://raw.githubusercontent.com/${REPO}/${BRANCH}/ai"
  else
    echo "错误：未找到 curl 或 wget，无法下载安装脚本。"
    exit 1
  fi

  install -m 755 "$tmp" "$INSTALL_PATH"
fi

echo "安装完成：$INSTALL_PATH"
echo "现在可以直接输入：ai"
