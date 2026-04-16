# Medit Frontend Plugin

Medit 프론트엔드 팀의 AI 및 신규 멤버를 위한 프로젝트 컨벤션 가이드.

## 폴더 구조

```
medit-frontend-plugin/
├── rules/
│   ├── coding/                    # 코딩 규칙 (사전 학습용)
│   │   ├── naming.md              # 공통 네이밍 (파일/변수/상수/CSS)
│   │   ├── naming-vue.md          # Vue 전용 네이밍
│   │   ├── naming-react.md        # React 전용 네이밍
│   │   ├── typescript.md          # TypeScript 규칙
│   │   ├── vue.md                 # Vue 3 규칙
│   │   ├── react.md               # React 규칙
│   │   ├── css-scss.md            # SCSS + MDS 디자인 토큰 (Vue 프로젝트)
│   │   └── css-tailwind.md        # Tailwind + dso-admin 토큰
│   ├── workflow/                   # 워크플로우 (필요 시 로드)
│   │   ├── git.md                 # 브랜치 / 커밋 컨벤션
│   │   ├── pr.md                  # PR 컨벤션
│   │   ├── jira.md                # Jira 접속 / 워크플로우
│   │   └── figma.md               # Figma 디자인 → 코드
│   └── projects/                   # 프로젝트 특화 규칙
│       ├── platform-web.md
│       ├── module-renderer.md
│       ├── module-design-system.md
│       └── dso-admin.md
├── skills/                         # 스킬 정의 (예정)
├── hooks/                          # 훅 스크립트 (예정)
└── README.md
```

## 로딩 방식

| 구분 | 방식 | 예시 |
|------|------|------|
| 코딩 규칙 | `/learn` 스킬로 사전 학습 | `/learn platform-web` |
| 워크플로우 | 스킬 호출 시 자동 로드 | `/commit`, `/pr`, `/jira`, Figma URL |
| 프로젝트 정보 | `/learn` 시 해당 프로젝트 파일 포함 | |

## 프로젝트별 코딩 규칙

| 프로젝트 | 파일 |
|----------|------|
| platform-web | naming, naming-vue, typescript, vue, css-scss, projects/platform-web |
| module-renderer | naming, naming-vue, typescript, vue, react, css-scss, projects/module-renderer |
| module-design-system | naming, naming-vue, typescript, vue, css-scss, projects/module-design-system |
| dso-admin | naming, naming-react, typescript, react, css-tailwind, projects/dso-admin |

## 사전 설정

### 플러그인 등록

`~/.claude/settings.json`에 마켓플레이스와 플러그인을 추가한다:

```json
{
  "enabledPlugins": {
    "medit-frontend-plugin@medit": true
  },
  "extraKnownMarketplaces": {
    "medit": {
      "source": {
        "source": "directory",
        "path": "/Users/medit/Desktop/dev/medit-frontend-plugin"
      }
    }
  }
}
```

등록 후 Claude Code를 재시작하면 스킬과 훅이 자동으로 로드된다.

### 환경변수

Jira 연동을 위해 아래 환경변수를 설정해야 한다. 셸 프로파일(`~/.zshrc` 등)에 추가한다:

```bash
export JIRA_EMAIL="your-email@medit.com"
export JIRA_TOKEN="your-atlassian-api-token"
```

**API 토큰 발급 방법:**
1. https://id.atlassian.com/manage-profile/security/api-tokens 접속
2. **Create API token** 클릭
3. 생성된 토큰을 `JIRA_TOKEN`에 설정

설정 후 셸을 재시작하거나 `source ~/.zshrc`를 실행한다.

### Figma MCP 연동

Claude Code에서 Figma 파일을 직접 읽으려면 MCP 서버를 등록해야 한다:

```bash
# 최초 1회 설정
claude mcp add --transport http figma-remote-mcp https://mcp.figma.com/mcp
```

설정 후 Claude Code를 재시작하고 `/mcp` → **Authenticate**로 Figma 계정을 연결한다.
