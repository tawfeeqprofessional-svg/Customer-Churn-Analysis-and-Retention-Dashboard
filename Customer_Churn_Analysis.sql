CREATE TABLE customer_churn (
    customer_id VARCHAR(20) PRIMARY KEY,
    gender VARCHAR(10),
    senior_citizen INT,
    partner VARCHAR(5),
    dependents VARCHAR(5),
    tenure INT,
    phone_service VARCHAR(5),
    internet_service VARCHAR(20),
    contract VARCHAR(30),
    paperless_billing VARCHAR(5),
    payment_method VARCHAR(50),
    monthly_charges NUMERIC(10,2),
    total_charges NUMERIC(10,2),
    churn VARCHAR(5)
);


INSERT INTO customer_churn VALUES
('C001','Male',0,'Yes','No',12,'Yes','Fiber optic','Month-to-month','Yes','Electronic check',70.50,846.00,'Yes'),
('C002','Female',0,'No','No',45,'Yes','DSL','One year','No','Mailed check',55.20,2484.00,'No'),
('C003','Male',1,'Yes','No',3,'Yes','Fiber optic','Month-to-month','Yes','Electronic check',95.75,287.25,'Yes'),
('C004','Female',0,'Yes','Yes',60,'Yes','DSL','Two year','No','Bank transfer',65.30,3918.00,'No'),
('C005','Male',0,'No','No',8,'Yes','Fiber optic','Month-to-month','Yes','Electronic check',89.90,719.20,'Yes'),
('C006','Female',0,'Yes','No',24,'Yes','DSL','One year','Yes','Credit card',60.00,1440.00,'No'),
('C007','Male',1,'No','No',2,'Yes','Fiber optic','Month-to-month','Yes','Electronic check',99.50,199.00,'Yes'),
('C008','Female',0,'Yes','Yes',72,'Yes','DSL','Two year','No','Bank transfer',50.00,3600.00,'No'),
('C009','Male',0,'No','No',15,'Yes','Fiber optic','Month-to-month','Yes','Mailed check',85.00,1275.00,'Yes'),
('C010','Female',0,'Yes','No',36,'Yes','DSL','One year','No','Credit card',58.75,2115.00,'No'),
('C011','Male',0,'Yes','Yes',50,'Yes','Fiber optic','Two year','Yes','Bank transfer',75.00,3750.00,'No'),
('C012','Female',1,'No','No',5,'Yes','Fiber optic','Month-to-month','Yes','Electronic check',95.00,475.00,'Yes'),
('C013','Male',0,'Yes','No',30,'Yes','DSL','One year','No','Mailed check',62.00,1860.00,'No'),
('C014','Female',0,'No','No',1,'Yes','Fiber optic','Month-to-month','Yes','Electronic check',100.00,100.00,'Yes'),
('C015','Male',0,'Yes','Yes',65,'Yes','DSL','Two year','No','Credit card',55.00,3575.00,'No'),
('C016','Female',0,'No','No',10,'Yes','Fiber optic','Month-to-month','Yes','Electronic check',92.00,920.00,'Yes'),
('C017','Male',1,'Yes','No',40,'Yes','DSL','One year','No','Bank transfer',68.00,2720.00,'No'),
('C018','Female',0,'Yes','Yes',55,'Yes','Fiber optic','Two year','Yes','Credit card',78.00,4290.00,'No'),
('C019','Male',0,'No','No',4,'Yes','Fiber optic','Month-to-month','Yes','Electronic check',97.00,388.00,'Yes'),
('C020','Female',0,'Yes','No',28,'Yes','DSL','One year','No','Mailed check',59.00,1652.00,'No');

SELECT *
FROM customer_churn
ORDER BY customer_id;

SELECT
    COUNT(*) AS total_customers,

    COUNT(CASE
        WHEN churn = 'Yes' THEN 1
    END) AS churned_customers,

    COUNT(CASE
        WHEN churn = 'No' THEN 1
    END) AS retained_customers,

    ROUND(
        COUNT(CASE WHEN churn = 'Yes' THEN 1 END) * 100.0
        / COUNT(*), 2
    ) AS churn_rate_percentage

FROM customer_churn;


SELECT
    contract,
    COUNT(*) AS total_customers,

    COUNT(CASE
        WHEN churn = 'Yes' THEN 1
    END) AS churned_customers,

    ROUND(
        COUNT(CASE WHEN churn = 'Yes' THEN 1 END) * 100.0
        / COUNT(*), 2
    ) AS churn_rate

FROM customer_churn
GROUP BY contract
ORDER BY churn_rate DESC;


SELECT
    internet_service,

    COUNT(*) AS total_customers,

    COUNT(CASE
        WHEN churn = 'Yes' THEN 1
    END) AS churned_customers,

    COUNT(CASE
        WHEN churn = 'No' THEN 1
    END) AS retained_customers,

    ROUND(
        COUNT(CASE WHEN churn = 'Yes' THEN 1 END) * 100.0
        / COUNT(*), 2
    ) AS churn_rate

FROM customer_churn
GROUP BY internet_service
ORDER BY churn_rate DESC;


SELECT
    payment_method,

    COUNT(*) AS total_customers,

    COUNT(CASE
        WHEN churn = 'Yes' THEN 1
    END) AS churned_customers,

    COUNT(CASE
        WHEN churn = 'No' THEN 1
    END) AS retained_customers,

    ROUND(
        COUNT(CASE WHEN churn = 'Yes' THEN 1 END) * 100.0
        / COUNT(*), 2
    ) AS churn_rate

