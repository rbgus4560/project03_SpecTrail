# SpecTrail DB 유지보수 SQL

RAM 수집 결과를 정리하거나 재수집 전에 관련 데이터를 초기화할 때 사용하는 수동 SQL입니다. 두 파일 모두 조건에 맞는 DB 레코드를 삭제합니다.

## 핵심 파일과 폴더

- [remove_laptop_ram.sql](remove_laptop_ram.sql) · 노트북용 RAM과 연결된 가격·판매 정보 등을 정리합니다.
- [reset_compuzone_ram_before_recrawl.sql](reset_compuzone_ram_before_recrawl.sql) · 컴퓨존 RAM 재수집을 위해 대상 상품과 관련 데이터를 정리합니다.
