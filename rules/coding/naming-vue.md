# Vue 전용 네이밍 규칙

> 공통 네이밍 (파일/변수/상수/CSS)은 `naming.md` 참고.

## 함수

모든 함수는 **화살표 함수**로 작성한다. `function` 키워드는 사용하지 않는다.

```typescript
// Good
const handleClick = () => {
  emit('submit')
}

const formatDate = (date: Date): string => {
  return date.toLocaleDateString()
}

// Bad
function handleClick() {
  emit('submit')
}
```

## Composable

`use{Feature}` 네이밍. 파일명도 동일.

```
composables/useOrderList.ts
composables/useCheckPrivilege.ts
composables/useZendesk.ts
```

## 이벤트 (Emits)

`defineEmits`에서 camelCase로 정의한다.

```typescript
const emit = defineEmits<{
  'update:modelValue': [value: string]
  'changeHeaders': []
  'submit': []
}>()
```

## 템플릿 컴포넌트 태그

PascalCase로 작성한다.

```vue
<!-- Good -->
<MdButton type="primary" />
<OrderListItem :order="item" />

<!-- Bad -->
<md-button type="primary" />
<order-list-item :order="item" />
```

## 상수의 template 비교

template에서 문자열 리터럴 직접 비교를 하지 않는다. 반드시 상수를 통해 비교한다.

```vue
<template>
  <!-- Good -->
  <span v-if="status === CASE_STATUS.OPEN">열림</span>

  <!-- Bad -->
  <span v-if="status === 'open'">열림</span>
</template>
```

## Vuex

| 구분 | 접두어 | 예시 |
|------|--------|------|
| mutation | `set` | `setList`, `setSelected` |
| action | `async` | `asyncFetchList`, `asyncUpdateOrder` |
