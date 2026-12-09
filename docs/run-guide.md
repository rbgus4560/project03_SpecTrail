# SpecTrail 실행 가이드

저장소의 소스와 의존성 파일을 사용할 수 있습니다. DB 스키마·계정은 별도로 준비해야 하며, 빈 DB에 바로 실행되는 완성 배포본은 아닙니다.

1. Python 환경과 Chrome·PostgreSQL을 준비합니다. DB의 전체 DDL은 제공 폴더에서 확인하지 못했습니다.
2. `.env.example`을 `.env`로 복사하고 `DB_HOST`, `DB_PORT`, `DB_NAME`, `DB_USER`, `DB_PASSWORD`를 설정합니다. 실제 값은 문서·Git에 넣지 않습니다.
3. 준비한 Python 환경에 의존성을 설치합니다.

```powershell
python -m pip install -r requirements.txt

# 소량 수집 예시 — 실제 사이트 접속 및 DB 쓰기가 발생합니다.
python -m src.main --seller COMPUZONE --category CPU --limit 1

# 저장된 데이터 웹 조회
python -m web.app
```

브라우저에서 `http://127.0.0.1:5000`을 엽니다. `run_daily_crawl.ps1`은 스크립트 폴더를 프로젝트 위치로 사용합니다. Conda 환경을 활성화하거나 `-PythonPath "<사용할 python.exe 경로>"`로 지정합니다. Windows 작업 스케줄러가 자동 등록되는 것은 아닙니다. `sql/`의 정리 SQL은 데이터를 삭제하는 수동 유지보수용이며 초기 생성·자동 실행 스크립트가 아닙니다. 수집 실행 전 대상 사이트의 이용 조건과 요청 간격을 확인합니다.
