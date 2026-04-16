# module-renderer 프로젝트 규칙

## 환경

| 항목 | 값 |
|------|-----|
| 프레임워크 | Vue 3 + React 18 (듀얼 엔트리) |
| 빌드 도구 | Webpack 5 |
| 언어 | JS / TypeScript |
| 상태관리 | Vuex 4 |
| 스타일 | SCSS |
| 테스트 | Jest |
| 3D 엔진 | Babylon.js 7 |
| 패키지 매니저 | pnpm (npm/yarn 사용 금지) |
| Node | >= 20.13.0 |
| 패키지명 | `@medit-frontend/renderer` |

### 의존 관계

```
module-renderer
└── @medit-frontend/design-system 사용
    (자체 번들에 미포함 — platform-web에 설치된 인스턴스 공유)
```

## 듀얼 엔트리포인트

| 엔트리 | 프레임워크 | 용도 |
|--------|-----------|------|
| `index.js` | Vue plugin | platform-web에서 사용 |
| `index.module.js` | React factory | 외부 React 앱에서 사용 |

## 폴더 구조

```
src/
├── components/        # Vue 컴포넌트
├── react/
│   └── CanvasConnector.jsx  # React 캔버스 진입점
├── connectors/
│   └── nitroRenderConnector  # Babylon.js 통합
├── loaders/           # 데이터 로딩
└── events/            # 이벤트 버스
```

## Path Alias

| alias | 경로 |
|-------|------|
| `renderer/*` | `src/*` |

## 이벤트 버스

컴포넌트 간 통신에 `mitt`을 사용한다:

```typescript
import mitt from 'mitt'

type Events = {
  'model:loaded': { id: string }
  'view:reset': void
}

const emitter = mitt<Events>()

// 발행
emitter.emit('model:loaded', { id: '123' })

// 구독
emitter.on('model:loaded', (payload) => { ... })
```

## 데이터 로딩

| 방식 | 용도 |
|------|------|
| CaseTalk API | 서버 API 직접 호출 |
| 7Zip | 압축된 모델 데이터 해제 |
| Requester | 범용 HTTP 요청 |

## Babylon.js 통합

`nitroRenderConnector`를 통해 3D 렌더링을 처리한다. 캔버스 초기화, 모델 로드, 카메라 제어 등 렌더링 관련 로직은 모두 이 커넥터를 통한다.
