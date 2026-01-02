# ReviewKit

코드 컨벤션 추출 및 브랜치 리뷰 자동화를 위한 Claude Code 명령어 셋.

## 설치

### 방법 1: 설치 스크립트 사용 (권장)

```bash
# 현재 프로젝트에 설치
./install.sh

# 특정 프로젝트에 설치
./install.sh /path/to/your/project
```

### 방법 2: 수동 복사

```bash
# .claude/commands 복사
cp -r .claude/commands/reviewkit.*.md /path/to/your/project/.claude/commands/

# .reviewkit 복사
cp -r .reviewkit /path/to/your/project/
```

## 사용법

### 1. 컨벤션 추출

프로젝트의 코드 패턴을 분석하여 `CONVENTIONS.md` 파일 생성:

```
/reviewkit.conventions
```

**결과**: 프로젝트 루트 및 주요 디렉토리에 `CONVENTIONS.md` 파일 생성

### 2. 브랜치 리뷰

현재 브랜치와 대상 브랜치를 비교하여 컨벤션 위반 사항 확인:

```
/reviewkit.review main
```

**결과**: 컨벤션 위반 목록 및 요약 출력

## 파일 구조

```
.claude/
└── commands/
    ├── reviewkit.conventions.md   # 컨벤션 추출 명령어
    └── reviewkit.review.md        # 브랜치 리뷰 명령어

.reviewkit/
├── templates/
│   ├── conventions-template.md    # CONVENTIONS.md 출력 템플릿
│   └── review-template.md         # 리뷰 결과 출력 템플릿
└── scripts/
    └── bash/
        └── detect-directories.sh  # 주요 디렉토리 감지 스크립트
```

## 커스터마이징

### 출력 형식 변경

`.reviewkit/templates/` 디렉토리의 템플릿 파일을 수정하여 출력 형식을 변경할 수 있습니다.

사용 가능한 변수:

**conventions-template.md:**
- `{{PROJECT_NAME}}` - 프로젝트 이름
- `{{DATE}}` - 생성 날짜
- `{{SCOPE}}` - 적용 범위
- `{{NAMING_RULES}}` - 네이밍 규칙
- `{{STRUCTURE_RULES}}` - 파일 구조 규칙
- `{{PATTERN_RULES}}` - 코드 패턴 규칙

**review-template.md:**
- `{{SOURCE_BRANCH}}` - 현재 브랜치
- `{{TARGET_BRANCH}}` - 대상 브랜치
- `{{DATE}}` - 실행 날짜
- `{{FILES_ANALYZED}}` - 분석된 파일 수
- `{{VIOLATIONS}}` - 위반 목록
- `{{SUMMARY}}` - 요약 통계

## 요구사항

- Claude Code CLI
- Git 저장소

## 라이선스

MIT
