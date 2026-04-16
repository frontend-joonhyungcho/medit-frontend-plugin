#!/bin/bash
# 현재 브랜치의 부모 브랜치 후보를 탐색하는 스크립트
# Usage: parents.sh [branch_name]

BRANCH="${1:-$(git branch --show-current)}"

if [ -z "$BRANCH" ]; then
  echo "(detached HEAD)"
  exit 0
fi

# prefix 추출: 마지막 / 이전까지 (e.g. standard/catalog/fix → standard/catalog)
PREFIX="${BRANCH%/*}"

if [ "$PREFIX" = "$BRANCH" ]; then
  echo "(no parent prefix found)"
  exit 0
fi

# 1depth 상위 prefix (e.g. standard/catalog → standard)
PARENT_PREFIX="${PREFIX%/*}"

CANDIDATES=""

# 같은 prefix를 가진 브랜치 목록 (자기 자신 제외)
CANDIDATES=$(git branch --list "${PREFIX}/*" | sed 's/^[* ]*//')

# prefix 자체도 브랜치인지 확인
if git show-ref --verify --quiet "refs/heads/${PREFIX}"; then
  CANDIDATES="${PREFIX}"$'\n'"${CANDIDATES}"
fi

# 1depth 상위: 상위 prefix 자체 + 상위 prefix 직속 브랜치 (하위 제외)
if [ "$PARENT_PREFIX" != "$PREFIX" ]; then
  if git show-ref --verify --quiet "refs/heads/${PARENT_PREFIX}"; then
    CANDIDATES="${CANDIDATES}"$'\n'"${PARENT_PREFIX}"
  fi
  # 상위 prefix 직속 브랜치 중 depth가 같은 것만
  PARENT_DIRECT=$(git branch --list "${PARENT_PREFIX}/*" | sed 's/^[* ]*//' | while IFS= read -r b; do
    REST="${b#${PARENT_PREFIX}/}"
    if [[ "$REST" != */* ]]; then
      echo "$b"
    fi
  done)
  if [ -n "$PARENT_DIRECT" ]; then
    CANDIDATES="${CANDIDATES}"$'\n'"${PARENT_DIRECT}"
  fi
fi

# 중복 및 빈 줄 제거
CANDIDATES=$(echo "$CANDIDATES" | sort -u | sed '/^$/d')

if [ -z "$CANDIDATES" ]; then
  echo "(no candidates found)"
  exit 0
fi

# 각 후보와의 거리 계산 (후보..현재 커밋 수)
while IFS= read -r candidate; do
  [ -z "$candidate" ] && continue
  AHEAD=$(git rev-list --count "${candidate}..${BRANCH}" 2>/dev/null)
  BEHIND=$(git rev-list --count "${BRANCH}..${candidate}" 2>/dev/null)
  if [ -n "$AHEAD" ]; then
    echo "  ${candidate}  (ahead: ${AHEAD}, behind: ${BEHIND})"
  fi
done <<< "$CANDIDATES" | sort -t: -k2 -n | head -10
