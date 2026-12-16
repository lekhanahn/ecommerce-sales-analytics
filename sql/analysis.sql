USE olist;

-- Q1: Monthly revenue and orders
SELECT order_month,
       ROUND(SUM(revenue), 2) AS revenue,
       COUNT(DISTINCT order_id) AS orders
FROM sales
GROUP BY order_month
ORDER BY order_month;

-- Q2: Top 10 categories by revenue
SELECT category,
       ROUND(SUM(revenue), 2) AS revenue,
       COUNT(DISTINCT order_id) AS orders
FROM sales
GROUP BY category
ORDER BY revenue DESC
LIMIT 10;

-- Q3: Late deliveries by state
SELECT c.customer_state,
       COUNT(*) AS orders,
       ROUND(AVG(o.is_late) * 100, 2) AS late_pct,
       ROUND(AVG(o.delivery_days), 1) AS avg_delivery_days
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY late_pct DESC;

-- Q4: Month-over-month growth (window function)
WITH monthly AS (
    SELECT order_month, SUM(revenue) AS revenue
    FROM sales
    GROUP BY order_month
)
SELECT order_month,
       ROUND(revenue, 2) AS revenue,
       ROUND((revenue - LAG(revenue) OVER (ORDER BY order_month))
             / LAG(revenue) OVER (ORDER BY order_month) * 100, 2) AS mom_growth_pct
FROM monthly
ORDER BY order_month;

-- Q5: Repeat customer rate
SELECT COUNT(*) AS total_customers,
       SUM(order_count > 1) AS repeat_customers,
       ROUND(SUM(order_count > 1) / COUNT(*) * 100, 2) AS repeat_pct
FROM (
    SELECT c.customer_unique_id, COUNT(DISTINCT o.order_id) AS order_count
    FROM orders o
    JOIN customers c ON o.customer_id = c.customer_id
    GROUP BY c.customer_unique_id
) t;

-- Q6: Top 5 categories per year (RANK)
SELECT * FROM (
    SELECT yr, category, ROUND(revenue, 2) AS revenue,
           RANK() OVER (PARTITION BY yr ORDER BY revenue DESC) AS rnk
    FROM (
        SELECT YEAR(order_purchase_timestamp) AS yr, category, SUM(revenue) AS revenue
        FROM sales
        GROUP BY yr, category
    ) y
) ranked
WHERE rnk <= 5
ORDER BY yr, rnk;