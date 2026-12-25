"""Download the Telco churn data, clean it and load it into MySQL."""
import pandas as pd

from db import create_database, download, engine, run_sql_file

URL = ("https://raw.githubusercontent.com/IBM/telco-customer-churn-on-icp4d/"
       "master/data/Telco-Customer-Churn.csv")

df = pd.read_csv(download(URL, "telco_churn.csv"))

# TotalCharges is stored as text; 11 brand-new customers (tenure 0) have a blank value.
df["TotalCharges"] = pd.to_numeric(df["TotalCharges"], errors="coerce").fillna(0)
df["Churn"] = (df["Churn"] == "Yes").astype(int)
assert df["customerID"].is_unique

df.columns = [
    "customer_id", "gender", "senior_citizen", "partner", "dependents", "tenure_months",
    "phone_service", "multiple_lines", "internet_service", "online_security",
    "online_backup", "device_protection", "tech_support", "streaming_tv",
    "streaming_movies", "contract", "paperless_billing", "payment_method",
    "monthly_charges", "total_charges", "churned",
]

create_database()
run_sql_file("01_schema.sql")
df.to_sql("customers", engine(), if_exists="append", index=False, chunksize=2000, method="multi")
run_sql_file("02_views.sql")
print(f"Loaded {len(df):,} customers into MySQL")
