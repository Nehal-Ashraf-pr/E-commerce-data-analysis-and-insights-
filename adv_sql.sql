--Top Customers by Revenue (CLV-like)
SELECT
c.customer_unique_id,
ROUND(SUM(p.payment_value), 2) AS lifetime_value
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_payments p ON o.order_id = p.order_id
GROUP BY c.customer_unique_id
ORDER BY lifetime_value DESC;

--Rank Customers by Spend
SELECT
customer_unique_id,
lifetime_value,
DENSE_RANK() OVER (ORDER BY lifetime_value DESC) AS spend_rank
FROM (
    SELECT
        c.customer_unique_id,
        SUM(p.payment_value) AS lifetime_value
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_payments p ON o.order_id = p.order_id
    GROUP BY c.customer_unique_id
) t;

--Top 3 Customers per City
SELECT *
FROM (
    SELECT
        c.customer_city,
        c.customer_unique_id,
        SUM(p.payment_value) AS revenue,
        ROW_NUMBER() OVER (
            PARTITION BY c.customer_city
            ORDER BY SUM(p.payment_value) DESC
        ) AS rn
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_payments p ON o.order_id = p.order_id
    GROUP BY c.customer_city, c.customer_unique_id
) ranked
WHERE rn <= 3;

--Monthly Revenue Growth (MoM)
WITH monthly_revenue AS (
    SELECT
        DATEFROMPARTS(
            YEAR(o.order_purchase_timestamp),
            MONTH(o.order_purchase_timestamp),
            1
        ) AS month_start,
        SUM(p.payment_value) AS revenue
    FROM orders o
    JOIN order_payments p
        ON o.order_id = p.order_id
    GROUP BY
        YEAR(o.order_purchase_timestamp),
        MONTH(o.order_purchase_timestamp)
)
SELECT
    month_start,
    revenue,
    SUM(revenue) OVER (
        ORDER BY month_start
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS cumulative_revenue
FROM monthly_revenue
ORDER BY month_start;

