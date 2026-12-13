#!/usr/bin/env bash
# 用法：./publish.sh <你的GitHub用户名>
set -e
USER="${1:?用法: ./publish.sh <GitHub用户名>}"
REPO="news-decoder-yuli"
URL="https://github.com/${USER}/${REPO}.git"

if git remote get-url origin >/dev/null 2>&1; then
  git remote set-url origin "$URL"
else
  git remote add origin "$URL"
fi

echo "→ 推送到 $URL"
git push -u origin main
echo "✓ 完成：https://github.com/${USER}/${REPO}"
