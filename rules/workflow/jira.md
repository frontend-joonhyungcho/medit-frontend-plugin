# Jira

## 접속 정보

- 프로젝트: **COL**
- URL 형식: `https://meditcompany.atlassian.net/browse/COL-{번호}`
- QA Guideline 필드: `customfield_10055`

## 환경변수

```bash
export JIRA_EMAIL="your-email@medit.com"
export JIRA_TOKEN="your-atlassian-api-token"
```

## 이슈 조회

`/jira {이슈번호}` 스킬을 사용하면 이슈 내용 파악 → 코드 탐색 → 수정 → 보고서 작성까지 자동으로 진행된다.

수동 조회가 필요한 경우:

```bash
curl -s -u "$JIRA_EMAIL:$JIRA_TOKEN" \
  -H "Accept: application/json" \
  "https://meditcompany.atlassian.net/rest/api/3/issue/COL-{번호}?fields=summary,description,status,issuetype,comment"
```

## 워크플로우

1. Jira 이슈 조회하여 요구사항 파악
2. 브랜치 생성: `standard/COL-{번호}_{키워드}`
3. 코드 수정
4. 커밋: `type(scope): COL-{번호} 설명`
5. PR 생성 (Draft)
6. QA Guideline 업데이트
