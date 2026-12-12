
import pandas as pd
from sqlalchemy import create_engine

# 1. Read CSV
df = pd.read_csv(
    r"C:\Users\HP\Downloads\user_events.csv",
    parse_dates=["event_date"]
)

# 2. Connect to PostgreSQL
engine = create_engine(
    "postgresql+psycopg2://postgres:Ademademinelec2008??@localhost:5432/sales_insights"
)

# 3. Insert data into PostgreSQL
df.to_sql(
    name="user_events",
    con=engine,
    schema="public",
    if_exists="replace",
    index=False
)

print("CSV successfully imported!")

# 4. Close connection
engine.dispose()
