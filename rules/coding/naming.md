# 공통 네이밍 컨벤션

## 파일 / 폴더

| 대상 | 규칙 | 예시 |
|------|------|------|
| Vue 컴포넌트 파일 | PascalCase | `OrderBox.vue`, `DatePicker.vue` |
| React 컴포넌트 파일 | PascalCase | `InputField.tsx`, `ConfirmModal.tsx` |
| 일반 TS/JS 파일 | camelCase | `useOrderBox.ts`, `orderUtils.ts` |
| 디렉토리 | camelCase | `orderBox/`, `mediaViewer/` |

## 변수

| 유형 | 패턴 | 예시 |
|------|------|------|
| 일반 변수/함수 | camelCase | `orderList`, `fetchOrderData` |
| boolean | `is{Feature}` | `isLoading`, `isEditShareName` |
| 표시/숨김 | `show{Feature}` | `showBAAModal`, `showDropdown` |
| 배열 | `{feature}List` | `orderList`, `groupMemberList` |
| 단일 데이터 | `{feature}` | `shareName`, `selectedOrder` |
| computed boolean | `is{Feature}` / `has{Feature}` | `isValid`, `hasOrders` |

```typescript
// Good
const isLoading = ref(false)           // boolean → is 접두어
const showConfirmModal = ref(false)    // 표시/숨김 → show 접두어
const partnerList = ref<Partner[]>([]) // 배열 → List 접미어
const selectedPartner = ref<Partner | null>(null)

// Bad
const loading = ref(false)       // is 접두어 누락
const modal = ref(false)          // 의미 불명확
const partners = ref([])          // List 접미어 누락
```

## 상수

`UPPER_SNAKE_CASE`로 작성. 문자열 유니온은 `as const` 객체로 정의한다.

```typescript
const MAX_FILE_SIZE = 1024 * 1024 * 10
const API_BASE_URL = 'https://api.medit.com'

const CASE_STATUS = {
  OPEN: 'open',
  CLOSED: 'closed',
  ARCHIVED: 'archived',
} as const

type CaseStatus = (typeof CASE_STATUS)[keyof typeof CASE_STATUS]
```

## CSS 클래스

kebab-case. BEM 사용하지 않음. `.container-{feature}` 패턴.

```scss
// Good
.order-list { ... }
.container-media-viewer { ... }
.dialog-title { ... }

// Bad (BEM)
.order-list__item--active { ... }
```

> 프레임워크별 추가 네이밍 규칙은 `naming-vue.md` 또는 `naming-react.md` 참고.
