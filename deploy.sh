#!/usr/bin/env bash
# 펌킨 비서실 배포 스크립트
# 저장소가 이미 존재할 때만 동작한다 (GitHub App 연결 권한으로는 저장소 생성이 불가).
# 사용: ./deploy.sh [저장소이름]   기본값 jkannabel-hash.github.io
set -euo pipefail
cd "$(dirname "$0")"

REPO="${1:-jkannabel-hash.github.io}"
OWNER="jkannabel-hash"

echo "== 저장소 확인: ${OWNER}/${REPO} =="
gh api "repos/${OWNER}/${REPO}" --jq '.full_name + " | private=" + (.private|tostring)' || {
  echo "!! 저장소가 없습니다. github.com/new 에서 ${REPO} 저장소를 먼저 만들어 주세요." >&2
  exit 2
}

git remote remove origin 2>/dev/null || true
git remote add origin "https://github.com/${OWNER}/${REPO}.git"
git push -u origin main

echo "== Pages 상태 =="
gh api "repos/${OWNER}/${REPO}/pages" --jq '{status,html_url,source}' || true
