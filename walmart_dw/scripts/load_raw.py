from pathlib import Path
import duckdb

DB_PATH = Path("walmart.duckdb")
CSV_PATH = Path("data/raw/raw_data.csv")

con = duckdb.connect(str(DB_PATH))
con.execute("CREATE SCHEMA IF NOT EXISTS raw")

con.execute(f"""
    CREATE OR REPLACE TABLE raw.raw_data AS
    SELECT *
    FROM read_csv('{CSV_PATH.as_posix()}', header = true)
""")

n = con.execute("SELECT COUNT(*) FROM raw.raw_data").fetchone()[0]
print(f"raw.raw_data: {n} rows")
con.close()
