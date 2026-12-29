#!/usr/bin/env bash
# 바뀐 기록(state, README)을 저장소에 남긴다. 동시에 다른 저장이 있었으면 합쳐서 다시 시도.
set -e
git config user.name "reels-factory"
git config user.email "reels-factory@users.noreply.github.com"
git add state README.md topics.txt
git diff --cached --quiet && { echo "바뀐 기록 없음"; exit 0; }
git commit -qm "$1"
for i in 1 2 3 4; do
  git push -q origin HEAD:main && exit 0
  sleep $((i * 4)); git pull -q --rebase -X theirs origin main
done
echo "기록 저장 실패"; exit 1
