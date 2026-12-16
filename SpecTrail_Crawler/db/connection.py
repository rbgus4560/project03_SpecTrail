# 1. 목적
#    PostgreSQL 연결 생성
#
# 2. 입력
#    DB 접속 설정과 계정
#
# 3. 주요 기능
#    psycopg 연결 반환

import psycopg

from SpecTrail_Crawler.config import DB_HOST, DB_NAME, DB_PASSWORD, DB_PORT, DB_USER


# 접속 설정으로 PostgreSQL 연결 생성
def get_connection():
    return psycopg.connect(
        host=DB_HOST,
        port=DB_PORT,
        dbname=DB_NAME,
        user=DB_USER,
        password=DB_PASSWORD,
    )
