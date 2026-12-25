-- Customer table: one row per telecom customer
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id       VARCHAR(20) PRIMARY KEY,
    gender            VARCHAR(10),
    senior_citizen    TINYINT,
    partner           VARCHAR(5),
    dependents        VARCHAR(5),
    tenure_months     INT,
    phone_service     VARCHAR(5),
    multiple_lines    VARCHAR(20),
    internet_service  VARCHAR(20),
    online_security   VARCHAR(25),
    online_backup     VARCHAR(25),
    device_protection VARCHAR(25),
    tech_support      VARCHAR(25),
    streaming_tv      VARCHAR(25),
    streaming_movies  VARCHAR(25),
    contract          VARCHAR(20),
    paperless_billing VARCHAR(5),
    payment_method    VARCHAR(40),
    monthly_charges   DECIMAL(8,2),
    total_charges     DECIMAL(10,2),
    churned           TINYINT
);
