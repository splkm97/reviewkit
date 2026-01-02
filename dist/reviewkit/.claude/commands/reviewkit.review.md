---
description: 현재 브랜치와 대상 브랜치의 diff를 분석하여 CONVENTIONS.md에 정의된 규칙 위반 사항을 리스트업합니다.
---

# /reviewkit.review

## User Input

```text
$ARGUMENTS
```

대상 브랜치와 비교하여 컨벤션 준수 여부를 확인합니다.

## Execution Flow

### 1. 입력 파싱

`$ARGUMENTS`에서 대상 브랜치명을 추출합니다.
- 인자가 없으면: "⚠️ 대상 브랜치를 지정해주세요. 사용법: `/reviewkit.review <branch>`" 출력 후 종료

### 2. 사전 조건 확인

1. **Git 저장소 확인**:
   ```bash
   git rev-parse --git-dir
   ```
   - 실패 시: "❌ Git 저장소가 아닙니다. 프로젝트 루트에서 실행해주세요." (E103)

2. **대상 브랜치 존재 확인**:
   ```bash
   git rev-parse --verify <target-branch>
   ```
   - 실패 시: "❌ 브랜치 '{branch}'를 찾을 수 없습니다." (E101)
   - 사용 가능한 브랜치 목록도 함께 출력

3. **현재 브랜치 확인**:
   ```bash
   git branch --show-current
   ```
   - 대상 브랜치와 동일하면: "⚠️ 현재 브랜치와 대상 브랜치가 동일합니다." (E104)

4. **CONVENTIONS.md 존재 확인**:
   - 루트에 CONVENTIONS.md가 없으면:
     "⚠️ CONVENTIONS.md 파일이 없습니다. 먼저 `/reviewkit.conventions`를 실행하여 프로젝트 컨벤션을 추출해주세요." (E102)

### 3. Diff 수집

변경된 파일 목록을 수집합니다:

```bash
git diff <target-branch>...HEAD --name-status
```

- **A** (Added), **M** (Modified) 파일만 분석
- **D** (Deleted) 파일은 제외
- .gitignore 패턴에 해당하는 파일 제외

### 4. 컨벤션 로드

각 변경 파일에 대해 적용 가능한 컨벤션을 로드합니다:

#### 계층 탐색 (파일 위치에서 루트까지)

예시: `src/components/common/Button.tsx` 분석 시
1. `src/components/common/CONVENTIONS.md` (존재 시)
2. `src/components/CONVENTIONS.md` (존재 시)
3. `src/CONVENTIONS.md` (존재 시)
4. `/CONVENTIONS.md` (항상 적용)

#### 병합 규칙
- **동일 카테고리의 규칙**: 가장 구체적인 (하위) 규칙 적용
- **다른 카테고리의 규칙**: 모두 병합

### 5. 위반 검사

각 파일에 대해 다음을 검사합니다:

#### 네이밍 규칙 검사
- 파일명이 해당 디렉토리의 네이밍 규칙을 따르는지 확인
- 예: components 폴더의 PascalCase 규칙

#### 코드 패턴 검사 (diff 내용 분석)
- 변경된 코드가 정의된 패턴을 따르는지 확인
- 예: 함수형 컴포넌트 사용, import 스타일 등

#### 위반 정보 수집
각 위반에 대해 다음 정보를 수집:
- 파일 경로
- 라인 번호 (해당 시)
- 위반 내용
- 기대값
- 적용된 CONVENTIONS.md 출처

### 6. 결과 출력

#### 위반 발견 시

템플릿(`.reviewkit/templates/review-template.md`)이 있으면 사용하고, 없으면 아래 형식 사용:

```markdown
## 브랜치 리뷰 결과

**Source**: `{현재 브랜치}`
**Target**: `{대상 브랜치}`
**분석된 파일**: {파일 수}개
**변경된 파일**: {변경 파일 수}개

---

### 컨벤션 위반 사항

#### 네이밍 규칙 위반 ({수})

| 파일 | 위반 내용 | 기대값 | 출처 |
|------|----------|--------|------|
| `경로` | 설명 | 기대값 | CONVENTIONS.md 경로 |

#### 코드 패턴 위반 ({수})

| 파일:라인 | 위반 내용 | 기대값 | 출처 |
|-----------|----------|--------|------|
| `경로:라인` | 설명 | 기대값 | CONVENTIONS.md 경로 |

---

### 요약

| 심각도 | 개수 |
|--------|------|
| 🔴 Error | {수} |
| 🟡 Warning | {수} |
| 🔵 Info | {수} |

**총 위반**: {총 수}건
```

#### 위반 없음

```markdown
## 브랜치 리뷰 결과

**Source**: `{현재 브랜치}`
**Target**: `{대상 브랜치}`
**분석된 파일**: {파일 수}개

---

✅ **위반 사항 없음**

모든 변경사항이 프로젝트 컨벤션을 준수합니다.
```

## Error Handling

| 코드 | 상황 | 메시지 |
|------|------|--------|
| E101 | 대상 브랜치 없음 | ❌ 브랜치 '{branch}'를 찾을 수 없습니다. |
| E102 | CONVENTIONS.md 없음 | ⚠️ CONVENTIONS.md 파일이 없습니다. `/reviewkit.conventions`를 먼저 실행해주세요. |
| E103 | Git 저장소 아님 | ❌ Git 저장소가 아닙니다. 프로젝트 루트에서 실행해주세요. |
| E104 | 동일 브랜치 | ⚠️ 현재 브랜치와 대상 브랜치가 동일합니다. |

## Notes

- 이 명령어는 읽기 전용이며 파일을 수정하지 않습니다
- 위반 심각도는 규칙 정의에 따라 결정됩니다 (기본: Warning)
- 중첩된 디렉토리의 경우 가장 가까운 상위 CONVENTIONS.md가 적용됩니다
