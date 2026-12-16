import os
import psycopg
password=os.environ["DB_PASSWORD"]

with psycopg.connect(host="localhost", port=5432, dbname="circuloop",user="postgres", password=password) as con:
    with con.cursor() as cur:
        cur.execute("SELECT version()")
        print(cur.fetchone())
