-- Clean, analysis-ready view used by both Python and Power BI
CREATE OR REPLACE VIEW vw_customers AS
SELECT
    customer_id,
    gender,
    CASE WHEN senior_citizen = 1 THEN 'Senior' ELSE 'Non-senior' END AS age_group,
    partner,
    dependents,
    tenure_months,
    CASE
        WHEN tenure_months <= 12 THEN '0-12 months'
        WHEN tenure_months <= 24 THEN '13-24 months'
        WHEN tenure_months <= 48 THEN '25-48 months'
        ELSE '49+ months'
    END AS tenure_band,
    internet_service,
    online_security,
    tech_support,
    contract,
    paperless_billing,
    payment_method,
    monthly_charges,
    total_charges,
    churned
FROM customers;
