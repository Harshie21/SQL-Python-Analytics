
import pandas as pd
from sqlalchemy import create_engine, URL
from pathlib import Path

# Read cleaned dataset
BASE_DIR = Path(__file__).resolve().parent
file_path = BASE_DIR / "data" / "cleaned_movie.csv"

df = pd.read_csv(file_path)

# Create database connection
url = URL.create(
    drivername="mysql+pymysql",
    username="root",
    password="Harshi@21",
    host="127.0.0.1",
    port=3306,
    database="P1"
)

engine = create_engine(url)

# Load data into MySQL
df.to_sql(
    name="movies",
    con=engine,
    if_exists="append",
    index=False
)

print("Movie data loaded successfully!")

engine.dispose()
