# SpecTrail 조회 웹

PostgreSQL에 저장된 부품을 규격별로 검색하고, 상세 화면에서 판매처별 가격과 가격 이력을 확인하는 Flask 앱입니다.

## 핵심 파일과 폴더

- [app.py](app.py) · 홈·상품 목록·상품 상세 라우트와 조회 조건 처리를 담당합니다.
- [templates/products.html](templates/products.html) · 규격 필터와 상품 목록을 렌더링합니다.
- [templates/product_detail.html](templates/product_detail.html) · 부품 사양과 판매처별 가격을 표시합니다.
- [static/js/](static/js/) · 상품 목록과 상세 화면의 동작을 담당합니다.
- [static/css/](static/css/) · 조회 화면의 스타일을 정의합니다.

실행 방법은 [실행 가이드](../docs/run-guide.md)를 참고하세요.
