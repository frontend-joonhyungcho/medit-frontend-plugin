# dso-admin 프로젝트 규칙

## 환경

| 항목 | 값 |
|------|-----|
| 프레임워크 | React 18 |
| 빌드 도구 | Vite 7 |
| 언어 | TypeScript |
| 상태관리 | TanStack Query 5 |
| 스타일 | Tailwind CSS + MUI |
| 테스트 | Vitest |
| 패키지 매니저 | pnpm >= 10.19.0 (npm/yarn 사용 금지) |
| Node | >= 22.21.0 |

### 멀티테넌트

| 테넌트 | 환경변수 값 | 스크립트 예시 |
|--------|------------|--------------|
| 글로벌 | `global` | `pnpm dev` |
| 중국 | `china` | `pnpm cn-dev` |
| DSO | `dso` | `pnpm dso-dev` |
| Kaiser | `kaiser` | `pnpm kp-dev` |

## 폴더 구조

```
src/
├── core/
│   └── api/           # API 클라이언트 ($GET, $POST)
├── data/
│   └── api/           # 도메인별 API 함수
├── ui/
│   └── page/          # 페이지 컴포넌트
├── type/              # 타입 정의
├── util/              # 유틸리티
└── store/             # 상태 관리
```

## Path Alias

| alias | 경로 |
|-------|------|
| `@service/*` | 서비스 레이어 |
| `@store/*` | 상태 관리 |
| `@api/*` | API 함수 |
| `@data/*` | 데이터 레이어 |
| `@component/*` | 공용 컴포넌트 |

## API 클라이언트

제네릭 requester로 타입 안전한 API 호출:

```typescript
// GET
const users = await $GET<User[]>('/admin/users', { params })

// POST
const result = await $POST<CreateResult>('/admin/users', payload)
```

특징:
- 토큰 만료 시 자동 갱신 + 요청 큐잉 (platform-web과 동일 패턴)
- 응답 타입을 제네릭으로 지정

## MUI 테마

`light.ts`에서 MUI 테마를 커스터마이징한다. 레이아웃은 Tailwind, 복잡한 UI 컴포넌트(Table, Dialog 등)는 MUI를 사용한다.

## validate 유틸

체이닝 방식의 검증 유틸리티:

```typescript
const errors = validate(formData)
  .required('name', '이름을 입력하세요')
  .minLength('name', 2, '2자 이상 입력하세요')
  .email('email', '올바른 이메일을 입력하세요')
  .getErrors()
```

## Feature Flag

서버에서 플래그를 받아 조건부 렌더링한다.
