---
description: 소스 코드를 분석하여 프로젝트의 코딩 컨벤션을 추출하고 계층적 CONVENTIONS.md 파일로 생성합니다.
---

# /reviewkit.conventions

프로젝트 코드베이스를 분석하여 코딩 컨벤션을 추출하고 문서화합니다.

## Execution Flow

### 1. 사전 조건 확인

먼저 프로젝트 환경을 확인합니다:

1. **Git 저장소 확인**: `git rev-parse --git-dir` 실행
   - 실패 시: "❌ Git 저장소가 아닙니다. 프로젝트 루트에서 실행해주세요." 출력 후 종료
2. **프로젝트 루트 확인**: `git rev-parse --show-toplevel`로 루트 경로 확인
3. **.gitignore 로드**: 존재 시 제외 패턴으로 사용

### 2. 프로젝트 분석

다음 정보를 수집합니다:

1. **프로젝트 이름**: `package.json`의 name 필드 또는 디렉토리명
2. **파일 목록 수집**:
   ```bash
   find . -type f \( -name "*.js" -o -name "*.ts" -o -name "*.jsx" -o -name "*.tsx" -o -name "*.py" -o -name "*.java" -o -name "*.go" -o -name "*.rs" -o -name "*.rb" -o -name "*.php" \) -not -path "*/node_modules/*" -not -path "*/.git/*" -not -path "*/dist/*" -not -path "*/build/*" -not -path "*/vendor/*"
   ```
3. **주요 디렉토리 감지**:
   - 휴리스틱 기반: src, lib, app, components, utils, services, api, models 등
   - 파일 수 기준: 소스 파일 10개 이상인 디렉토리

### 3. 패턴 추출

각 범위(전역, 디렉토리별)에 대해 다음 패턴을 분석합니다:

#### 네이밍 규칙 분석
- **파일명 패턴**: camelCase, PascalCase, kebab-case, snake_case 등
- **확장자별 패턴**: `.component.tsx`, `.service.ts`, `.test.js` 등
- **접두사/접미사**: use*.ts (hooks), *.spec.ts (tests) 등

#### 파일 구조 분석
- **디렉토리 구성**: 컴포넌트별 폴더, 기능별 폴더 등
- **index 파일 사용 여부**
- **테스트 파일 위치**: 같은 폴더, __tests__ 폴더 등

#### 코드 패턴 분석 (샘플 파일 읽기)
- **Import 스타일**: 절대 경로 vs 상대 경로
- **Export 스타일**: named export vs default export
- **컴포넌트 스타일**: 함수형 vs 클래스형
- **타입 정의 위치**: 같은 파일, 별도 types 파일 등

### 4. CONVENTIONS.md 생성

#### 전역 CONVENTIONS.md (루트)
프로젝트 전체에 적용되는 규칙을 포함합니다.

#### 디렉토리별 CONVENTIONS.md
주요 디렉토리마다 해당 디렉토리에 특화된 규칙을 포함합니다.

#### 기존 파일 백업
이미 CONVENTIONS.md가 존재하면 `.bak` 확장자로 백업합니다.

#### 템플릿 사용
`.reviewkit/templates/conventions-template.md`가 있으면 해당 템플릿을 사용합니다.
없으면 아래 기본 형식을 사용합니다:

```markdown
# 코드 컨벤션

**프로젝트**: {프로젝트명}
**생성일**: {날짜}
**적용 범위**: {범위}

---

## 네이밍 규칙

{추출된 네이밍 규칙}

## 파일 구조

{추출된 구조 규칙}

## 코드 패턴

{추출된 코드 패턴}
```

### 5. 결과 보고

다음 형식으로 결과를 출력합니다:

```markdown
## 컨벤션 추출 완료

**프로젝트**: {프로젝트명}
**분석된 파일**: {파일 수}개
**주요 디렉토리**: {디렉토리 수}개

### 생성된 파일

| 경로 | 규칙 수 | Scope |
|------|---------|-------|
| `/CONVENTIONS.md` | {수} | 전역 |
| `/src/components/CONVENTIONS.md` | {수} | components |
| ... | ... | ... |

다음 단계: `/reviewkit.review <branch>`로 컨벤션 준수 여부 확인
```

## Error Handling

| 상황 | 메시지 |
|------|--------|
| Git 저장소가 아님 | ❌ Git 저장소가 아닙니다. 프로젝트 루트에서 실행해주세요. |
| 소스 파일 없음 | ⚠️ 분석할 소스 파일을 찾을 수 없습니다. 소스 코드를 추가한 후 다시 실행해주세요. |
| 템플릿 오류 | ⚠️ 템플릿 파일 형식이 잘못되었습니다: {경로} |

## Notes

- 분석은 정적 분석 기반이며, 런타임 동작은 분석하지 않습니다
- 패턴 추출의 정확도는 프로젝트 코드의 일관성에 따라 달라집니다
- 수동으로 CONVENTIONS.md를 편집해도 됩니다 (재실행 시 백업됨)
