---
name: figma
description: Figma 디자인을 기반으로 컴포넌트를 생성한다
disable-model-invocation: false
argument-hint: "<Figma URL>"
allowed-tools: Read Bash Grep Glob Write Edit
---

## 출력 지침 (STRICT)
- 한국어로 사용
- **ONLY** print: 각 단계에 정의된 Output Block, AskUserQuestion
- **NEVER** print: 중간 과정 설명, 단계 전환 안내, 판단 근거, 상태 설명

## 컨벤션 로드
아래 파일을 읽고 숙지하세요:
- ${CLAUDE_PLUGIN_ROOT}/rules/workflow/figma.md
- ${CLAUDE_PLUGIN_ROOT}/rules/coding/css-scss.md

현재 프로젝트의 프레임워크에 따라 추가로 읽으세요:
- Vue 프로젝트: ${CLAUDE_PLUGIN_ROOT}/rules/coding/vue.md, ${CLAUDE_PLUGIN_ROOT}/rules/coding/naming-vue.md
- React 프로젝트: ${CLAUDE_PLUGIN_ROOT}/rules/coding/react.md, ${CLAUDE_PLUGIN_ROOT}/rules/coding/naming-react.md
- 공통: ${CLAUDE_PLUGIN_ROOT}/rules/coding/naming.md, ${CLAUDE_PLUGIN_ROOT}/rules/coding/typescript.md

## 작업 절차

### Step 1: 디자인 정보 가져오기
`workflow/figma.md`의 URL 파싱 규칙과 MCP 호출 지침을 따른다.

### Step 2: 기존 컴포넌트 확인
`workflow/figma.md`의 기존 컴포넌트 확인 지침을 따른다.

### Step 3: 구현 계획 제시 [필수 중단점]

**이 단계에서 반드시 멈추고 사용자 응답을 기다려야 한다.**
사용자가 명시적으로 승인하기 전까지 Step 4 이후로 절대 진행하지 않는다.
대화가 요약/재개된 경우에도 예외 없이 이 확인을 받아야 한다.

다음 항목을 **모두** 포함하여 제시한다:

**공통:**
- **컴포넌트 이름 및 저장 위치**
- **Props 목록** (이름, 타입, 기본값, 설명)
- **컴포넌트 구조** (하위 컴포넌트 분리 여부, 주요 DOM 구조 개요)
- **상태(state) 목록** (있을 경우)
- **재사용할 기존 컴포넌트** 목록

**Vue 프로젝트 추가:**
- **Emits 목록**
- **Slots 목록** (이름, 용도) — 해당 시

**React 프로젝트 추가:**
- **Callback Props 목록** (onXxx)
- **Custom Hooks 목록** — 해당 시

제시 후 반드시 "이대로 진행할까요?" 라고 명시적으로 물어본다.

### Step 4: 컬러 토큰 매핑
`css-scss.md`의 Figma → 코드 토큰 매핑 규칙을 따른다.

### Step 5: 컴포넌트 생성
로드한 코딩 규칙(vue.md/react.md, naming, typescript, css-scss)을 따라 작성한다.

### Step 5.5: 규칙 준수 자체 검증 [필수]
코드를 제출하기 전에 로드한 규칙 파일들을 다시 읽고, 작성한 코드가 각 항목을 준수하는지 확인한다.
미준수 항목이 하나라도 있으면 즉시 수정 후 제출한다.

### Step 6: 결과 확인
1. 생성된 컴포넌트 파일 경로와 내용을 사용자에게 보여준다
2. 컬러 토큰 매핑 결과를 표로 정리하여 보여준다
3. 매핑이 불확실한 항목이 있으면 명시적으로 알린다
