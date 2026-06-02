# SCSS 규칙 (Vue 프로젝트)

> 적용 프로젝트: platform-web, module-renderer, module-design-system

## 디자인 토큰 — 색상

module-design-system에서 정의. Vue 프로젝트 전체에서 SCSS 변수로 참조한다.

> 토큰 소스: `module-design-system/src/assets/css/mixin/theme/light.scss`

**Base Colors (50~900 단계)**

| 계열 | 변수 | 용도 |
|------|------|------|
| Primary | `$P50` ~ `$P900` | Medit Blue 계열 (버튼, 링크, 강조) |
| New Primary | `$NP50` ~ `$NP900` | 신규 Primary (우선 사용) |
| Secondary | `$S50` ~ `$S900` | Medit Gray 계열 (텍스트, 테두리, 배경) |
| Base | `$B10`, `$B50` ~ `$B900` | Neutral |
| GrayScale | `$G50` ~ `$G900` | 그레이스케일 |
| Red | `$R50` ~ `$R900` | 에러, 경고 |
| Green | `$GN50` ~ `$GN900` | 성공, 확인 |

**Brand Colors**

| 변수 | 용도 |
|------|------|
| `$MeditBlue`, `$NewMeditBlue` | 메인 브랜드 |
| `$MeditWhite`, `$MeditBlack` | 흑/백 |
| `$MeditPink`, `$MeditOrange`, `$MeditYellow`, `$MeditGreen`, `$MeditRed` | 보조 브랜드 |

**Semantic Colors**

| 변수 | 용도 |
|------|------|
| `$bg-1`, `$bg-2`, `$bg-3` | 배경 계층 |
| `$border` | 테두리 |
| `$HighEmphasis` | 강조 텍스트 |
| `$MediumEmphasis` | 보통 텍스트 |
| `$LowEmphasis` | 약한 텍스트 |
| `$SecondaryBlue`, `$SecondaryAqua` | 보조 색상 |
| `$LabelGreen`, `$LabelOrange`, `$LabelRed`, `$LabelPurple`, `$LabelWine` | 라벨 |
| `$ButtonGreen`, `$ButtonOrange`, `$ButtonRed`, `$ButtonPurple`, `$ButtonWine` | 버튼 |
| `$ErrorBackground`, `$ErrorAccentBar`, `$ErrorText` | 에러 UI |

## 디자인 토큰 — 스페이싱

| 변수 | 값 |
|------|-----|
| `$Spacing0` | `0` |
| `$Spacing2` | `0.2rem` (2px) |
| `$Spacing4` | `0.4rem` (4px) |
| `$Spacing8` | `0.8rem` (8px) |
| `$Spacing12` | `1.2rem` (12px) |
| `$Spacing16` | `1.6rem` (16px) |
| `$Spacing24` | `2.4rem` (24px) |
| `$Spacing32` | `3.2rem` (32px) |
| `$Spacing48` | `4.8rem` (48px) |
| `$Spacing64` | `6.4rem` (64px) |

padding, margin, gap에는 **반드시 `$Spacing` 변수를 사용**한다.

## Figma → 코드 토큰 매핑

**핵심 원칙: Figma 토큰 이름은 무시하고, hex 값으로만 매칭한다.**

1. Figma 디자인에서 hex 값 추출
2. `light.scss`에서 동일 hex를 검색
3. 동일 hex가 여러 토큰에 존재하면 **NP > P > S > 기타** 우선순위
4. 매칭되는 hex가 없으면 사용자에게 확인 요청

## SCSS 변수 전역 주입

SCSS 토큰 변수(`$P500`, `$Spacing8`, `$MeditBlue` 등)는 빌드 설정에 의해 전역 주입된다. 별도 `@import` 불필요.

```scss
// Good — 바로 사용
.label {
  color: $S700;
}

// Bad — 불필요한 import
@import '~design/assets/css/mixin/colors';
.label {
  color: $S700;
}
```

