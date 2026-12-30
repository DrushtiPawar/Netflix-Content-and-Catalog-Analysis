import pandas as pd

# 1. Load your Netflix CSV file
df = pd.read_csv("netflix_titles.csv")

# 2. Print your exact column names
print("Columns in your file:")
print(list(df.columns))

# 3. Clean duplicates and completely blank rows
df = df.drop_duplicates()
df = df.dropna(how="all")

# 4. Fill missing text values so there are no blanks in SQL/Power BI
df["director"] = df["director"].fillna("Unknown")
df["cast"] = df["cast"].fillna("Unknown")
df["country"] = df["country"].fillna("Unknown")
df["rating"] = df["rating"].fillna("Not Rated")
df["duration"] = df["duration"].fillna("Unknown")

# 5. Fix date_added format (YYYY-MM-DD) for SQL Server
df["date_added"] = pd.to_datetime(df["date_added"].str.strip(), errors="coerce").dt.strftime("%Y-%m-%d")

# 6. Save the cleaned file as CSV
df.to_csv("cleaned_netflix.csv", index=False)
print(f"\nDone! Saved cleaned_netflix.csv with {len(df)} rows.")