FROM customer_churn
GROUP BY payment_method
ORDER BY churn_rate DESC;


SELECT
    CASE
        WHEN tenure <= 12 THEN 'New Customers'
        WHEN tenure <= 36 THEN 'Medium-Term Customers'
        ELSE 'Long-Term Customers'
    END AS customer_segment,

    COUNT(*) AS total_customers,

    COUNT(CASE
        WHEN churn = 'Yes' THEN 1
    END) AS churned_customers,

    ROUND(
        COUNT(CASE WHEN churn = 'Yes' THEN 1 END) * 100.0
        / COUNT(*), 2
    ) AS churn_rate

FROM customer_churn
GROUP BY
    CASE
        WHEN tenure <= 12 THEN 'New Customers'
        WHEN tenure <= 36 THEN 'Medium-Term Customers'
        ELSE 'Long-Term Customers'
    END
ORDER BY churn_rate DESC;


SELECT
    CASE
        WHEN monthly_charges < 50 THEN 'Low Charges'
        WHEN monthly_charges <= 80 THEN 'Medium Charges'
        ELSE 'High Charges'
    END AS billing_segment,

    COUNT(*) AS total_customers,

    COUNT(CASE
        WHEN churn = 'Yes' THEN 1
    END) AS churned_customers,

    ROUND(
        COUNT(CASE WHEN churn = 'Yes' THEN 1 END) * 100.0
        / COUNT(*), 2
    ) AS churn_rate

FROM customer_churn
GROUP BY
    CASE
        WHEN monthly_charges < 50 THEN 'Low Charges'
        WHEN monthly_charges <= 80 THEN 'Medium Charges'
        ELSE 'High Charges'
    END
ORDER BY churn_rate DESC;


SELECT
    gender,

    COUNT(*) AS total_customers,

    COUNT(CASE
        WHEN churn = 'Yes' THEN 1
    END) AS churned_customers,

    COUNT(CASE
        WHEN churn = 'No' THEN 1
    END) AS retained_customers,

    ROUND(
        COUNT(CASE WHEN churn = 'Yes' THEN 1 END) * 100.0
        / COUNT(*), 2
    ) AS churn_rate

FROM customer_churn
GROUP BY gender
ORDER BY churn_rate DESC;


SELECT
    CASE
        WHEN senior_citizen = 1 THEN 'Senior Citizen'
        ELSE 'Non-Senior Citizen'
    END AS customer_category,

    COUNT(*) AS total_customers,

    COUNT(CASE
        WHEN churn = 'Yes' THEN 1
    END) AS churned_customers,

    COUNT(CASE
        WHEN churn = 'No' THEN 1
    END) AS retained_customers,

    ROUND(
        COUNT(CASE WHEN churn = 'Yes' THEN 1 END) * 100.0
        / COUNT(*), 2
    ) AS churn_rate

FROM customer_churn
GROUP BY senior_citizen
ORDER BY churn_rate DESC;


SELECT
    partner,

    COUNT(*) AS total_customers,

    COUNT(CASE
        WHEN churn = 'Yes' THEN 1
    END) AS churned_customers,

    ROUND(
        COUNT(CASE WHEN churn = 'Yes' THEN 1 END) * 100.0
        / COUNT(*), 2
    ) AS churn_rate

FROM customer_churn
GROUP BY partner
ORDER BY churn_rate DESC;


SELECT
    dependents,

    COUNT(*) AS total_customers,

    COUNT(CASE
        WHEN churn = 'Yes' THEN 1
    END) AS churned_customers,

    ROUND(
        COUNT(CASE WHEN churn = 'Yes' THEN 1 END) * 100.0
        / COUNT(*), 2
    ) AS churn_rate

FROM customer_churn
GROUP BY dependents
ORDER BY churn_rate DESC;


SELECT
    customer_id,
    contract,
    tenure,
    monthly_charges,
    total_charges,
    payment_method,
    churn

FROM customer_churn

WHERE churn = 'Yes'
  AND monthly_charges >= 80

ORDER BY monthly_charges DESC;


SELECT
    COUNT(*) AS churned_customers,

    ROUND(
        SUM(monthly_charges), 2
    ) AS monthly_revenue_lost,

    ROUND(
        AVG(monthly_charges), 2
    ) AS average_monthly_charge,

    ROUND(
        SUM(total_charges), 2
    ) AS historical_revenue_from_churned_customers

FROM customer_churn

WHERE churn = 'Yes';


SELECT
    customer_id,
    gender,
    tenure,
    contract,
    monthly_charges,
    payment_method,
    churn

FROM customer_churn

WHERE churn = 'No'
  AND tenure <= 12
  AND monthly_charges >= 80

ORDER BY monthly_charges DESC;


SELECT
    COUNT(*) AS total_customers,

    COUNT(CASE
        WHEN churn = 'Yes' THEN 1
    END) AS churned_customers,

    COUNT(CASE
        WHEN churn = 'No' THEN 1
    END) AS retained_customers,

    ROUND(
        COUNT(CASE WHEN churn = 'Yes' THEN 1 END)
        * 100.0 / COUNT(*), 2
    ) AS churn_rate,

    ROUND(
        AVG(monthly_charges), 2
    ) AS average_monthly_revenue,

    ROUND(
        SUM(CASE
            WHEN churn = 'Yes' THEN monthly_charges
            ELSE 0
        END), 2
    ) AS monthly_revenue_at_risk

FROM customer_churn;
