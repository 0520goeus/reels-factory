#!/usr/bin/env bash
# 잠긴 엔진(factory.bin)을 열쇠(KIT_KEY)로 푼다.
set -e
if [ -z "$KIT_KEY" ]; then echo "::error::KIT_KEY 가 없습니다. 저장소 Settings → Secrets and variables → Actions 에 안내서의 열쇠를 넣어 주세요."; exit 1; fi
KIT_KEY="$(printf '%s' "$KIT_KEY" | tr -d '[:space:]')"; export KIT_KEY
openssl enc -d -aes-256-cbc -pbkdf2 -iter 200000 -in factory.bin -out "${RUNNER_TEMP:-/tmp}/f.tar.xz" -pass env:KIT_KEY 2>/dev/null || { echo "::error::KIT_KEY 가 맞지 않습니다. 안내서의 열쇠를 그대로 복사해 다시 넣어 주세요."; exit 1; }
tar xJf "${RUNNER_TEMP:-/tmp}/f.tar.xz" -C . && [ -f topics.txt ] || cp planner/topics.txt topics.txt
echo "엔진 준비 완료"
