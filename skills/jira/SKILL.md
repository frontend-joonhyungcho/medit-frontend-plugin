---
name: jira
description: Jira 이슈를 조회하고 요약한다. 추가 지시가 있으면 해당 작업까지 수행한다.
disable-model-invocation: false
argument-hint: "<이슈번호> [자유 지시]"
allowed-tools: Bash Read Grep Glob Write Edit
---

## 출력 지침 (STRICT)
- 한국어로 사용
- **ONLY** print: 각 단계의 Output Block, AskUserQuestion
- **NEVER** print: 중간 과정 설명, 단계 전환 안내, 판단 근거, 상태 설명

## 입력 파싱
$ARGUMENTS에서 이슈번호와 자유 지시를 파싱한다.
- `/mdf:jira 12345` → 조회만
- `/mdf:jira 12345 figma대로 수정` → 조회 + 시안 기반 구현
- `/mdf:jira 12345 버그 수정` → 조회 + 버그 수정
- `/mdf:jira 12345 <자유 지시>` → 조회 + 지시에 따른 작업

## 작업 절차

### Step 1: Jira 이슈 조회

```bash
curl -s -u "$JIRA_EMAIL:$JIRA_TOKEN" \
  -H "Accept: application/json" \
  "https://meditcompany.atlassian.net/rest/api/3/issue/COL-{이슈번호}?fields=summary,description,status,issuetype,comment"
```

### Step 2: 요약 출력

**이슈:** COL-{이슈번호} — {제목}
**유형:** {issuetype}
**상태:** {status}
**요구사항:**
- {핵심 요구사항}

---

**자유 지시가 없으면 여기서 종료.**

---

### Step 3: 작업 계획 수립
이슈 내용 + 자유 지시를 바탕으로 필요한 단계만 조립한다:

- Figma 관련 지시: Figma MCP(`mcp__figma-remote-mcp__get_design_context`)로 시안 조회
- 코드 수정/버그: Grep/Glob으로 관련 파일 탐색
- 신규 컴포넌트: 디렉토리/파일 구조 설계
- 테스트: 관련 테스트 파일 탐색 또는 신규 작성

계획을 간결히 제시하고 사용자 승인을 받는다.

### Step 4: 실행
승인된 계획대로 코드 작업을 수행한다.

### Step 5: 요약

**이슈:** COL-{이슈번호} — {제목}
**수정 파일:** {파일 목록}
**QA 가이드라인:** {원인}이었는데, {수정 내용}하였습니다.

---

**여기서 종료. 브랜치 생성, 커밋, 푸시, PR 생성 등 git 작업은 절대 수행하지 않는다.**
