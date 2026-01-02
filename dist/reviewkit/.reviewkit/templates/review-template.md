<!--
  ============================================================================
  REVIEW TEMPLATE
  ============================================================================
  This template defines the output format for branch review results.

  Available Variables:

  | Variable            | Description                    | Example              |
  |---------------------|--------------------------------|----------------------|
  | {{SOURCE_BRANCH}}   | Current branch name            | feature/user-auth    |
  | {{TARGET_BRANCH}}   | Target branch for comparison   | main                 |
  | {{DATE}}            | Review execution date          | 2026-01-02           |
  | {{FILES_ANALYZED}}  | Number of files analyzed       | 12                   |
  | {{FILES_CHANGED}}   | Number of files with changes   | 5                    |
  | {{VIOLATIONS}}      | Violation details section      | (auto-generated)     |
  | {{SUMMARY}}         | Summary statistics section     | (auto-generated)     |

  Severity Icons (used in {{VIOLATIONS}} and {{SUMMARY}}):
  - Error:   red circle
  - Warning: yellow circle
  - Info:    blue circle

  Customization Tips:
  - Reorder sections to match your workflow
  - Add custom headers or context
  - Modify table formats
  - Include links to convention documentation

  If a variable is not available, it will be replaced with an empty string.
  ============================================================================
-->

## 브랜치 리뷰 결과

**Source**: `{{SOURCE_BRANCH}}`
**Target**: `{{TARGET_BRANCH}}`
**실행 일시**: {{DATE}}
**분석된 파일**: {{FILES_ANALYZED}}개

---

{{VIOLATIONS}}

---

### 요약

{{SUMMARY}}

---

*이 리뷰는 `/reviewkit.review` 명령어로 생성되었습니다.*
