#!/usr/bin/env bash
# 두들 비서실 배포 스크립트
# GitHub Pages가 바라보는 gh-pages 브랜치로 main을 밀어 넣습니다.
set -euo pipefail
cd "$(dirname "$0")"

git add -A
if ! git diff --cached --quiet; then
  git commit -m "${1:-두들 비서실 업데이트}"
fi
git push origin main
git push origin main:gh-pages
echo "푸시 완료 · 30~60초 뒤 https://gdoodlee.github.io/doodle-office/ 반영"
