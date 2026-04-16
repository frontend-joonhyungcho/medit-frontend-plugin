---
name: github-pipeline
description: 현재 변경점에 대해 Branch 생성, Commit, Push, PR 생성하는 Pipeline
model: claude-opus-4-6
disable-model-invocation: false
argument-hint: "[jira-issue-number|changes-description|base-branch]"
allowed-tools: Read Bash Grep
---

## 출력 지침 (STRICT)
- 한국어로 사용
- **ONLY** print: 각 단계에 정의된 Output Block, AskUserQuestion
- **NEVER** print: 중간 과정 설명, 단계 전환 안내, 판단 근거, 상태 설명, "~하겠습니다", "~확인합니다" 등의 안내 문구
- tool call 사이에 텍스트 출력 금지 — Output Block과 AskUserQuestion만 사용자에게 노출
- recursive 실행 시에도 동일 규칙 적용

## 컨벤션 로드
아래 파일을 읽고 브랜치/커밋/PR 컨벤션을 숙지하세요:
- ${CLAUDE_PLUGIN_ROOT}/rules/workflow/git.md
- ${CLAUDE_PLUGIN_ROOT}/rules/workflow/pr.md

## Context
- Working Tree 상태:
!`git status --short`

- 현재 체크아웃된 브랜치:
!`git branch --show-current 2>/dev/null || echo "(detached HEAD)"`

- 부모 브랜치 후보:
!`bash "${CLAUDE_SKILL_DIR}/parents.sh"`

## 작업 절차

### 1. Detect parent branch
Context의 Working Tree 상태와 부모 브랜치 후보를 기반으로 판단:

**Clean**:
이미 브랜치와 커밋이 생성된 상태
target branch: 현재 체크아웃된 브랜치 → Step 2 생략
parent branch: 부모 브랜치 후보 목록에서 판단

**Dirty**:
아직 변경점에 대한 브랜치와 커밋이 생성되지 않은 상태.
현재 브랜치를 parent branch로 사용

---

parent branch가 remote에 존재하는지 확인:
- remote에 없으면: 사용자에게 세 가지 선택지를 제시
  1. **Push**: 이 브랜치를 remote에 먼저 push만 한 후 진행
  2. **Create PR Recursively**:
    - `/mdf:github-pipeline {parent_branch}`
    - parent branch의 부모 브랜치를 탐색할 때에는 반드시 **부모 브랜치 후보**에서만 탐색할 것
  3. **Ignore**: 이 브랜치를 무시하고 그 다음 부모 브랜치를 base로 사용

### 2. Create target branch
이슈 번호에 해당하는 branch가 있는지 확인:
- 이미 branch가 존재하면 체크아웃
- branch가 없으면 parent branch에 기반하여 branch 생성
  - 브랜치명은 git.md의 브랜치 규칙을 따를 것

Output:

**{부모 브랜치} < {생성된/체크아웃된 타겟 브랜치}**

### 3. Review Changes
변경점을 사용자에게 확인 요청
target branch가 도입한 변경점만 출력 (base branch 쪽의 역방향 diff 제외):
`git diff $(git merge-base {parent_branch} {target_branch}) {target_branch}`

Output:
**변경점 요약:**
{changes summary}

**변경점**
{diff changes}

### 4. Stage & Commit
On clean working tree:
- HEAD 커밋을 포함하는 PR이 이미 존재하는지 확인
  - PR이 존재하면: 해당 PR URL을 안내하고 종료
  - PR이 없으면: 이 단계를 생략하고 5단계로 진행 (HEAD 커밋 기준으로 PR 생성)

Else:
- 변경점을 분석하여 논리적으로 분리 가능한 단위가 있으면 여러 커밋으로 나누어 생성
  - e.g. 리팩토링 + 기능 추가, 스타일 변경 + 버그 수정 등은 별도 커밋 분리
  - 분리가 불필요하면 단일 커밋으로 생성
- 커밋 메시지는 git.md의 커밋 컨벤션을 따를 것

Output:
**Commit(s):**
{commit message 1}
{commit message 2}

### 5. Push & Create Draft PR
PR base: Step 1에서 감지된 parent branch (remote 존재 여부는 Step 1에서 이미 확인 완료)

PR 제목/본문은 pr.md의 컨벤션을 따를 것:
- 제목: 커밋 메시지와 동일
- 본문: `${CLAUDE_SKILL_DIR}/PULL_REQUEST_TEMPLATE.md`를 기반으로, pr.md의 type별 본문 형식에 맞게 작성
- 스크린샷 섹션: 어떤 스크린샷을 찍어야 하는지 명시. 불필요하면 섹션 제거
- Draft PR로 생성

### 6. Report
- Recursive 실행 시: 각 단계에서는 Report를 출력하지 않고, 최상위 호출의 Report에서 모든 PR을 한번에 목록으로 출력
- 단일 실행 시: 해당 PR만 출력

Output:
- [{PR1 Title} #{PR number}]({PR URL}) (`{base branch} < {target branch}`)
- [{PR2 Title} #{PR number}]({PR URL}) (`{base branch} < {target branch}`)
