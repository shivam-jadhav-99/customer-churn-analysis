# Customer Churn Analysis

**Which telecom customers leave, why, and who should the retention team call first?**

Tools: Python (Pandas, scikit-learn), MySQL, Power BI

## Key findings

- 26.5% of 7,043 customers left, taking 30.5% of monthly revenue ($139,131).
- Month-to-month customers churn at 43%, against 3% on two-year contracts.
- More than half of all churn (55.5%) happens in the first 12 months.
- A logistic regression model (test AUC 0.83) reaches 48% of churners by contacting only the riskiest 20% of customers.

![Churn drivers](images/churn_drivers.png)
![Model gain](images/model_gain.png)

## How it works

CSV > Python cleaning > MySQL (`customers`, `vw_customers`) > SQL questions and Python model > scored customers > Power BI

The churn probability of each customer comes from a model that did not see that customer.

## Run it

You need Python 3.10+ and MySQL 8.

```
pip install -r requirements.txt
set MYSQL_USER=root
set MYSQL_PASSWORD=your_password
python python/01_load_to_mysql.py
jupyter notebook python/02_analysis.ipynb
```

(On Mac or Linux use `export` instead of `set`.) The first script downloads the raw data, creates the database `churn_db`, and builds the tables. Run `sql/03_business_questions.sql` in MySQL Workbench to see the business questions in SQL.

## Open the Power BI dashboard

1. Double-click `powerbi/CustomerChurn.pbip` (Power BI Desktop, free, Windows).
2. Go to **Home > Transform data > Edit parameters** and set `DataFolder` to the full path of this project's `powerbi/data` folder, for example `C:\data-analyst-portfolio\01-customer-churn-analysis\powerbi\data`.
3. Click **Apply changes** or **Refresh**. Then compare the cards with these values:

| Card | Expected |
|---|---|
| Customers | 7,043 |
| Churn Rate | 26.5% |
| Monthly Revenue Lost | $139,131 |
| High-Risk Active Customers | 304 |
| Monthly Revenue at Risk | $25,184 |

## Data

IBM Telco Customer Churn sample (a fictional telecom company), from the [IBM GitHub repository](https://github.com/IBM/telco-customer-churn-on-icp4d).
