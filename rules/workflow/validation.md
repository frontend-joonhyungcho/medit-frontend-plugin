# 코드 수정 후 검증

코드를 수정한 후, 커밋 또는 완료 보고 전에 반드시 수행한다.

## Lint 검증

변경된 파일에 대해 lint를 실행하고, 에러가 있으면 수정한다.

```bash
npx eslint {변경된 파일}
npx stylelint {변경된 파일}
```

- warning은 보고만, error는 반드시 수정
- lint 규칙을 disable하는 주석(`// eslint-disable`, `/* stylelint-disable */`)은 사용자 승인 없이 추가하지 않는다
