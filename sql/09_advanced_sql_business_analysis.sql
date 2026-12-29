use retail_pipeline_db;

select year(order_purchase_timestamp) as order_year , count(*) as total_orders from orders
group by order_year
order by order_year;

select month (order_purchase_timestamp) as order_month , count(*) as total_orders from orders
where year (order_purchase_timestamp) =  2018
group by order_month
order by order_month;

select round(avg(datediff(order_delivered_customer_date,order_purchase_timestamp)),2) from orders
where order_status = 'delivered';

select count(distinct customer_id) as unique_customers, customer_city from customers
group by customer_city
order by unique_customers;

select customer_id , count(*) as orders_placed from orders
group by customer_id
order by orders_placed desc limit 10;

select customer_id, count(*) as total_orders from orders
group by customer_id having count(*) > 1;

select year(o.order_purchase_timestamp) as years,sum(p.payment_value) as total_payments
from orders o 
join order_payments p on o.order_id = p.order_id
group by  years
order by total_payments;

select * from order_payments;

SELECT
    payment_type,
    SUM(payment_value) AS total_payment,
    ROUND(
        SUM(payment_value) * 100.0 /
        (SELECT SUM(payment_value) FROM order_payments),
        2
    ) AS percentage_contribution
FROM order_payments
GROUP BY payment_type
ORDER BY percentage_contribution DESC;

SELECT
    order_id,
    DATEDIFF(
        order_delivered_customer_date,
        order_purchase_timestamp
    ) AS delivery_days,
    CASE
        WHEN DATEDIFF(order_delivered_customer_date, order_purchase_timestamp) <= 7
            THEN 'Fast'
        WHEN DATEDIFF(order_delivered_customer_date, order_purchase_timestamp) BETWEEN 8 AND 15
            THEN 'Normal'
        WHEN DATEDIFF(order_delivered_customer_date, order_purchase_timestamp) > 15
            THEN 'Slow'
    END AS delivery_category
FROM orders
WHERE order_status = 'delivered';

SELECT
    order_id,
    DATEDIFF(
        order_delivered_customer_date,
        order_purchase_timestamp
    ) AS delivery_days,
    CASE
        WHEN DATEDIFF(order_delivered_customer_date, order_purchase_timestamp) <= 7
            THEN 'Fast'
        WHEN DATEDIFF(order_delivered_customer_date, order_purchase_timestamp) BETWEEN 8 AND 15
            THEN 'Normal'
        WHEN DATEDIFF(order_delivered_customer_date, order_purchase_timestamp) > 15
            THEN 'Slow'
    END AS delivery_category
FROM orders
WHERE order_status = 'delivered';