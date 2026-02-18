-- Order count per customer
SELECT customer_id, COUNT(*) AS order_count
FROM orders
GROUP BY customer_id;

-- RFM metrics
SELECT 
    c.customer_id,
    c.name,
    MAX(o.order_date) AS Last_Order_Date,
    COUNT(DISTINCT o.order_id) AS Frequency,
    SUM(o.total_amount) AS Monetary
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
ORDER BY Monetary DESC;

-- Revenue ranking
SELECT 
    name,
    Monetary,
    RANK() OVER (ORDER BY Monetary DESC) AS Revenue_Rank
FROM (
    SELECT 
        c.name,
        SUM(o.total_amount) AS Monetary
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    GROUP BY c.name
) AS revenue_table;

-- Cohort analysis
SELECT 
    DATE_FORMAT(c.signup_date, '%Y-%m') AS Signup_Month,
    SUM(o.total_amount) AS Cohort_Revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY Signup_Month
ORDER BY Signup_Month;

-- Revenue contribution %
SELECT 
    name,
    Monetary,
    ROUND((Monetary / 
        (SELECT SUM(total_amount) FROM orders)) * 100, 2) 
    AS Revenue_Percentage
FROM (
    SELECT 
        c.name,
        SUM(o.total_amount) AS Monetary
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    GROUP BY c.name
) AS revenue_table
ORDER BY Revenue_Percentage DESC;