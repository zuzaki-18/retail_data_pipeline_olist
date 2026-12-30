use retail_pipeline_db;

-- Exercise 1: Orders by status
SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;


-- Exercise 2: Order cancellation percentage
SELECT
    COUNT(*) AS total_orders,
    SUM(CASE WHEN order_status = 'canceled' THEN 1 ELSE 0 END) AS canceled_orders,
    ROUND(
        SUM(CASE WHEN order_status = 'canceled' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS cancellation_percentage
FROM orders;


-- Exercise 3: Monthly order trend for 2018
SELECT
    MONTH(order_purchase_timestamp) AS order_month,
    COUNT(*) AS total_orders
FROM orders
WHERE YEAR(order_purchase_timestamp) = 2018
GROUP BY MONTH(order_purchase_timestamp)
ORDER BY order_month;


-- Exercise 4: Overall payment analysis
SELECT
    SUM(payment_value) AS total_revenue,
    ROUND(AVG(payment_value), 2) AS average_payment,
    MIN(payment_value) AS minimum_payment,
    MAX(payment_value) AS maximum_payment
FROM order_payments;


-- Exercise 5: Monthly revenue
SELECT
    YEAR(o.order_purchase_timestamp) AS order_year,
    MONTH(o.order_purchase_timestamp) AS order_month,
    ROUND(SUM(p.payment_value), 2) AS monthly_revenue
FROM orders o
JOIN order_payments p
    ON o.order_id = p.order_id
GROUP BY
    YEAR(o.order_purchase_timestamp),
    MONTH(o.order_purchase_timestamp)
ORDER BY order_year, order_month;


-- Exercise 6: Revenue by payment type
SELECT
    payment_type,
    ROUND(SUM(payment_value), 2) AS total_revenue,
    ROUND(
        SUM(payment_value) * 100.0 /
        (SELECT SUM(payment_value) FROM order_payments),
        2
    ) AS revenue_percentage
FROM order_payments
GROUP BY payment_type
ORDER BY total_revenue DESC;


-- Exercise 7: Top 10 cities by revenue
SELECT
    c.customer_city,
    ROUND(SUM(p.payment_value), 2) AS total_revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_payments p
    ON o.order_id = p.order_id
GROUP BY c.customer_city
ORDER BY total_revenue DESC
LIMIT 10;


-- Exercise 8: Top 10 product categories by sales revenue
SELECT
    pr.product_category_name,
    ROUND(SUM(oi.price), 2) AS total_sales
FROM order_items oi
JOIN products pr
    ON oi.product_id = pr.product_id
GROUP BY pr.product_category_name
ORDER BY total_sales DESC
LIMIT 10;


-- Exercise 9: Average delivery time
SELECT
    ROUND(
        AVG(
            DATEDIFF(
                order_delivered_customer_date,
                order_purchase_timestamp
            )
        ), 2
    ) AS average_delivery_days
FROM orders
WHERE order_status = 'delivered'
AND order_delivered_customer_date IS NOT NULL
AND order_purchase_timestamp IS NOT NULL;


-- Exercise 10: Average review score by order status
SELECT
    o.order_status,
    ROUND(AVG(r.review_score), 2) AS average_review_score
FROM orders o
JOIN older_reviews r
    ON o.order_id = r.order_id
GROUP BY o.order_status
ORDER BY average_review_score DESC;
