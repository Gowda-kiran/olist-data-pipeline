import pandas as pd
from sqlalchemy import create_engine
import os

DB_USER = "postgres"
DB_PASS = "postgres"
DB_HOST = "localhost"
DB_PORT = "15432"
DB_NAME = "postgres"
CSV_FOLDER = r"D:\airbyte\source"

engine = create_engine(f"postgresql://{DB_USER}:{DB_PASS}@{DB_HOST}:{DB_PORT}/{DB_NAME}")

for file in os.listdir(CSV_FOLDER):
    if file.endswith(".csv"):
        table_name = file.replace(".csv", "")
        print(f"Loading {file} → olist_raw.{table_name}")
        df = pd.read_csv(os.path.join(CSV_FOLDER, file))
        df.to_sql(table_name, engine, schema="olist_raw", if_exists="replace", index=False)
        print(f"✅ Done — {len(df)} rows")

print("🎉 All tables loaded!")