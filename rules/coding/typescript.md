# TypeScript 규칙

## Enum 대신 const 객체

native `enum`을 사용하지 않는다. `as const` 객체 + `ValueOf` 타입 조합을 사용한다.

```typescript
// Good
const OrderStatus = {
  PENDING: 'pending',
  CONFIRMED: 'confirmed',
  SHIPPED: 'shipped',
} as const

type OrderStatus = ValueOf<typeof OrderStatus>
// → 'pending' | 'confirmed' | 'shipped'

// Bad
enum OrderStatus {
  PENDING = 'pending',
  CONFIRMED = 'confirmed',
  SHIPPED = 'shipped',
}
```

이유:
- Tree-shaking 가능 (enum은 런타임 객체를 생성)
- `Object.values()`로 순회 가능
- 타입 추론이 더 정확함

## 공유 유틸리티 타입

```typescript
// 객체 값의 유니온 타입 추출
type ValueOf<T> = T[keyof T]

// 브랜디드 타입 (ID 혼동 방지)
type ID<T extends string> = string & { readonly __brand: T }

type UserId = ID<'User'>
type OrderId = ID<'Order'>
```

## interface vs type

| 용도 | 키워드 | 예시 |
|------|--------|------|
| 객체 형태 정의 | `interface` | `interface User { name: string }` |
| 유니온 / 별칭 | `type` | `type Status = 'active' \| 'inactive'` |
| 함수 시그니처 | `type` | `type Handler = (e: Event) => void` |

```typescript
// 객체 → interface
interface CaseInfo {
  id: string
  patientName: string
  createdAt: Date
}

// 유니온 / 별칭 → type
type CaseStatus = 'open' | 'closed' | 'archived'
type CaseList = CaseInfo[]
```

## import type

타입만 가져올 때는 `import type`을 사용한다. 런타임 번들에 포함되지 않는다.

```typescript
// Good
import type { CaseInfo, CaseStatus } from '@/types/case'
import { fetchCase } from '@/api/case'

// Bad
import { CaseInfo, CaseStatus } from '@/types/case'
```

## 비동기 패턴

`async/await`을 기본으로 사용한다. 콜백 기반 API는 Promise로 감싼다.

```typescript
// async/await
const fetchOrders = async (clinicId: string): Promise<Order[]> => {
  const response = await api.get('/orders', { clinicId })
  return response.data
}

// 콜백 API → Promise 래핑
const requestData = (id: string): Promise<Data> => {
  return new Promise((resolve) => {
    api.call('endpoint', { id }, (response) => {
      if (response.status === 200) {
        resolve(response.data)
      }
    })
  })
}
```

- 제출/변경 중 중복 호출 방지: `isSubmitting` 플래그 사용
- 빈번한 호출은 `throttle`/`debounce` 적용 (`es-toolkit`)

> 프로젝트별 API 호출 방식은 프로젝트 규칙 파일 참고.

## ESLint 공통 설정

| 규칙 | Vue 프로젝트 (platform-web, renderer, MDS) | dso-admin |
|------|-------------------------------------------|-----------|
| 세미콜론 | `never` (사용하지 않음) | `always` (필수) |
| 인덴트 | 2 spaces | 2 spaces |
| max-len | 128 | 120 |
| trailing comma | `always-multiline` | `always-multiline` |
| 따옴표 | single quote (`'`) | single quote (`'`) |

> dso-admin은 세미콜론 필수 + 120자 제한으로 Vue 프로젝트와 다르다. 프로젝트 전환 시 주의.
