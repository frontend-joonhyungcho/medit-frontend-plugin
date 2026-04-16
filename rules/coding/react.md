# React 규칙

> 적용 프로젝트: dso-admin, module-renderer (React 부분)

## import 순서

```tsx
// 1. React
import { useState, useCallback, useEffect } from 'react'

// 2. 외부 라이브러리
import { useTranslation } from 'react-i18next'
import { TextField } from '@mui/material'
import { useForm } from 'react-hook-form'

// 3. 내부 모듈 (서비스, 컴포넌트, 유틸)
import { useCreateGroupUser } from '@api/user'
import ConfirmModal from '@component/ConfirmModal'

// 4. 타입
import type { GroupUser } from '@type/user'
```

## 컴포넌트 내부 순서

```tsx
function PartnerListPage() {
  // 1. 훅 / 서비스 (useTranslation, useNavigate, context 등)
  const { t } = useTranslation()
  const { dsoId } = useDsoContext()

  // 2. 상태 (useState)
  const [isLoading, setIsLoading] = useState(false)
  const [partnerList, setPartnerList] = useState<Partner[]>([])

  // 3. 파생값 / 쿼리
  const { data, isFetching } = usePartnerList(dsoId)

  // 4. 핸들러
  const deletePartner = () => { ... }

  // 5. 이펙트
  useEffect(() => { ... }, [dsoId])

  // 6. return JSX
  return (...)
}
```

## TanStack Query

서버 상태 관리는 TanStack Query v5를 사용한다.

```tsx
import { useQuery, useMutation, useQueryClient } from '@tanstack/react-query'

// 조회
function useOrders(clinicId: string) {
  return useQuery({
    queryKey: ['orders', clinicId],
    queryFn: () => fetchOrders(clinicId),
    enabled: !!clinicId,
  })
}

// 변경
function useCreateOrder() {
  const queryClient = useQueryClient()
  return useMutation({
    mutationFn: createOrder,
    onSuccess: () => {
      queryClient.invalidateQueries({ queryKey: ['orders'] })
    },
  })
}
```

규칙:
- `queryKey`는 배열, 계층 구조 유지 (`['orders', clinicId, orderId]`)
- 조건부 호출은 `enabled` 옵션 사용
- mutation 성공 시 관련 쿼리 `invalidateQueries`

## React Hook Form

```tsx
import { useForm } from 'react-hook-form'

interface CaseForm {
  patientName: string
  caseName: string
  partnerId: string
}

function CreateCaseDialog() {
  const { register, handleSubmit, formState: { errors } } = useForm<CaseForm>()

  const onSubmit = (data: CaseForm) => {
    // ...
  }

  return (
    <form onSubmit={handleSubmit(onSubmit)}>
      <input {...register('patientName', { required: true })} />
      {errors.patientName && <span>필수 항목입니다</span>}
      <button type="submit">생성</button>
    </form>
  )
}
```

## Context (makeCustomContext)

복잡한 상태 관리는 `makeCustomContext` 커스텀 빌더 패턴을 사용한다.

```tsx
// context.tsx
import { makeCustomContext } from '@component/context'

interface OrderContextValue {
  orders: Order[]
  selected: Order | null
  setSelected: (order: Order | null) => void
  refresh: () => void
}

const [OrderProvider, useOrderContext] = makeCustomContext<OrderContextValue>()

export { OrderProvider, useOrderContext }
```

```tsx
// 사용하는 페이지
function OrderPage() {
  const [orders, setOrders] = useState<Order[]>([])
  const [selected, setSelected] = useState<Order | null>(null)

  const refresh = useCallback(async () => {
    const data = await $GET<Order[]>('/orders')
    setOrders(data)
  }, [])

  return (
    <OrderProvider value={{ orders, selected, setSelected, refresh }}>
      <OrderList />
      <OrderDetail />
    </OrderProvider>
  )
}

// 자식 컴포넌트
function OrderList() {
  const { orders, setSelected } = useOrderContext()
  return (...)
}
```

## 에러 처리

`useToast()` 훅으로 사용자 피드백. mutation의 `onError` 콜백에서 처리한다.

```tsx
const toast = useToast()

const mutation = useMutation({
  mutationFn: deletePartner,
  onSuccess: () => {
    toast('삭제되었습니다.', 'success')
    qc.refetchQueries({ queryKey: [API_LIST.PARTNER_LIST, dsoId] })
  },
  onError: (e) => {
    toast('삭제에 실패했습니다.', 'error')
    console.error(e)
  },
})
```

## MUI + Tailwind 혼용

**Tailwind**: 레이아웃, 간격, 기본 스타일링
**MUI**: 복잡한 UI 컴포넌트 (Dialog, Table, Autocomplete 등)

```tsx
// Tailwind로 레이아웃
<div className="f-col-16 p-24">
  {/* MUI 컴포넌트는 sx prop으로 커스터마이징 */}
  <Dialog open={isOpen}>
    <CircularProgress sx={{ zIndex: (theme) => theme.zIndex.drawer + 1 }} />
  </Dialog>
</div>
```

> `styled()` 보다 `sx` prop을 우선 사용한다.

## 주석 스타일

- **한국어**: 비즈니스 로직, 개발 메모
- **`// NOTE:`**: 주의가 필요한 특수 로직, 임시 처리

```tsx
// NOTE: 에러 메시지들 전부 HelperText 대신 Toast로?
// NOTE: 1차는 영문만 사용, 다국어 사용시 주석 해제
```

## 유틸 훅

`usehooks-ts` 라이브러리의 유틸 훅을 활용한다. 직접 구현하기 전에 이 라이브러리에 있는지 먼저 확인한다.

| 훅 | 용도 |
|----|------|
| `useDebounce` | 값 디바운스 |
| `useLocalStorage` | localStorage 연동 상태 |
| `useMediaQuery` | 반응형 분기 |
| `useOnClickOutside` | 외부 클릭 감지 |
| `useToggle` | boolean 토글 |

## 파일 구조

페이지는 `src/ui/page/{feature}/` 하위에 구성한다:

```
src/ui/page/partner-manage/
├── PartnerManagePage.tsx      # 페이지 진입점
├── const.ts                   # 페이지 내 상수
├── context.tsx                # makeCustomContext (필요 시)
├── components/                # 페이지 전용 컴포넌트
│   ├── PartnerListTable.tsx
│   └── PartnerSearchBar.tsx
└── actions/                   # 모달, 생성/수정 등 액션
    └── create/
        └── PartnerCreateModal.tsx
```
