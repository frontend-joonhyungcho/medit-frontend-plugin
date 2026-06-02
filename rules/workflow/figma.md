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

## Step 2.5: 구조 비교 (기존 컴포넌트 수정 시)

기존 컴포넌트를 수정하는 경우, Figma 노드 구조와 기존 DOM 구조를 비교하여 차이점을 나열한다.

비교 항목:
- **요소 계층**: Figma 노드의 부모-자식 관계가 기존 DOM과 다른 부분
- **레이아웃 방식**: flex-col vs table, inline vs block 등 구조적 차이
- **스타일링 속성**: font-size, color, spacing, overflow 등 시각적 차이

나열한 차이점은 **구현 계획에 "기존 → Figma" 변경 목록**으로 포함한다.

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
- `font-family` → Figma MCP가 출력하는 font-family(Roboto, Noto Sans 등)는 **무시**한다. 프로젝트의 글로벌 CSS에서 root 레벨로 정의하며, 컴포넌트에서는 상속받아 사용한다.

### 구현 원칙

**CRITICAL:** Figma 구조를 그대로 구현한다. 프레임 중첩·간격·정렬을 임의로 단순화하지 말 것.

**CRITICAL:** 기존 컴포넌트 수정 시에도 Figma 구조가 기존 코드 구조보다 우선한다. 기존 DOM 구조를 유지하기 위해 Figma 구조를 변형하지 말 것. 텍스트 내용뿐 아니라 요소 계층·레이아웃 방식·스타일링 속성까지 Figma에 맞춰야 한다.

## Step 5: 시각 검증

코드 수정 후 `get_design_context`의 인라인 이미지와 실제 렌더링을 비교한다.

1. Playwright로 브라우저에서 해당 컴포넌트 스크린샷 캡처
2. 인라인 이미지 vs 스크린샷을 시각 비교하여 차이점 리스트업
3. 차이가 있으면 코드 수정 후 재비교 (최대 5회)
4. 1-2px 픽셀 단위 차이는 무시

`get_screenshot`은 별도 호출하지 않는다. `get_design_context`의 인라인 이미지와 동일 품질이므로 중복이다.

## SVG 에셋 다운로드 후처리

Figma MCP에서 받은 SVG는 기본으로 `preserveAspectRatio="none"`, `width="100%"`, `height="100%"`가 박혀있어 부모 크기로 stretch되며 비율이 깨진다. **다운로드 직후 반드시 제거**하고 `viewBox`만 남긴다.

```bash
sed -i '' 's/preserveAspectRatio="none" width="100%" height="100%" //' *.svg
```

## 주의사항

- 이미지/SVG 에셋 URL은 **7일 후 만료**된다. 필요하면 즉시 다운로드한다.
- 페이지 전체 노드(`Section`)를 조회하면 "nothing selected" 에러가 날 수 있다. **하위 컴포넌트 노드를 직접 지정**해야 한다.
