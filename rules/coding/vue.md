# Vue 3 규칙

> 적용 프로젝트: platform-web, module-renderer, module-design-system

## 컴포넌트 기본 구조

파일 내 블록 순서: `<template>` → `<script setup>` → `<style scoped>`

```vue
<template>
  <!-- kebab-case 클래스명, PascalCase 컴포넌트 태그 -->
</template>

<script setup lang="ts">
import { ref, computed } from 'vue'

defineOptions({
  name: 'ComponentName',
})

interface Props {
  modelValue?: string
}

const props = withDefaults(defineProps<Props>(), {
  modelValue: '',
})

const emit = defineEmits<{
  'update:modelValue': [value: string]
}>()
</script>

<style lang="scss" scoped>
// SCSS 토큰 변수는 빌드 설정에 의해 전역 주입 — @import 불필요
</style>
```

규칙:
- `defineOptions({ name: 'ComponentName' })`으로 컴포넌트 name을 반드시 명시
- `<style lang="scss" scoped>` 사용
- SCSS 변수(`$P500`, `$Spacing8` 등)는 전역 주입되므로 별도 `@import` 불필요
- 분리 가능한 단위는 별도 컴포넌트로 분리

## import 순서

```typescript
// 1. Vue 코어
import { ref, computed, watch, onMounted } from 'vue'
import { mapActions, mapGetters } from 'vuex'

// 2. 외부 라이브러리
import { throttle } from 'es-toolkit'

// 3. 내부 모듈 (컴포넌트, 유틸, API)
import FormInformationList from '@/components/UIComponents/FormInformationList'
import { featureFlag } from '@/utils/featureFlag'

// 4. 타입 (import type)
import type { CaseStatus } from '@/types/case'
```

## script setup 내부 순서

```typescript
// 1. defineOptions
defineOptions({ name: 'CaseDetail' })

// 2. interface + defineProps
interface Props { ... }
const props = withDefaults(defineProps<Props>(), { ... })

// 3. defineEmits
const emit = defineEmits<{ ... }>()

// 4. composable 호출
const { checkPrivilege } = useCheckPrivilege()

// 5. ref (상태)
const isLoading = ref(false)
const orderList = ref<Order[]>([])

// 6. computed
const hasOrders = computed(() => orderList.value.length > 0)

// 7. watch
watch(orderList, () => { ... })

// 8. 함수 (핸들러)
const handleSubmit = () => { ... }

// 9. 라이프사이클
onMounted(() => { ... })
```

## Props / Emits 타이핑

제네릭 기반 타이핑을 사용한다. `withDefaults`로 기본값을 지정한다.

```vue
<script setup lang="ts">
interface Props {
  modelValue: string
  label?: string
  disabled?: boolean
}

const props = withDefaults(defineProps<Props>(), {
  label: '',
  disabled: false,
})

const emit = defineEmits<{
  (e: 'update:modelValue', value: string): void
  (e: 'submit'): void
}>()
</script>
```

## computed v-model

부모의 `v-model`을 자식에서 받아 사용할 때, `computed`의 get/set으로 양방향 바인딩한다.

```vue
<script setup lang="ts">
interface Props {
  modelValue: string
}

const props = defineProps<Props>()
const emit = defineEmits<{
  (e: 'update:modelValue', value: string): void
}>()

const localValue = computed({
  get: () => props.modelValue,
  set: (val: string) => emit('update:modelValue', val),
})
</script>

<template>
  <input v-model="localValue" />
</template>
```

## Composable

재사용 로직은 `use{Feature}` 네이밍의 composable로 추출한다. 반환값은 항상 객체로 감싼다.

```typescript
// composables/useOrderList.ts
export function useOrderList(clinicId: Ref<string>) {
  const orders = ref<Order[]>([])
  const isLoading = ref(false)

  async function fetch() {
    isLoading.value = true
    orders.value = await fetchOrders(clinicId.value)
    isLoading.value = false
  }

  return { orders, isLoading, fetch }
}
```

규칙:
- 파일명: `use{Feature}.ts` (camelCase)
- 반환: 항상 객체 (`{ }`) — 구조분해 할당으로 필요한 것만 가져감
- 반응형 인자는 `Ref<T>` 또는 `ComputedRef<T>`로 받음

## Vuex 네임스페이스 모듈

```typescript
// store/modules/order.ts
const orderModule: Module<OrderState, RootState> = {
  namespaced: true,
  state: () => ({
    list: [],
    selected: null,
  }),
  mutations: {
    setList(state, payload: Order[]) {
      state.list = payload
    },
    setSelected(state, payload: Order | null) {
      state.selected = payload
    },
  },
  actions: {
    async asyncFetchList({ commit }) {
      const list = await api.getOrders()
      commit('setList', list)
    },
  },
}
```

네이밍: mutation은 `set` 접두어, action은 `async` 접두어.

사용:
```typescript
store.commit('order/setList', orders)
store.dispatch('order/asyncFetchList')
```

## Watch 패턴

```typescript
// 단순 값 감시
watch(selectedId, (newVal, oldVal) => {
  if (newVal === oldVal) return
  fetchDetail(newVal)
})

// 객체 깊은 감시 (명시적)
watch(annotations, () => {
  refreshAnnotationReddot()
}, { deep: true })

// 여러 소스 동시 감시
watch([width, height], ([w, h]) => {
  resizeCanvas(w, h)
})
```

## Slot 포워딩

래퍼 컴포넌트에서 부모의 슬롯을 자식에게 전달할 때:

```vue
<template>
  <ChildComponent>
    <template v-for="(_, name) in $slots" #[name]="slotData">
      <slot :name="name" v-bind="slotData ?? {}" />
    </template>
  </ChildComponent>
</template>
```

## 템플릿 규칙

### 속성 줄바꿈

| 조건 | 규칙 |
|------|------|
| 한 줄에 들어가는 경우 | 최대 2개 |
| 여러 줄인 경우 | 줄당 1개 |

```vue
<!-- 속성 2개 이하: 한 줄 OK -->
<MdButton type="primary" @click="submit" />

<!-- 속성 3개 이상: 줄바꿈 -->
<MdInput
  v-model="name"
  label="Patient Name"
  :disabled="isLoading"
/>
```

## 주석 스타일

- **한국어**: UI 섹션 구분, 비즈니스 로직 설명
- **`// NOTE:`**: 주의가 필요한 특수 로직
- 불필요한 주석은 달지 않는다 (코드가 자명한 경우)

```vue
<template>
  <!-- 상태 -->
  <StatusBadge :status="caseStatus" />

  <!-- NOTE: Lab일 경우에는 patientSecured 일 때 *** 로 보여줘야함 -->
  <span>{{ displayName }}</span>
</template>

<script setup lang="ts">
// NOTE: 동의 철회 시 쿠키 삭제 로직은 스니펫 #8에서 처리
const handleRevoke = () => { ... }
</script>
```
