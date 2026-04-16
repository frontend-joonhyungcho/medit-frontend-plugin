# Figma 디자인 → 코드 워크플로우

## MCP 설정

```bash
# 최초 1회 설정
claude mcp add --transport http figma-remote-mcp https://mcp.figma.com/mcp
```

설정 후 Claude Code를 재시작하고 `/mcp` → **Authenticate**로 Figma 계정을 연결한다.

## URL 파싱 규칙

| URL 형식 | fileKey | nodeId |
|----------|---------|--------|
| `figma.com/design/:fileKey/:fileName?node-id=:nodeId` | `:fileKey` | `-`를 `:`로 변환 |
| `figma.com/design/:fileKey/branch/:branchKey/:fileName` | `:branchKey` 사용 | URL에서 추출 |
| `figma.com/make/:makeFileKey/:makeFileName` | `:makeFileKey` | — |

## Step 1: 디자인 정보 가져오기

`get_design_context`를 1회 호출하여 코드, 스크린샷, 컨텍스트 힌트를 가져온다.

파악할 내용:
- 시각적 구조와 레이아웃
- 사용된 컬러, 타이포그래피, 간격
- 컴포넌트의 상태(variants)와 인터랙션

**MCP 호출은 최소한으로.** `get_design_context` 1회로 충분하면 추가 호출 없이 다음 단계로 진행한다.

## Step 2: 기존 컴포넌트 확인

module-design-system의 기존 컴포넌트를 최대한 재사용한다:

```
module-design-system/src/components/
├── Buttons/     # MdButton, MdIconButton
├── Inputs/      # MdInput, MdTextarea
├── Dates/       # MdDatePicker
├── Tabs/        # MdTabs
├── Icon/        # MdIcon
└── Modal/       # MdModal, MdDialog
```

적합한 기존 컴포넌트가 없으면 사용자에게 확인 후 새로 작성한다.

## Step 3: 컬러 토큰 매핑

**핵심 원칙: Figma 토큰 이름은 무시하고, hex 값으로만 매칭한다.**

1. Figma 디자인에서 hex 값 추출
2. `module-design-system/src/assets/css/mixin/theme/light.scss`의 hex 값과 비교
3. 동일 hex가 여러 토큰에 존재하면 **NP > P > S > 기타** 우선순위
4. 매칭되는 hex가 없으면 사용자에게 확인

## Step 4: 컴포넌트 생성

프로젝트 스택에 맞게 변환한다. Figma MCP가 반환하는 코드는 **React + Tailwind 참고용**일 뿐이다.

- Vue 프로젝트 → Vue 컨벤션에 따라 작성
- React 프로젝트 → React 컨벤션에 따라 작성
- 스타일링 → 프로젝트 토큰 체계 사용 (하드코딩 hex 금지)

## 주의사항

- 이미지/SVG 에셋 URL은 **7일 후 만료**된다. 필요하면 즉시 다운로드한다.
- 페이지 전체 노드(`Section`)를 조회하면 "nothing selected" 에러가 날 수 있다. **하위 컴포넌트 노드를 직접 지정**해야 한다.
