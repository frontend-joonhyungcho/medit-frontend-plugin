# platform-web 프로젝트 규칙

## 환경

| 항목 | 값 |
|------|-----|
| 프레임워크 | Vue 3 |
| 빌드 도구 | Webpack 5 |
| 언어 | TypeScript |
| 상태관리 | Vuex 4 |
| 스타일 | SCSS |
| 테스트 | Jest |
| 패키지 매니저 | pnpm (npm/yarn 사용 금지) |
| Node | >= 20.13.0 |

### 의존 패키지

```
platform-web
├── @medit-frontend/renderer       (module-renderer)
└── @medit-frontend/design-system  (module-design-system)
```

`@medit-frontend`, `@medit-platform` 스코프는 GitHub Packages (NPM_TOKEN 필요).

### 멀티테넌트

| 테넌트 | 환경변수 값 | 스크립트 예시 |
|--------|------------|--------------|
| 글로벌 | `global` | `pnpm local`, `pnpm dev` |
| 중국 | `china` | `pnpm cn-local`, `pnpm cn-dev` |
| DSO | `dso` | `pnpm dso-local`, `pnpm dso-dev` |
| Kaiser | `kaiser` | `pnpm kp-local`, `pnpm kp-dev` |

## 폴더 구조

```
src/
├── features/          # 기능별 모듈 (도메인 단위)
├── components/
│   └── MeditLink/
│       └── Views/     # 라우트 뷰 컴포넌트
├── store/             # Vuex 모듈
├── composables/       # 공용 composable
├── plugins/           # Vue 플러그인 (API, i18n 등)
└── router/            # 라우트 정의
```

## Path Alias

| alias | 경로 |
|-------|------|
| `@/*` | `src/*` |
| `@layout` | 레이아웃 컴포넌트 |
| `design/*` | module-design-system 참조 |

## API 플러그인

전역 API 인스턴스 `$collabApi`를 통해 호출한다.

```typescript
// POST 요청
const result = await this.$collabApi.postJSON('/endpoint', payload)

// 라우트 기반 POST
const result = await this.$collabApi.postRouteJSON('routeName', payload)
```

특징:
- 토큰 만료 시 자동 갱신 + 요청 큐잉 (갱신 중 대기 후 재시도)
- 에러 핸들링은 플러그인 레벨에서 공통 처리

## 라우팅

lazy-loading으로 코드 분할한다:

```typescript
{
  path: '/orders',
  component: () => import('@/components/MeditLink/Views/OrderList.vue'),
}
```

## i18n

lazy-load + fallback 구조:

- 기본 언어 번들만 초기 로드
- 사용자 언어 변경 시 해당 번들 비동기 로드
- 번역 키 누락 시 fallback 언어(en) 표시

## Feature Flag / Privilege

기능 노출은 Feature Flag와 Privilege 시스템으로 제어한다:

- Feature Flag: 기능 자체의 활성/비활성 (서버에서 제어)
- Privilege: 사용자 권한에 따른 접근 제어

라우트 가드와 컴포넌트 양쪽에서 체크한다.
