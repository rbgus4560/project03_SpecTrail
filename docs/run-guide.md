# SpecTrail 실행 가이드

저장소의 소스와 의존성 파일을 사용할 수 있습니다. DB 스키마·계정은 별도로 준비해야 하며, 빈 DB에 바로 실행되는 완성 배포본은 아닙니다.

1. Python 환경과 Chrome·PostgreSQL을 준비합니다. DB의 전체 DDL은 제공 폴더에서 확인하지 못했습니다.
2. `.env.example`을 `.env`로 복사하고 `DB_HOST`, `DB_PORT`, `DB_NAME`, `DB_USER`, `DB_PASSWORD`를 설정합니다. 실제 값은 문서·Git에 넣지 않습니다.
3. 준비한 Python 환경에 의존성을 설치합니다.

```powershell
python -m pip install -r requirements.txt

# 소량 수집 예시 — 실제 사이트 접속 및 DB 쓰기가 발생합니다.
python -m SpecTrail_Crawler.main --seller COMPUZONE --category CPU --limit 1

# 저장된 데이터 웹 조회
python -m SpecTrail_Web.app
```

브라우저에서 `http://127.0.0.1:5000`을 엽니다. `sql/`의 정리 SQL은 데이터를 삭제하는 수동 유지보수용이며 초기 생성·자동 실행 스크립트가 아닙니다. 수집 실행 전 대상 사이트의 이용 조건과 요청 간격을 확인합니다.

## 예약 수집 설정

Windows 작업 스케줄러에서 작업을 만들고, 원하는 수집 주기와 시각에 [`Run_SpecTrail_Crawl.ps1`](../Run_SpecTrail_Crawl.ps1)을 실행하도록 설정합니다. 아래는 게시용 폴더에서 재현할 수 있는 설정 예시입니다.

| 탭 | 항목 | 설정 예시 |
| --- | --- | --- |
| 트리거 | 작업 시작 | 매일, 원하는 수집 시각 지정 |
| 동작 | 프로그램/스크립트 | `powershell.exe` |
| 동작 | 인수 추가 | `-NoProfile -File "<프로젝트 폴더>\Run_SpecTrail_Crawl.ps1" -PythonPath "<Conda 환경>\python.exe"` |

스크립트는 자신의 폴더를 작업 경로로 사용하고 `python -u -m SpecTrail_Crawler.main --seller ALL --category ALL --limit 20`을 실행합니다. 실행 시작·종료 시각, 수집기 출력, 종료 코드는 `logs/daily_crawl_YYYYMMDD_HHMMSS.log`에 기록합니다. 예약 작업에는 의존성이 설치된 Conda 환경의 `python.exe` 절대 경로를 지정합니다.
