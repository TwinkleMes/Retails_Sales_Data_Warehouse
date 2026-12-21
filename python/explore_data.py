
import pandas as pd
import os

# Locate the raw data folder
BASE_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RAW_DIR = os.path.join(BASE_DIR, "data", "raw")

# Load all four datasets
customers = pd.read_csv(os.path.join(RAW_DIR, "customers.csv"))
products = pd.read_csv(os.path.join(RAW_DIR, "products.csv"))
stores = pd.read_csv(os.path.join(RAW_DIR, "stores.csv"))
sales = pd.read_csv(os.path.join(RAW_DIR, "sales_transactions.csv"))

# Store datasets in a dictionary
datasets = {
    "Customers": customers,
    "Products": products,
    "Stores": stores,
    "Sales Transactions": sales
}

# Explore each dataset
for name, df in datasets.items():

    print("\n" + "=" * 50)
    print("DATASET:", name)
    print("=" * 50)

    print("\nRows and Columns:")
    print(df.shape)

    print("\nColumn Names:")
    print(df.columns.tolist())

    print("\nFirst Five Records:")
    print(df.head())

    print("\nData Types:")
    print(df.dtypes)

    print("\nMissing Values:")
    print(df.isnull().sum())

    print("\nDuplicate Rows:")
    print(df.duplicated().sum())

print("\nAll datasets explored successfully!")
