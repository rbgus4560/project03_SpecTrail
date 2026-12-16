<h1 align="center">SpecTrail · PC 부품 통합 검색 및 가격 비교</h1>

<p align="center">쇼핑몰별 PC 부품 정보와 규격을 정리해 판매처 가격·이력·기본 호환성을 조회하는 웹 서비스</p>

<p align="center"><strong>개인 프로젝트 · 2026.09.23 ~ 2026.10.14</strong></p>

<p align="center">
  <code>Python</code> · <code>Flask</code> · <code>BeautifulSoup4</code> · <code>Selenium</code> · <code>PostgreSQL</code>
</p>

<p align="center"><img src="assets/readme/overview.png" alt="GPU 규격 필터와 판매처별 가격 비교 화면" width="100%"></p>

## 1. 프로젝트 개요

### 1-1. 개발 배경과 목표

- **배경** · 판매처마다 다른 상품명과 규격 표기로 동일 조건의 가격 비교에 시간 소요
- **목표** · 공통 규격으로 검색하고 판매처 가격과 가격 이력을 한 화면에서 비교

### 1-2. 구현 범위

- 컴퓨존·다나와의 CPU·GPU·RAM·SSD·메인보드 수집
- 사이트별 파싱, 부품 규격 정규화, 가격 이력 저장, 웹 조회 구현

### 1-3. 기술 스택

| 영역 | 기술 | 용도 |
| --- | --- | --- |
| 데이터 수집 | Requests · BeautifulSoup4 · lxml · Selenium | 컴퓨존 HTML 파싱, 다나와 브라우저 수집 |
| 데이터 정제 | Python 3.10 | 상품명·부품 규격 정규화, 동일 상품 식별 |
| DB·저장소 | PostgreSQL · psycopg | 상품·규격·판매 정보·가격 이력 저장 및 조회 |
| 백엔드 | Flask | 검색 요청과 필터 조건 처리, 상품 상세 데이터 조회 |
| 프런트엔드 | Jinja · HTML · CSS · JavaScript · SVG | 검색·상세 화면, 규격 필터, 가격 변동 차트 |
| 자동화 | Windows 작업 스케줄러 · PowerShell | 예약 수집 실행, 출력·종료 코드 기록 |
| 개발 도구 | Conda · Git · GitHub | Python 실행 환경 관리, 버전 관리 및 코드 공유 |

### 1-4. 실행 환경 및 지원 범위

- **실행 환경** · Windows · Conda · Chrome/WebDriver · PostgreSQL
- **지원 범위** · 두 판매처의 5개 부품군 검색·가격 비교, CPU 소켓과 RAM 유형 기준 호환 후보 조회

## 2. 시스템 구성

### 2-1. 시스템 아키텍처

![PC 부품 수집·정제·가격 조회 구성](docs/04_시스템_구성도/01_시스템_구성도.png)

- **수집기** · 컴퓨존·다나와의 상품 목록과 상세 정보를 수집
- **정제·저장** · 판매처별 규격을 통일하고 상품과 판매처 가격을 PostgreSQL에 저장
- **웹 화면** · Flask에서 검색 결과와 상품별 가격 이력 제공

### 2-2. 서비스 흐름도

```mermaid
flowchart LR
  A["컴퓨존·다나와"] --> B["상품 목록·상세 수집"]
  B --> C["규격 정규화 및 상품 식별"]
  C --> D["가격·이력 저장"]
  D --> E["Flask 검색·상세 화면"]
```

### 2-3. 상품 수집 및 가격 기록 흐름

1. 컴퓨존·다나와에서 상품명, 부품 규격, 판매점, 가격을 수집합니다.
2. 상품명과 규격을 정규화해 기준 상품과 부품군별 규격을 저장합니다. RAM은 기존 상품과 매칭되면 해당 `product_id`를 재사용합니다.
3. 기준 상품에 판매 정보를 연결하고, 반환된 `offer_id`로 이번 수집 가격을 이력에 추가합니다.

