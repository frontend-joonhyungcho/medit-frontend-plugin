#!/bin/bash
PLUGIN_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
W="$PLUGIN_ROOT/rules/workflow"
C="$PLUGIN_ROOT/rules/coding"
P="$PLUGIN_ROOT/rules/projects"

load_workflow() {
  cat "$W/jira.md" "$W/git.md" "$W/pr.md" "$W/validation.md"
}

PROJECT="${CLAUDE_PROJECT:-$(cat /tmp/.claude-project 2>/dev/null)}"
rm -f /tmp/.claude-project

case "$PROJECT" in
  platform-web)
    load_workflow
    cat "$W/figma.md" "$C/naming.md" "$C/naming-vue.md" "$C/typescript.md" "$C/vue.md" "$C/css-scss.md" "$P/platform-web.md"
    ;;
  module-renderer)
    load_workflow
    cat "$C/naming.md" "$C/naming-vue.md" "$C/typescript.md" "$C/vue.md" "$C/react.md" "$C/css-scss.md" "$P/module-renderer.md"
    ;;
  module-design-system)
    load_workflow
    cat "$C/naming.md" "$C/naming-vue.md" "$C/typescript.md" "$C/vue.md" "$C/css-scss.md" "$P/module-design-system.md"
    ;;
  dso-admin)
    load_workflow
    cat "$C/naming.md" "$C/naming-react.md" "$C/typescript.md" "$C/react.md" "$C/css-tailwind.md" "$P/dso-admin.md"
    ;;
esac
