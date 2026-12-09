<h1 align="center">SpecTrail · PC 부품 통합 검색 및 가격 비교</h1>

<p align="center">쇼핑몰별 PC 부품 정보와 규격을 정리해 판매처 가격·이력·기본 호환성을 조회하는 웹 서비스</p>
<p align="center"><strong>개인 프로젝트 · 2026.09.23 ~ 2026.10.14</strong></p>
<p align="center"><img src="assets/readme/overview.png" alt="GPU 규격 필터와 판매처별 가격 비교 화면" width="100%"></p>

## 1. 프로젝트 개요

### 1-1. 개발 배경과 목표

- **배경** · 판매처마다 다른 상품명과 규격 표기로 동일 조건의 가격 비교에 시간 소요
- **목표** · 공통 규격으로 검색하고 판매처 가격과 가격 이력을 한 화면에서 비교

### 1-2. 구현 범위

- 컴퓨존·다나와의 CPU·GPU·RAM·SSD·메인보드 수집
- 사이트별 파싱, 부품 규격 정규화, 가격 이력 저장, 웹 조회 구현

### 1-3. 기술 스택

| Category | Technologies |
| --- | --- |
| Languages | Python 3.10 · HTML · CSS · JavaScript |
| Data Collection | Requests · BeautifulSoup4 · lxml · Selenium |
| Web | Flask · Jinja · SVG |
| Database | PostgreSQL · psycopg |

### 1-4. 실행 환경 및 지원 범위

- **실행 환경** · Windows · Conda · Chrome/WebDriver · PostgreSQL
- **지원 범위** · 두 판매처의 5개 부품군 검색·가격 비교, CPU 소켓과 RAM 유형 기준 호환 후보 조회

## 2. 시스템 구성

### 2-1. 시스템 아키텍처

![PC 부품 수집·정제·가격 조회 구성](docs/images/system-architecture.png)

### 2-2. 서비스 흐름도

```mermaid
flowchart LR
  A["컴퓨존·다나와"] --> B["상품 목록·상세 수집"]
  B --> C["규격 정규화 및 상품 식별"]
  C --> D["가격·이력 저장"]
  D --> E["Flask 검색·상세 화면"]
```

## 3. 주요 기능

- **규격 검색** · 부품군·브랜드·규격 필터와 키워드 검색
- **판매처 및 가격 이력 비교** · 판매처별 가격과 일별 변동 차트 조회
- **기본 호환성 조회** · CPU 소켓 또는 RAM 유형과 일치하는 메인보드 조회

## 4. 문제 해결 및 배운 점

### 4-1. 데스크톱 RAM까지 제외되는 필터

- **증상** · 상품 상세 페이지 전체에 ‘노트북용’이 포함되면 정상 RAM도 제외
- **원인·조치** · 메뉴와 추천 상품 영역까지 검색한 범위 문제. 판별 대상 텍스트를 상품명과 실제 규격으로 축소
- **배운 점** · 분류 조건의 정확도는 정규식뿐 아니라 적용할 입력 범위에 좌우됨

### 4-2. RAM 규격 표기 차이로 인한 상품 식별 오류

- **증상** · `32GB (16GB*2)`의 총용량과 모듈 수, `(5600)`의 속도 일부를 잘못 추출
- **조치** · 용량·DDR 유형·속도·모듈 수를 분리해 상품 식별키에 반영
- **검증** · 합성 입력으로 속도가 다른 RAM과 용량이 다른 SSD가 각각 다른 키로 분리되는지 확인
- **배운 점** · 가격 비교 전, 상품 이름에서 비교 기준이 되는 규격을 분리하고 식별키로 고정해야 함

## 5. 한계와 개선 방향

- **수집 안정성** · 웹 페이지 구조 변경에 따라 파서 보완 필요 · 저장된 HTML로 사이트별 회귀 검사 확대
- **호환성 범위** · CPU 소켓·메모리 유형 기준 조회 · BIOS, 전원, 케이스 조건 검증 추가 필요
- **재현 환경** · 전체 초기 DB 스키마 별도 준비 · 새 DB에서의 초기화와 전체 수집·조회 검증 필요

## 6. 프로젝트 구조

```text
.
├─ src/                  # 판매처 수집·정규화·저장
├─ web/                  # Flask 조회 화면
├─ sql/                  # DB 유지보수 SQL
├─ docs/                 # 설계·변경·검증 기록
└─ run_daily_crawl.ps1   # 수집 실행 보조 스크립트
```

## 7. 설치 및 실행

- [실행 가이드](docs/run-guide.md)
- [Python 의존성](requirements.txt)

## 8. 관련 문서

- [프로젝트 상세 분석](docs/project-summary.md)
- [설계 결정](docs/decisions.md)
- [문제 해결 기록](docs/troubleshooting.md)
- [검증 범위](docs/validation.md)
