-- Q1. What is the overall churn rate, and how much monthly revenue was lost?
SELECT COUNT(*)                                            AS customers,
       SUM(churned)                                        AS churned_customers,
       ROUND(100 * AVG(churned), 1)                        AS churn_rate_pct,
       ROUND(SUM(monthly_charges * churned), 0)            AS monthly_revenue_lost,
       ROUND(100 * SUM(monthly_charges * churned) / SUM(monthly_charges), 1) AS revenue_lost_pct
FROM vw_customers;

-- Q2. How does churn differ by contract type?
SELECT contract, COUNT(*) AS customers, ROUND(100 * AVG(churned), 1) AS churn_rate_pct
FROM vw_customers
GROUP BY contract
ORDER BY churn_rate_pct DESC;

-- Q3. At which point in the customer lifetime does churn happen?
SELECT tenure_band,
       COUNT(*)                     AS customers,
       ROUND(100 * AVG(churned), 1) AS churn_rate_pct,
       ROUND(100 * SUM(churned) / SUM(SUM(churned)) OVER (), 1) AS share_of_all_churn_pct
FROM vw_customers
GROUP BY tenure_band
ORDER BY tenure_band;

-- Q4. Which contract + internet + support combinations are riskiest (min. 100 customers)?
SELECT contract, internet_service, tech_support,
       COUNT(*) AS customers,
       ROUND(100 * AVG(churned), 1) AS churn_rate_pct,
       RANK() OVER (ORDER BY AVG(churned) DESC) AS risk_rank
FROM vw_customers
GROUP BY contract, internet_service, tech_support
HAVING COUNT(*) >= 100
ORDER BY risk_rank
LIMIT 10;

-- Q5. Which payment method loses the most revenue?
SELECT payment_method,
       COUNT(*) AS customers,
       ROUND(100 * AVG(churned), 1) AS churn_rate_pct,
       ROUND(SUM(monthly_charges * churned), 0) AS monthly_revenue_lost
FROM vw_customers
GROUP BY payment_method
ORDER BY monthly_revenue_lost DESC;

-- Q6. Highest-value active customers on month-to-month contracts (retention call list)
WITH ranked AS (
    SELECT customer_id, tenure_months, monthly_charges,
           PERCENT_RANK() OVER (ORDER BY monthly_charges) AS charge_percentile
    FROM vw_customers
    WHERE churned = 0 AND contract = 'Month-to-month'
)
SELECT customer_id, tenure_months, monthly_charges
FROM ranked
WHERE charge_percentile >= 0.90 AND tenure_months <= 12
ORDER BY monthly_charges DESC
LIMIT 20;
