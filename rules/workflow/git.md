# Git 컨벤션 — 브랜치 / 커밋

## 브랜치 규칙

```
standard/COL-{이슈번호}_{핵심_키워드}
```

예시:
- `standard/COL-31039_orderbox_search_bug`
- `standard/COL-30989_mac_express_deeplink`

## 커밋 컨벤션

[Conventional Commits](https://www.conventionalcommits.org/) 스펙을 따른다.

형식:
```
type(scope): COL-XXXXX 설명
```

type 목록:

| type | 의미 |
|------|------|
| `feat` | 새 기능 추가 |
| `fix` | 버그 수정 |
| `refactor` | 기능 변경 없는 코드 개선 |
| `chore` | 빌드/설정/패키지 등 기타 작업 |
| `docs` | 문서 변경 |
| `style` | 코드 포맷/공백 등 동작에 영향 없는 변경 |
| `perf` | 성능 개선 |
| `test` | 테스트 추가/수정 |
| `build` | 빌드 시스템/외부 의존성 변경 |
| `ci` | CI 설정 변경 |
| `revert` | 이전 커밋 되돌리기 |

예시:
- `feat(express): COL-30989 Mac 버전 M-Express Deep Link 대응`
- `fix(orderbox): COL-31039 오더박스 검색 버그 수정`
- `refactor(order): COL-30889 오더 메시지 박스 리뷰 반영`
- `chore(mds): MDS Update`

규칙:
- scope는 작업 대상 기능/컴포넌트명 (camelCase)
- Jira 이슈 번호가 있으면 subject 앞에 포함, 없으면 생략
- PR 머지 시 GitHub이 `(#PR번호)` 를 자동으로 붙이므로 직접 쓰지 않음
