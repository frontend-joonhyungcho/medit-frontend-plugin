---
name: learn
description: 프로젝트별 코딩 컨벤션을 일괄 학습합니다
disable-model-invocation: false
argument-hint: "<platform-web|module-renderer|module-design-system|dso-admin>"
allowed-tools: Read
---

## 지침
- $ARGUMENTS에 해당하는 프로젝트의 규칙 파일을 모두 읽고 핵심 규칙을 숙지하세요
- 읽은 후 "학습 완료" 메시지만 출력하세요. 규칙 요약은 출력하지 마세요
- 인수가 없으면 사용 가능한 프로젝트 목록을 안내하세요

## 워크플로우 가이드
아래 파일들을 모두 읽고 숙지하세요.

- ${CLAUDE_PLUGIN_ROOT}/rules/workflow/jira.md — Jira REST API 호출(curl), 커스텀 필드 ID, QA Guideline 필드
- ${CLAUDE_PLUGIN_ROOT}/rules/workflow/git.md — 브랜치 네이밍, 커밋 컨벤션
- ${CLAUDE_PLUGIN_ROOT}/rules/workflow/figma.md — Figma MCP 사용법, 시안-코드 매핑 원칙
- ${CLAUDE_PLUGIN_ROOT}/rules/workflow/pr.md — PR 생성, 템플릿, 라벨 규칙
- ${CLAUDE_PLUGIN_ROOT}/rules/workflow/validation.md — 코드 수정 후 린트 검증

## 프로젝트별 파일 매핑

### platform-web
- ${CLAUDE_PLUGIN_ROOT}/rules/coding/naming.md
- ${CLAUDE_PLUGIN_ROOT}/rules/coding/naming-vue.md
- ${CLAUDE_PLUGIN_ROOT}/rules/coding/typescript.md
- ${CLAUDE_PLUGIN_ROOT}/rules/coding/vue.md
- ${CLAUDE_PLUGIN_ROOT}/rules/coding/css-scss.md
- ${CLAUDE_PLUGIN_ROOT}/rules/projects/platform-web.md
- ${CLAUDE_PLUGIN_ROOT}/rules/workflow/figma.md

### module-renderer
- ${CLAUDE_PLUGIN_ROOT}/rules/coding/naming.md
- ${CLAUDE_PLUGIN_ROOT}/rules/coding/naming-vue.md
- ${CLAUDE_PLUGIN_ROOT}/rules/coding/typescript.md
- ${CLAUDE_PLUGIN_ROOT}/rules/coding/vue.md
- ${CLAUDE_PLUGIN_ROOT}/rules/coding/react.md
- ${CLAUDE_PLUGIN_ROOT}/rules/coding/css-scss.md
- ${CLAUDE_PLUGIN_ROOT}/rules/projects/module-renderer.md

### module-design-system
- ${CLAUDE_PLUGIN_ROOT}/rules/coding/naming.md
- ${CLAUDE_PLUGIN_ROOT}/rules/coding/naming-vue.md
- ${CLAUDE_PLUGIN_ROOT}/rules/coding/typescript.md
- ${CLAUDE_PLUGIN_ROOT}/rules/coding/vue.md
- ${CLAUDE_PLUGIN_ROOT}/rules/coding/css-scss.md
- ${CLAUDE_PLUGIN_ROOT}/rules/projects/module-design-system.md

### dso-admin
- ${CLAUDE_PLUGIN_ROOT}/rules/coding/naming.md
- ${CLAUDE_PLUGIN_ROOT}/rules/coding/naming-react.md
- ${CLAUDE_PLUGIN_ROOT}/rules/coding/typescript.md
- ${CLAUDE_PLUGIN_ROOT}/rules/coding/react.md
- ${CLAUDE_PLUGIN_ROOT}/rules/coding/css-tailwind.md
- ${CLAUDE_PLUGIN_ROOT}/rules/projects/dso-admin.md
