
import pandas as pd
import os

# Project folder paths
BASE_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RAW_DIR = os.path.join(BASE_DIR, "data", "raw")
CLEAN_DIR = os.path.join(BASE_DIR, "data", "cleaned")

# Create cleaned folder if it does not exist
os.makedirs(CLEAN_DIR, exist_ok=True)

# Dataset filenames
files = [
    "customers.csv",
    "products.csv",
    "stores.csv",
    "sales_transactions.csv"
]

# Read and create initial cleaned copies
for filename in files:

    input_path = os.path.join(RAW_DIR, filename)

    df = pd.read_csv(input_path)

    # Standardise column names
    df.columns = df.columns.str.strip()

    # Save as a separate cleaned CSV
    output_name = filename.replace(".csv", "_cleaned.csv")
    output_path = os.path.join(CLEAN_DIR, output_name)

    df.to_csv(output_path, index=False)

    print(filename, "processed successfully!")

print("\nInitial cleaned CSV files created!")