CSS 커스텀 속성도 사용 가능하지만 SCSS 변수를 권장:
```scss
color: $S700;        // SCSS 변수 (권장)
color: var(--S700);  // CSS 변수 (가능)
```

## Scoped SCSS + :deep()

```vue
<style scoped lang="scss">
.container {
  padding: $Spacing16;

  // 자식 컴포넌트 내부 요소 오버라이드
  :deep(.md-input) {
    border-color: $S300;
  }

  // 슬롯으로 전달된 콘텐츠
  :deep(.slotted-content) {
    margin-top: $Spacing8;
  }
}
</style>
```

규칙:
- 항상 `scoped` 사용 (글로벌 스타일 오염 방지)
- 자식 컴포넌트 침투는 `:deep()` — `::v-deep`은 deprecated
- `:deep()` 남용 금지: 디자인 시스템 컴포넌트의 의도된 API를 먼저 확인

## 전역 SCSS Mixin

module-design-system에서 정의. 빌드 설정에 의해 전역 주입되므로 별도 `@import` 불필요.

### flex

```scss
@include flex;                          // display: flex
@include flex(space-between);           // + justify-content
@include flex(_, center);               // + align-items ('_'는 스킵)
@include flex(space-between, center);   // + 둘 다
@include flex(space-between, center) {  // + 추가 속성
  gap: $Spacing8;
  flex-wrap: nowrap;
}
```

### flex-center

`flex(center, center)`의 단축형. **양방향 중앙 정렬 시 반드시 사용한다.**

```scss
// Good
@include flex-center;                   // display: flex; justify-content: center; align-items: center;
@include flex-center(column);           // + flex-direction: column

// Bad — flex-center로 대체할 것
@include flex(center, center);
```

### flex-column / flex-row

```scss
@include flex-column;                   // display: flex; flex-direction: column;
@include flex-column(_, center);        // + align-items: center
@include flex-row(space-between);       // display: flex; flex-direction: row; + justify-content
```

### 기타 유틸 mixin

| mixin | 용도 | 예시 |
|-------|------|------|
| `size($w, $h)` | width + height 동시 지정. 인자 1개면 정사각형 | `@include size(2.4rem)` |
| `text-ellipsis($w)` | 말줄임 (overflow + ellipsis) | `@include text-ellipsis` |
| `user-select($v)` | vendor prefix 포함 user-select | `@include user-select(none)` |
| `vendor($attr, $val)` | 범용 vendor prefix | `@include vendor(transform, unset)` |

## SCSS 속성 순서

```scss
.container {
  // 1. 포지셔닝
  position: absolute;
  top: 0;
  z-index: 10;

  // 2. 디스플레이 / 레이아웃
  @include flex(space-between, center);
  display: flex;
  gap: $Spacing8;

  // 3. 박스 모델
  width: 100%;
  padding: $Spacing16;
  margin-bottom: $Spacing8;

  // 4. 타이포그래피
  font-size: 1.4rem;
  line-height: 1.6;

  // 5. 비주얼
  color: $S700;
  background: $MeditWhite;
  border: 1px solid $S300;
  border-radius: 4px;

  // 6. :deep() (마지막)
  :deep(.child-element) { ... }
}
```

## 네스팅 깊이

최대 3~4단계. 직접 자식 선택자(`>`)를 활용해 범위를 좁힌다.

```scss
// Good: 직접 자식으로 제한
.container-button {
  > .body-button { ... }

  &.checked { ... }
  &.disabled { ... }
}

// Bad: 깊은 네스팅
.container {
  .inner {
    .content {
      .item {
        .label { ... }  // 5단계 — 피한다
      }
    }
  }
}
```

## 셀렉터 패턴

```scss
// 컴포넌트 루트
.container-button { ... }
.container-media-viewer { ... }

// 내부 섹션
.body-button { ... }
.dialog-title { ... }

// 상태 변형 (&.modifier)
.container-button {
  &.checked { ... }
  &.disabled { ... }
}
```
