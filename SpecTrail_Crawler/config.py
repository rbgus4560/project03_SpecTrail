# 1. 목적
#    PostgreSQL 연결 설정 준비
#
# 2. 입력
#    환경변수와 .env 파일
#
# 3. 주요 기능
#    DB 호스트·포트·이름·계정 설정 읽기

import os
from dotenv import load_dotenv

load_dotenv()

DB_HOST = os.getenv("DB_HOST")
DB_PORT = os.getenv("DB_PORT")
DB_NAME = os.getenv("DB_NAME")
DB_USER = os.getenv("DB_USER")
DB_PASSWORD = os.getenv("DB_PASSWORD")