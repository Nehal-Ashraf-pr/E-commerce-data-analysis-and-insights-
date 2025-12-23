--Total Orders
SELECT COUNT(*) AS total_orders
FROM orders;

--Delivered Orders Only (Business-relevant)
SELECT COUNT(*) AS delivered_orders
FROM orders
WHERE order_status = 'delivered';

--Total Revenue
SELECT ROUND(SUM(payment_value), 2) AS total_revenue
FROM order_payments;

--Average Order Value (AOV)
SELECT 
ROUND(SUM(payment_value) / COUNT(DISTINCT order_id), 2) AS aov
FROM order_payments;

--Installment Usage Rate
SELECT 
ROUND(
SUM(CASE WHEN payment_installments > 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
2
) AS installment_rate_pct
FROM order_payments;

--Orders by Year
SELECT 
YEAR(order_purchase_timestamp) AS order_year,
COUNT(*) AS total_orders
FROM orders
GROUP BY YEAR(order_purchase_timestamp)
ORDER BY order_year;

--Monthly Order Trend
SELECT 
FORMAT(order_purchase_timestamp, 'yyyy-MM') AS month,
COUNT(*) AS orders
FROM orders
GROUP BY FORMAT(order_purchase_timestamp, 'yyyy-MM')
ORDER BY month;

--Revenue by Month
SELECT 
FORMAT(o.order_purchase_timestamp, 'yyyy-MM') AS month,
ROUND(SUM(p.payment_value), 2) AS revenue
FROM orders o
JOIN order_payments p ON o.order_id = p.order_id
GROUP BY FORMAT(o.order_purchase_timestamp, 'yyyy-MM')
ORDER BY month;

--Revenue by City (Top Cities)
SELECT TOP 10
c.customer_city,
ROUND(SUM(p.payment_value), 2) AS revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_payments p ON o.order_id = p.order_id
GROUP BY c.customer_city
ORDER BY revenue DESC;

--Payment Method Distribution
SELECT 
payment_type,
COUNT(*) AS transactions,
ROUND(SUM(payment_value), 2) AS revenue
FROM order_payments
GROUP BY payment_type
ORDER BY revenue DESC;

--Average Delivery Time (Days)
SELECT 
ROUND(AVG(DATEDIFF(day, order_purchase_timestamp, order_delivered_customer_date)), 2)
AS avg_delivery_days
FROM orders
WHERE order_delivered_customer_date IS NOT NULL;

--Orders with Multiple Items
SELECT 
order_id,
COUNT(*) AS items_count
FROM order_items
GROUP BY order_id
HAVING COUNT(*) > 1;

--Revenue Contribution by Installment Buckets
SELECT
CASE 
    WHEN payment_installments = 1 THEN 'Single Payment'
    WHEN payment_installments BETWEEN 2 AND 3 THEN '2-3 Installments'
    ELSE '4+ Installments'
END AS installment_bucket,
ROUND(SUM(payment_value), 2) AS revenue
FROM order_payments
GROUP BY
CASE 
    WHEN payment_installments = 1 THEN 'Single Payment'
    WHEN payment_installments BETWEEN 2 AND 3 THEN '2-3 Installments'
    ELSE '4+ Installments'
END;

--Customer Order Frequency
SELECT 
customer_id,
COUNT(order_id) AS total_orders
FROM orders
GROUP BY customer_id
ORDER BY total_orders DESC;

--Delivered vs Cancelled Orders
SELECT 
order_status,
COUNT(*) * 100.0 / SUM(COUNT(*)) OVER () AS percentage
FROM orders
GROUP BY order_status;