---
name: learn
description: 프로젝트별 코딩 컨벤션을 일괄 학습합니다
disable-model-invocation: false
argument-hint: "<platform-web|module-renderer|module-design-system|dso-admin>"
allowed-tools: Read
---

## 지침
- $ARGUMENTS에 해당하는 프로젝트의 규칙 파일을 모두 읽고 핵심 규칙을 숙지하세요
- 읽은 후 프로젝트별 주요 규칙을 간결하게 요약하여 출력하세요
- 인수가 없으면 사용 가능한 프로젝트 목록을 안내하세요

## 프로젝트별 파일 매핑

### platform-web
- ${CLAUDE_PLUGIN_ROOT}/rules/coding/naming.md
- ${CLAUDE_PLUGIN_ROOT}/rules/coding/naming-vue.md
- ${CLAUDE_PLUGIN_ROOT}/rules/coding/typescript.md
- ${CLAUDE_PLUGIN_ROOT}/rules/coding/vue.md
- ${CLAUDE_PLUGIN_ROOT}/rules/coding/css-scss.md
- ${CLAUDE_PLUGIN_ROOT}/rules/projects/platform-web.md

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
