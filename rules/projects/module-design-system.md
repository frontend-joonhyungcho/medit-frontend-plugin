# module-design-system 프로젝트 규칙

## 환경

| 항목 | 값 |
|------|-----|
| 프레임워크 | Vue 3 |
| 빌드 도구 | Webpack 5 |
| 언어 | TypeScript |
| 스타일 | SCSS |
| 문서화 | Storybook 8 |
| 패키지 매니저 | pnpm (npm/yarn 사용 금지) |
| Node | >= 20.13.0 |
| 패키지명 | `@medit-frontend/design-system` |

## 역할

프론트엔드 공용 UI 컴포넌트 라이브러리. 다른 프로젝트(platform-web 등)에서 플러그인으로 설치하여 사용한다. **디자인 토큰의 정의 주체**이다.

## 컴포넌트 구조

```
src/
├── components/
│   ├── Buttons/       # MdButton, MdIconButton 등
│   ├── Inputs/        # MdInput, MdTextarea 등
│   ├── Dates/         # MdDatePicker 등
│   ├── Tabs/          # MdTabs, MdTabPanel 등
│   ├── Icon/          # MdIcon
│   └── Modal/         # MdModal, MdDialog 등
├── styles/
│   └── exportColors.scss  # 디자인 토큰 → TS 타입 export
└── plugin/
    └── DesignSystemPlugin  # Vue 플러그인 설치 진입점
```

## 플러그인 설치

```typescript
import { DesignSystemPlugin } from 'module-design-system'

app.use(DesignSystemPlugin)
```

설치 후 `MdButton`, `MdInput` 등 글로벌 컴포넌트로 사용 가능.

## 아이콘

```vue
<MdIcon name="check" />
<MdIcon name="close" :size="24" />
```

status placeholder `{STATUS}`는 동적 아이콘에 사용한다.

## Storybook

모든 컴포넌트에 Storybook 스토리를 작성한다:

```typescript
// Button.stories.ts
import type { Meta, StoryObj } from '@storybook/vue3'
import MdButton from './MdButton.vue'

const meta: Meta<typeof MdButton> = {
  component: MdButton,
  args: {
    label: 'Click me',
    type: 'primary',
  },
}
export default meta

type Story = StoryObj<typeof MdButton>

export const Primary: Story = {}
export const Disabled: Story = {
  args: { disabled: true },
}
```

## 반응형

rem 기반 + 뷰포트별 font-size 스케일링:

```scss
html {
  font-size: 16px; // 기본

  @media (max-width: 1440px) {
    font-size: 14px;
  }
  @media (max-width: 1024px) {
    font-size: 12px;
  }
}
```

모든 크기를 rem으로 지정하면 뷰포트에 따라 자동 스케일링된다.
