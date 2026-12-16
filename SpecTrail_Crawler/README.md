# SpecTrail 수집기

다나와와 컴퓨존에서 PC 부품 정보를 수집하고, 상품명과 규격을 정규화해 PostgreSQL에 상품·판매처·가격 이력을 저장합니다.

## 핵심 파일과 폴더

- [main.py](main.py) · 판매처와 부품 유형을 받아 수집·저장 작업을 실행합니다.
- [crawlers/danawa/](crawlers/danawa/) · 다나와 목록과 부품별 상세 정보를 수집합니다.
- [crawlers/compuzone/](crawlers/compuzone/) · 컴퓨존 목록과 부품별 상세 정보를 수집합니다.
- [normalizers/product_normalizer.py](normalizers/product_normalizer.py) · 상품명과 규격 표기를 정규화합니다.
- [normalizers/product_matcher.py](normalizers/product_matcher.py) · 수집한 상품을 기존 상품과 대조합니다.
- [db/](db/) · PostgreSQL 연결과 상품·가격·수집 로그의 저장 및 조회를 담당합니다.

환경 설정과 소량 수집 예시는 [실행 가이드](../docs/run-guide.md)를 참고하세요.
