-- SQL Customer Analysis — analysis queries
-- Business questions answered below. Revenue counts Completed orders only,
-- unless a query says otherwise.
-- Tested with SQLite (month grouping uses SUBSTR on an ISO date;
-- in PostgreSQL use DATE_TRUNC('month', order_date), in MySQL DATE_FORMAT).

-- ============================================================
-- Q1. Headline KPIs: completed orders, revenue, average order value
-- ============================================================
SELECT
    COUNT(DISTINCT o.order_id)              AS completed_orders,
    SUM(oi.quantity * oi.unit_price)        AS total_revenue,
    ROUND(SUM(oi.quantity * oi.unit_price) * 1.0
          / COUNT(DISTINCT o.order_id))     AS avg_order_value
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.status = 'Completed';

-- ============================================================
-- Q2. Which customer segment brings the most revenue?
-- ============================================================
SELECT
    c.segment,
    COUNT(DISTINCT c.customer_id)           AS customers,
    COUNT(DISTINCT o.order_id)              AS completed_orders,
    SUM(oi.quantity * oi.unit_price)        AS revenue,
    ROUND(SUM(oi.quantity * oi.unit_price) * 1.0
          / COUNT(DISTINCT c.customer_id))  AS revenue_per_customer
FROM customers c
JOIN orders o       ON o.customer_id = c.customer_id AND o.status = 'Completed'
JOIN order_items oi ON oi.order_id = o.order_id
GROUP BY c.segment
ORDER BY revenue DESC;

-- ============================================================
-- Q3. Revenue by region and by city (top cities)
-- ============================================================
SELECT
    c.region,
    COUNT(DISTINCT o.order_id)              AS completed_orders,
    SUM(oi.quantity * oi.unit_price)        AS revenue
FROM customers c
JOIN orders o       ON o.customer_id = c.customer_id AND o.status = 'Completed'
JOIN order_items oi ON oi.order_id = o.order_id
GROUP BY c.region
ORDER BY revenue DESC;

SELECT
    c.city,
    c.region,
    SUM(oi.quantity * oi.unit_price)        AS revenue
FROM customers c
JOIN orders o       ON o.customer_id = c.customer_id AND o.status = 'Completed'
JOIN order_items oi ON oi.order_id = o.order_id
GROUP BY c.city, c.region
ORDER BY revenue DESC
LIMIT 5;

-- ============================================================
-- Q4. Monthly revenue trend (Jan–Nov 2026 in the sample data)
-- ============================================================
SELECT
    SUBSTR(o.order_date, 1, 7)              AS month,
    COUNT(DISTINCT o.order_id)              AS completed_orders,
    SUM(oi.quantity * oi.unit_price)        AS revenue
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.status = 'Completed'
GROUP BY month
ORDER BY month;

-- ============================================================
-- Q5. Best-selling categories and products
-- ============================================================
SELECT
    p.category,
    SUM(oi.quantity)                        AS units_sold,
    SUM(oi.quantity * oi.unit_price)        AS revenue
FROM products p
JOIN order_items oi ON oi.product_id = p.product_id
JOIN orders o       ON o.order_id = oi.order_id AND o.status = 'Completed'
GROUP BY p.category
ORDER BY revenue DESC;

SELECT
    p.product_name,
    p.category,
    SUM(oi.quantity)                        AS units_sold,
    SUM(oi.quantity * oi.unit_price)        AS revenue
FROM products p
JOIN order_items oi ON oi.product_id = p.product_id
JOIN orders o       ON o.order_id = oi.order_id AND o.status = 'Completed'
GROUP BY p.product_name, p.category
ORDER BY revenue DESC
LIMIT 5;

-- ============================================================
-- Q6. Top 10 customers by lifetime spend (completed orders)
-- ============================================================
SELECT
    c.customer_id,
    c.customer_name,
    c.city,
    c.segment,
    COUNT(DISTINCT o.order_id)              AS completed_orders,
    SUM(oi.quantity * oi.unit_price)        AS total_spent
FROM customers c
JOIN orders o       ON o.customer_id = c.customer_id AND o.status = 'Completed'
JOIN order_items oi ON oi.order_id = o.order_id
GROUP BY c.customer_id, c.customer_name, c.city, c.segment
ORDER BY total_spent DESC
LIMIT 10;

-- ============================================================
-- Q7. Repeat customers: how many ordered more than once?
-- ============================================================
WITH customer_orders AS (
    SELECT customer_id, COUNT(*) AS completed_orders
    FROM orders
    WHERE status = 'Completed'
    GROUP BY customer_id
)
SELECT
    COUNT(*)                                AS customers_who_ordered,
    SUM(CASE WHEN completed_orders > 1 THEN 1 ELSE 0 END)
                                            AS repeat_customers,
    ROUND(100.0 * SUM(CASE WHEN completed_orders > 1 THEN 1 ELSE 0 END)
          / COUNT(*), 1)                    AS repeat_rate_pct
FROM customer_orders;

-- ============================================================
-- Q8. Order status mix: cancellations and returns
-- ============================================================
SELECT
    status,
    COUNT(*)                                AS orders,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM orders), 1)
                                            AS share_pct
FROM orders
GROUP BY status
ORDER BY orders DESC;

-- ============================================================
-- Q9. Customers who signed up but never completed an order
--     (a re-engagement / onboarding check)
-- ============================================================
SELECT
    c.customer_id,
    c.customer_name,
    c.city,
    c.segment,
    c.signup_date
FROM customers c
LEFT JOIN orders o
       ON o.customer_id = c.customer_id AND o.status = 'Completed'
WHERE o.order_id IS NULL
ORDER BY c.signup_date;