정기 수집은 Windows 작업 스케줄러가 [PowerShell 스크립트](Run_SpecTrail_Crawl.ps1)를 호출하고, 스크립트가 Python 수집기를 실행하는 방식입니다. 설정 항목은 [예약 수집 설정](docs/run-guide.md#예약-수집-설정)에서 확인할 수 있습니다.

### 2-4. 데이터베이스 구조

**기준 상품 → 판매 정보 → 가격 이력**이 가격 비교의 중심입니다. 기준 상품에는 분류·브랜드와 부품별 상세 규격이 연결되고, 판매 정보에는 수집 사이트와 실제 판매점이 연결됩니다. 수집 실행 기록은 수집 사이트와 부품 분류를 기준으로 관리합니다.

#### 가격 비교

```mermaid
erDiagram
    direction LR
    product ||..o{ product_offer : product_id
    product_offer ||..o{ price_history : offer_id

    product {
        int product_id PK
        int category_id FK
        int brand_id FK
        string normalized_name
    }
    product_offer {
        int offer_id PK
        int product_id FK
        int seller_id FK
        int retailer_id FK
        string source_product_id
    }
    price_history {
        int offer_id FK
        int price
        datetime collected_at
    }
```

#### 상품 분류와 부품 규격

```mermaid
erDiagram
    direction LR
    category ||..o{ product : category_id
    brand ||..o{ product : brand_id
    product ||..o| cpu_spec : product_id
    product ||..o| gpu_spec : product_id
    product ||..o| ram_spec : product_id
    product ||..o| ssd_spec : product_id
    product ||..o| motherboard_spec : product_id
    cpu_model ||..o{ cpu_spec : cpu_model_id
    gpu_model ||..o{ gpu_spec : gpu_model_id
    brand ||..o{ cpu_model : vendor_brand_id
    brand ||..o{ gpu_model : vendor_brand_id

    category {
        int category_id PK
        string category_code
    }
    brand {
        int brand_id PK
        string brand_name
    }
    product {
        int product_id PK
        int category_id FK
        int brand_id FK
    }
    cpu_spec {
        int product_id FK
        int cpu_model_id FK
    }
    gpu_spec {
        int product_id FK
        int gpu_model_id FK
    }
    ram_spec {
        int product_id FK
    }
    ssd_spec {
        int product_id FK
    }
    motherboard_spec {
        int product_id FK
    }
    cpu_model {
        int cpu_model_id PK
        int vendor_brand_id FK
        string model_name
    }
    gpu_model {
        int gpu_model_id PK
        int vendor_brand_id FK
        string model_name
    }
```

#### 판매처와 수집 실행

```mermaid
erDiagram
    direction LR
    seller ||..o{ product_offer : seller_id
    retailer ||..o{ product_offer : retailer_id
    seller ||..o{ crawl_log : seller_id
    category ||..o{ crawl_log : category_id

    seller {
        int seller_id PK
        string seller_name
    }
    retailer {
        int retailer_id PK
        string retailer_name
    }
    product_offer {
        int offer_id PK
        int seller_id FK
        int retailer_id FK
    }
    category {
        int category_id PK
        string category_code
    }
    crawl_log {
        int crawl_log_id PK
        int seller_id FK
        int category_id FK
        string status
        int collected_count
    }
```

> ERD는 저장·조회 코드의 키 사용을 바탕으로 재구성했습니다. 전체 생성 DDL이 없어 실제 제약 선언, 컬럼 타입, 가격 이력의 PK는 확인 범위에서 제외했습니다.

<details>
<summary>복합 키와 저장 규칙 보기</summary>

| 테이블 | 삽입·갱신 기준 |
| --- | --- |
| `product` | `(category_id, brand_id, normalized_name)`이 같으면 기존 기준 상품을 갱신합니다. |
| `product_offer` | `(seller_id, retailer_id, source_product_id)`가 같으면 판매 정보를 갱신합니다. `seller_id`는 수집 사이트, `retailer_id`는 실제 판매점을 가리킵니다. |

- **부품 규격** · 부품군별 규격을 `product_id` 기준으로 삽입하거나 갱신합니다.
- **판매 정보** · 다나와는 같은 상품·사이트의 기존 판매 정보를 비활성화한 뒤 이번에 수집한 유효 판매 정보를 활성화합니다. 컴퓨존은 상품별 판매 정보 한 건을 반영합니다.
- **가격 이력** · 판매 정보가 갱신되어도 관측 가격은 `offer_id`에 연결된 새 행으로 추가합니다. 상품·규격·판매 정보·가격은 한 트랜잭션에서 저장하며 오류가 나면 롤백합니다.

[공통 저장 코드](SpecTrail_Crawler/db/base_repository.py) · [규격 저장 코드](SpecTrail_Crawler/db/spec_repository.py) · [키를 사용하는 RAM 정리 SQL](sql/reset_compuzone_ram_before_recrawl.sql)

</details>

### 2-5. 시스템 화면

![GPU 규격 필터와 판매처별 가격, 최근 가격 변동 차트.](assets/readme/overview.png)

> GPU 규격 필터와 판매처별 가격, 최근 가격 변동 차트.

## 3. 주요 기능

### 3-1. 부품 규격 검색

- 부품군에 따라 브랜드와 세부 규격으로 목록 필터링
- 상품명을 입력해 원하는 부품 검색

### 3-2. 판매처 가격 비교 및 이력 조회

- **현재 가격 비교** · 상품 상세에서 활성 판매처별 최근 수집 가격과 수집 시각을 비교하고, 현재 최저가를 확인합니다.
- **가격 이력 조회** · 최근 1주일간 수집된 날짜별 최저가를 차트로 확인합니다.

### 3-3. 기본 호환성 조회

- CPU 소켓이 일치하는 메인보드 후보 조회
- RAM 유형을 기준으로 메인보드 후보 조회

## 4. 문제 해결

### 4-1. 데스크톱 RAM까지 제외되는 필터

- **문제** · 컴퓨존 수집 중 정상 데스크톱 RAM도 필터에 걸려 제외됐습니다.
- **원인·조치** · 페이지 전체를 검사하면서 메뉴와 추천 영역의 ‘노트북용’ 문구까지 판별에 포함했습니다. 검사 범위를 실제 상품명과 규격으로 좁혔습니다.
- **해결** · 해당 상품의 정보에 ‘노트북용’ 또는 SO-DIMM 표기가 있을 때만 제외하도록 수정했습니다.
- **결과** · 수정 코드에서 필터 입력이 상품명과 규격으로 제한된 것을 확인했습니다.

### 4-2. RAM 규격 표기 차이로 인한 상품 식별 오류

- **문제** · `32GB (16GB*2)`의 총용량과 모듈 수가 섞이거나, `(5600)`이 `600`으로 잘못 추출됐습니다.
- **원인·조치** · 상품명에 용량·모듈 수·속도가 함께 쓰여 숫자의 용도를 구분해야 했습니다. 용량과 모듈 수를 따로 추출하고, 상품명 끝 괄호의 속도는 전체 숫자를 읽도록 수정했습니다.
- **해결** · 총용량·DDR 유형·속도·모듈 수를 정규화해 상품 식별키에 반영했습니다.
- **결과** · 합성 입력 검사에서 속도가 다른 RAM이 서로 다른 식별키로 분리되는 것을 확인했습니다.

## 5. 한계와 개선 방향

**수집 안정성**

- **한계** · 웹 페이지 구조 변경에 따라 파서 보완 필요
- **개선 방향** · 저장된 HTML로 사이트별 회귀 검사 확대

**호환성 범위**

- **한계** · CPU 소켓·메모리 유형 기준 조회
- **개선 방향** · BIOS, 전원, 케이스 조건 검증 추가 필요

**재현 환경**

- **한계** · 전체 초기 DB 스키마 별도 준비
- **개선 방향** · 새 DB에서의 초기화와 전체 수집·조회 검증 필요

## 6. 프로젝트 구조

```text
.
├─ SpecTrail_Crawler/
│  ├─ main.py              # 수집 실행 진입점
│  ├─ crawlers/
│  │  ├─ danawa/           # 다나와 상품 수집
│  │  └─ compuzone/        # 컴퓨존 상품 수집
│  ├─ normalizers/
│  │  ├─ product_normalizer.py  # 상품명·사양 정규화
│  │  └─ product_matcher.py     # 판매처 간 동일 상품 매칭
│  └─ db/                 # 상품·가격 저장과 조회
├─ SpecTrail_Web/
│  ├─ app.py              # Flask 앱과 조회 라우트
│  ├─ templates/          # 상품 목록·상세 페이지 HTML
│  └─ static/             # 화면 CSS·JavaScript
├─ sql/                   # DB 유지보수 SQL
├─ docs/                  # 설계·변경·검증 기록
└─ Run_SpecTrail_Crawl.ps1    # 수집 실행 보조 스크립트
```

[수집기](SpecTrail_Crawler/README.md) · [조회 웹](SpecTrail_Web/README.md) · [DB 유지보수 SQL](sql/README.md)

## 7. 설치 및 실행

- [실행 가이드 · 환경 설정, 수동 실행, 예약 수집](docs/run-guide.md)
- [Python 의존성](requirements.txt)

## 8. 관련 문서

- [프로젝트 상세 분석](docs/01_프로젝트_구조와_핵심기능.md)
- [설계 결정](docs/05_개발과_변경_기록/02_구조와_설계의_근거.md)
- [문제 해결 기록](docs/03_오류_원인과_해결.md)
- [검증 범위](docs/06_실행과_검증_기록/02_폴더와_브랜드_변경_검증.md)
