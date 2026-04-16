# Tailwind 규칙 (dso-admin)

> 적용 프로젝트: dso-admin

## 디자인 토큰 — 색상

`src/ui/styles/styles.json`에서 정의. Tailwind config에 extend되어 클래스명으로 사용한다.

**Primary (P)**

| 토큰 | hex | 클래스 예시 |
|------|-----|------------|
| `P50` | `#e3f2ff` | `bg-P50` |
| `P100` | `#bcddff` | `bg-P100` |
| `P200` | `#8fc9ff` | `text-P200` |
| `P300` | `#60b3ff` | `border-P300` |
| `P400` | `#3da2ff` | |
| `P500` | `#2291ff` | |
| `P600` | `#2b83ff` | |
| `P700` | `#2e70ea` | `text-P700` (= MeditBlue) |
| `P800` | `#2f5ed7` | |
| `P900` | `#303cb7` | |

**Secondary (S)**

| 토큰 | hex | 클래스 예시 |
|------|-----|------------|
| `S50` | `#f8f9fc` | `bg-S50` (= Background) |
| `S100` | `#f1f2f6` | `bg-S100` |
| `S200` | `#e8e9ed` | |
| `S300` | `#d9dadd` | `border-S300` (= Border) |
| `S400` | `#b5b6b9` | |
| `S500` | `#95969a` | `text-S500` (= LowEmphasis) |
| `S600` | `#6d6e71` | |
| `S700` | `#595a5d` | `text-S700` (= MediumEmphasis) |
| `S800` | `#3b3c3f` | |
| `S900` | `#1b1b1e` | `text-S900` (= HighEmphasis) |

**Brand**

| 토큰 | hex |
|------|-----|
| `MeditBlue` | `#2e70ea` |
| `MeditPink` | `#fa6dcf` |
| `MeditOrange` | `#fa8a38` |
| `MeditYellow` | `#ffc107` |
| `MeditGreen` | `#39cc52` |
| `MeditRed` | `#f55d5c` |
| `MeditWhite` | `#ffffff` |
| `MeditBlack` | `#000000` |

**Semantic (별칭)**

| 토큰 | 실제 값 | 용도 |
|------|---------|------|
| `Background` | `#f8f9fc` (= S50) | 페이지 배경 |
| `Border` | `#d9dadd` (= S300) | 테두리 |
| `HighEmphasis` | `#1b1b1e` (= S900) | 강조 텍스트 |
| `MediumEmphasis` | `#595a5d` (= S700) | 보통 텍스트 |
| `LowEmphasis` | `#95969a` (= S500) | 약한 텍스트 |

## 디자인 토큰 — 스페이싱

| 토큰 | 값 | 클래스 예시 |
|------|-----|------------|
| `0` | `0` | `p-0` |
| `1` | `0.1rem` | `gap-1` |
| `2` | `0.2rem` | `m-2` |
| `4` | `0.4rem` | `p-4` |
| `6` | `0.6rem` | `gap-6` |
| `8` | `0.8rem` | `p-8` |
| `12` | `1.2rem` | `p-12` |
| `16` | `1.6rem` | `p-16` |
| `24` | `2.4rem` | `p-24` |
| `32` | `3.2rem` | `p-32` |
| `40` | `4rem` | `p-40` |

> Tailwind 기본 스페이싱(1=0.25rem)이 아닌 커스텀 값(8=0.8rem)을 사용한다. `p-4`는 1rem이 아니라 **0.4rem**이다.

## 디자인 토큰 — 기타

**Shadow** (`shadow-{n}`)

| 토큰 | 값 |
|------|-----|
| `0` | `none` |
| `1` ~ `11` | 단계별 box-shadow (0.2rem ~ 3.8rem blur) |

**Border Radius** (`rounded-{n}`)

| 토큰 | 값 |
|------|-----|
| `2` | `0.2rem` |
| `4` | `0.4rem` |
| `8` | `0.8rem` |
| `16` | `1.6rem` |

**Font Size** (`text-{size}`)

| 토큰 | 값 |
|------|-----|
| `xxs` | `1.0rem` |
| `xs` | `1.2rem` |
| `sm` | `1.4rem` |
| `md` | `1.6rem` |
| `lg` | `2.0rem` |
| `xl` | `2.4rem` |
| `xxl` | `3.2rem` |

## 커스텀 유틸 클래스

```html
<!-- 기본 Tailwind -->
<div class="flex items-center gap-4 p-4">

<!-- 커스텀 유틸: flex + gap 단축 -->
<div class="f-row-8">   <!-- flex-direction: row, gap: 8px -->
<div class="f-col-16">  <!-- flex-direction: column, gap: 16px -->
```

| 클래스 | 의미 |
|--------|------|
| `f-row-{gap}` | `display: flex; flex-direction: row; gap: {gap}px` |
| `f-col-{gap}` | `display: flex; flex-direction: column; gap: {gap}px` |
| `f-center` | `display: flex; justify-content: center; align-items: center` |

## 클래스 순서

커스텀 유틸 → 레이아웃 → 사이징 → 간격 → 색상 순서로 작성한다.

```tsx
// Good
<div className="f-col-16 flex-1 mb-2 p-24 border-Border border-dashed border-1">

// 분해하면:
// f-col-16       → 커스텀 유틸 (레이아웃)
// flex-1         → 사이징
// mb-2 p-24      → 간격
// border-Border border-dashed border-1 → 비주얼
```

## MUI와 혼용

**Tailwind**: 레이아웃, 간격, 기본 스타일링
**MUI**: 복잡한 UI 컴포넌트 (Dialog, Table, Autocomplete 등)

```tsx
// Tailwind로 레이아웃
<div className="f-col-16 p-24">
  {/* MUI 컴포넌트는 sx prop으로 커스터마이징 */}
  <CircularProgress sx={{ zIndex: (theme) => theme.zIndex.drawer + 1 }} />
</div>
```

- `sx` prop을 `styled()` 보다 우선 사용
- 테마 값 참조 시 `sx` 내에서 `theme =>` 콜백 사용
