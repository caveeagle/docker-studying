import pandas as pd
from tabulate import tabulate
from datetime import date

# Path to CSV file
CSV_PATH = "people_data.csv"

# Read CSV with explicit UTF-8 encoding
df = pd.read_csv(CSV_PATH, encoding="utf-8")

# Rename columns to consistent English naming
df = df.rename(columns={
    "name": "Name",
    "date_of_birth": "Date of Birth",
    "city_of_residence": "City of Residence",
    "city_of_birth": "City of Birth"
})

# Convert Date of Birth to datetime
df["Date of Birth"] = pd.to_datetime(df["Date of Birth"], errors="coerce")

# Calculate age in full years
today = date.today()
df["Age"] = df["Date of Birth"].apply(
    lambda d: today.year - d.year - ((today.month, today.day) < (d.month, d.day))
    if pd.notna(d) else None
)

# Drop Date of Birth column
df = df.drop(columns=["Date of Birth"])

# Reorder columns
df = df[["Name", "Age", "City of Residence", "City of Birth"]]

# Print table
print(
    tabulate(
        df,
        headers="keys",
        tablefmt="grid",
        showindex=False,
        stralign="center"
    )
)

