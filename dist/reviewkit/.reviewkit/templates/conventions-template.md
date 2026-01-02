<!--
  ============================================================================
  CONVENTIONS TEMPLATE
  ============================================================================
  This template defines the output format for CONVENTIONS.md files.

  Available Variables:

  | Variable          | Description                    | Example              |
  |-------------------|--------------------------------|----------------------|
  | {{PROJECT_NAME}}  | Project name                   | my-react-app         |
  | {{DATE}}          | Generation date (YYYY-MM-DD)   | 2026-01-02           |
  | {{SCOPE}}         | Convention scope               | src/components       |
  | {{NAMING_RULES}}  | Naming rules section content   | (auto-generated)     |
  | {{STRUCTURE_RULES}}| File structure rules content  | (auto-generated)     |
  | {{PATTERN_RULES}} | Code pattern rules content     | (auto-generated)     |

  Customization Tips:
  - Add/remove sections as needed
  - Change section titles to match your team's language
  - Add custom headers or footers
  - Include team-specific guidelines manually

  If a variable is not available, it will be replaced with an empty string.
  ============================================================================
-->

# 코드 컨벤션

**프로젝트**: {{PROJECT_NAME}}
**생성일**: {{DATE}}
**적용 범위**: {{SCOPE}}

---

## 네이밍 규칙

{{NAMING_RULES}}

## 파일 구조

{{STRUCTURE_RULES}}

## 코드 패턴

{{PATTERN_RULES}}

---

*이 문서는 `/reviewkit.conventions` 명령어로 자동 생성되었습니다.*
*수동 편집 가능하며, 재생성 시 기존 파일은 `.bak`으로 백업됩니다.*
