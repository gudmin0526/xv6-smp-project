## Overview

본 프로젝트는 HYU-ELE3021-OS 과목에서 xv6 기반으로 구현했던 
MLFQ–MoQ 스케줄러를 요구사항 중심의 소프트웨어 개발 관점에서 재정의하고 
설계 및 검증 체계를 구조화한 리팩토링 작업입니다.

초기 구현이 기능 동작 중심이었다면, 이번 개선에서는 다음 네 가지에 중점을 두었습니다.

1. EARS 기반 소프트웨어 요구사항 명세 수립  
2. 상태 전이표(FSM) 및 시퀀스 다이어그램을 통한 아키텍처 구조화  
3. Git 기반 산출물 형상 관리 및 요구사항–설계–코드 간 추적성 확보  
4. 테스트 설계를 통한 동작 검증 및 관측 가능한 지표 기반 분석 

**Key Concept**

- MLFQ(Multi-Level Feedback Queue): 다단계 피드백 큐를 통한 공정성 및 우선순위 스케줄링
- MoQ(Monopoly Queue): 사용자/시스템의 요청에 따라 CPU 자원을 독점적으로 사용하는 스케줄링

## Quick Start

### Build

````bash
make CPUS=1
make fs.img
````

### Run

```bash
./boot.sh
```

### Test

TBD

## Repository Structure

```tex
- docs/    : TBD
- kernel/  : TBD
- scripts/ : TBD
- user/    : TBD
```

## Documentation

```
- wiki/    : TBD
```

## Git Strategy

본 프로젝트는 변경 범위를 명확화 및 추적성 확보를 위해 작업 단위를 분리하고, 브랜치/커밋 규칙을 일관되게 적용합니다.

### Branch Strategy

```
- main        : 안정 브랜치(빌드 및 기본 테스트 통과 기준)

- feat/<topic>: 기능 추가/리팩토링 단위 브랜치  
  - 예: `feat/ears-requirements`, `feat/fsm-transition-table`, `feat/test-suite`

- fix/<issue> : 버그 대응 브랜치  
  - 예: `fix/moq-switching`, `fix/boosting-condition`

- docs/<topic>: 문서 업데이트 브랜치
  - 예: `docs/wiki-structure`
```

**작업 흐름:**

1) `feat/*` 또는 `fix/*`에서 작업  
2) 빌드, 정적 분석, 기본 테스트 통과 확인  
3) `main`에 병합

### Commit Strategy

- 한 커밋은 하나의 목적만 포함(기능/리팩토링/버그/문서/테스트)
- 가능한 작은 단위로 자주 커밋
- 커밋 메시지는 변경 의도가 드러나게 작성

**권장 형식:**

- `<type>: <summary> (REQ-xx, TC-xx)`

**`type` 예시:**

```
- feat     : 기능 추가/동작 변경
- refactor : 동작 유지하며 구조 개선
- fix      : 버그 수정
- test     : 테스트 추가/수정
- docs     : 문서 추가/수정
- chore    : 스크립트/설정 변경
```

**작성 예시**:

```
- docs: add EARS requirements (REQ-01~REQ-12)
- refactor: simplify MLFQ transitions (REQ-06, REQ-08)
- test: add MoQ transition test (TC-09)
- fix: prevent MoQ tasks from being moved by MLFQ (REQ-04)
```

