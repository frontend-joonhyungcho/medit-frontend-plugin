---
name: jira
description: Jira 이슈를 조회하고 요약한다. fix 인수 추가 시 코드 수정까지 진행한다.
disable-model-invocation: false
argument-hint: "<이슈번호> [fix]"
allowed-tools: Bash Read Grep Glob Write Edit
---

## 출력 지침 (STRICT)
- 한국어로 사용
- **ONLY** print: 각 단계에 정의된 Output Block, AskUserQuestion
- **NEVER** print: 중간 과정 설명, 단계 전환 안내, 판단 근거, 상태 설명

## 입력 파싱
$ARGUMENTS에서 이슈번호와 fix 여부를 파싱한다.
- `/mdf:jira 12345` → 이슈번호: 12345, mode: 조회
- `/mdf:jira 12345 fix` → 이슈번호: 12345, mode: 수정

## 작업 절차

### Step 1: Jira 이슈 조회

```bash
curl -s -u "$JIRA_EMAIL:$JIRA_TOKEN" \
  -H "Accept: application/json" \
  "https://meditcompany.atlassian.net/rest/api/3/issue/COL-{이슈번호}?fields=summary,description,status,issuetype,comment"
```

### Step 2: 요약 출력

**이슈:** COL-{이슈번호} — {이슈 제목}
**유형:** {버그/기능/개선}
**상태:** {현재 상태}
**요구사항:**
- {핵심 요구사항 1}
- {핵심 요구사항 2}

---

**fix 인수가 없으면 여기서 종료.**

---

### Step 3: 관련 코드 탐색
이슈 내용을 바탕으로 관련 파일을 탐색한다:
- 컴포넌트명, 키워드 기반으로 Grep/Glob 검색
- 수정이 필요한 파일 목록을 제시하고 이유를 설명한다

### Step 4: 코드 수정
- 수정 방안을 설명하고 사용자 확인을 요청한다
- 확인 후 코드를 수정한다

### Step 5: 변경 근거 보고서
코드 수정이 완료되면 .claude/reports/COL-{이슈번호}.md 파일을 생성한다:

# COL-{이슈번호} 변경 근거 보고서

## 이슈 정보
- 제목, 유형, 상태, Jira 링크

## 문제 분석
- 근본 원인을 상세히 설명

## 수정 내역 (파일별)
각 파일마다:
1. 변경 내용: 무엇을 변경했는지
2. 변경 근거: 왜 이렇게 수정해야 하는지
3. 영향 범위: 다른 부분에 미치는 영향

## 테스트 가이드
- 수정사항 검증을 위한 확인 항목

## 주의사항
- 리뷰어가 확인해야 할 부분

### Step 6: 요약

**이슈:** COL-{이슈번호} — {이슈 제목}
**유형:** {버그/기능/개선}
**수정 파일:** 각 파일 경로와 변경 내용
**보고서:** .claude/reports/COL-{이슈번호}.md
