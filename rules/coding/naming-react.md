# React 전용 네이밍 규칙

> 공통 네이밍 (파일/변수/상수/CSS)은 `naming.md` 참고.

## Props Interface

파일 내 단일 컴포넌트면 `Props`, 외부 export이 필요하면 `{ComponentName}Props`.

```tsx
// 파일 내부 전용
interface Props {
  label: string
  disabled?: boolean
}

// 외부 export 필요 시
export interface InputFieldProps extends BoxProps {
  label: string
  error?: string
}
```

## 핸들러

접두어 강제 없음. 단일 사용은 인라인, 로직이 있으면 const로 추출한다.

```tsx
// 인라인 — 단순한 경우
<Button onClick={() => setTarget(item.target)} />

// 추출 — 로직이 있는 경우
const deletePartner = () => {
  mutation.mutate(partnerId)
}
<Button onClick={deletePartner} />
```
