# ReviewKit

> Claude Code 기반의 코드 컨벤션 분석 및 리뷰 자동화 도구

[GitHub spec-kit](https://github.com/github/spec-kit)에서 영감을 받아, **코드 컨벤션 추출**과 **브랜치 리뷰**를 자동화하는 Claude Code 명령어 셋입니다.

## 개요

ReviewKit은 두 가지 핵심 기능을 제공합니다:

1. **컨벤션 추출** (`/reviewkit.conventions`): 소스 코드를 분석하여 공통된 패턴과 규칙을 자동으로 `CONVENTIONS.md`에 문서화
2. **브랜치 리뷰** (`/reviewkit.review`): 병합 대상 브랜치와 현재 브랜치의 차이를 분석하여 컨벤션 위반 사항을 리스트업

## 설치

### 요구사항

- [Claude Code CLI](https://claude.com/claude-code) 설치
- Git 저장소

### 설치 방법

프로젝트 루트에 다음 디렉토리 구조를 복사합니다:

```bash
# 저장소 클론
git clone https://github.com/your-username/reviewkit.git

# 기존 프로젝트에 적용
cp -r reviewkit/.claude your-project/
cp -r reviewkit/.reviewkit your-project/
```

## 명령어

### 코드 리뷰 명령어

| 명령어 | 설명 |
|--------|------|
| `/reviewkit.conventions` | 소스 코드에서 공통 패턴을 분석하여 CONVENTIONS.md 생성 |
| `/reviewkit.review <branch>` | 지정한 브랜치와의 차이를 분석하여 컨벤션 위반 사항 리스트업 |

## 사용 예시

### 1. 컨벤션 추출

소스 코드를 분석하여 프로젝트의 코딩 컨벤션을 자동으로 문서화합니다:

```
/reviewkit.conventions
```

**출력 예시** (`CONVENTIONS.md`):

```markdown
# 코드 컨벤션

## 네이밍 규칙
- 컴포넌트: PascalCase (예: `UserProfile.tsx`)
- 유틸리티 함수: camelCase (예: `formatDate.ts`)
- 상수: UPPER_SNAKE_CASE (예: `MAX_RETRY_COUNT`)

## 파일 구조
- 컴포넌트당 하나의 파일
- 테스트 파일은 `__tests__` 디렉토리에 위치

## 코드 패턴
- React 함수형 컴포넌트 사용
- 커스텀 훅은 `use` 접두사 필수
...
```

### 2. 브랜치 리뷰

병합할 브랜치를 지정하여 컨벤션 위반 사항을 검사합니다:

```
/reviewkit.review feature/new-login
```

**출력 예시**:

```markdown
# 브랜치 리뷰 결과

**Source**: `feature/new-login`
**Target**: `main`

## 컨벤션 위반 사항

### 네이밍 규칙 위반
- [ ] `src/components/login_form.tsx`: 파일명이 snake_case (기대값: `LoginForm.tsx`)
- [ ] `src/utils/HandleAuth.ts`: 유틸리티 함수가 PascalCase (기대값: `handleAuth.ts`)

### 코드 패턴 위반
- [ ] `src/components/UserCard.tsx:15`: 클래스 컴포넌트 사용 (기대값: 함수형 컴포넌트)

## 요약
- 총 위반 사항: 3건
- 심각도: 낮음 (스타일 관련)
```

## 디렉토리 구조

```
your-project/
├── .claude/
│   ├── commands/           # Claude Code 슬래시 명령어
│   │   ├── reviewkit.conventions.md
│   │   ├── reviewkit.review.md
│   │   └── ...
│   └── settings.local.json
├── .reviewkit/
│   ├── scripts/
│   │   └── bash/              # 유틸리티 스크립트
│   └── templates/             # 문서 템플릿
│       ├── conventions-template.md
│       └── review-template.md
└── CONVENTIONS.md             # 생성된 컨벤션 문서
```

## 템플릿 커스터마이징

각 명령어는 `.reviewkit/templates/` 디렉토리의 템플릿을 기반으로 동작합니다.
프로젝트에 맞게 템플릿을 수정하여 출력 형식을 커스터마이징할 수 있습니다.

### 템플릿 변수

| 변수 | 설명 |
|------|------|
| `$ARGUMENTS` | 명령어에 전달된 인자 |
| `[DATE]` | 현재 날짜 |
| `[FEATURE NAME]` | 기능 이름 |
| `[BRANCH_NAME]` | 브랜치 이름 |

## 철학

### Convention-First Review

코드 리뷰에서 컨벤션 검사를 자동화하여:

- **일관된 코드 스타일 유지**: 팀 전체가 동일한 규칙을 따르도록 보장
- **리뷰어의 인지 부하 감소**: 스타일 지적 대신 로직 리뷰에 집중
- **팀 내 암묵지의 명시화**: 코드에 숨어있는 패턴을 문서화

> 이 프로젝트는 [spec-kit](https://github.com/github/spec-kit)의 템플릿 기반 접근 방식에서 영감을 받았습니다.

## 기여

이슈와 PR을 환영합니다!

## 라이선스

MIT License
