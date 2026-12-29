use retail_pipeline_db;
select * from orders limit 10;

select * from customers limit 20;

select * from orders 
where order_status  = "delivered";

select* from orders 
order by order_purchase_timestamp desc;

select * from orders 
where order_status  = "canceled";

select * from orders 
order by order_purchase_timestamp > "2018-01-01";

select order_id,customer_id,order_purchase_timestamp from orders
order by order_purchase_timestamp desc limit 10;


select COUNT(*) as total_orders, order_status from orders
group by order_status;

select round(avg(review_score),2) as review_score_avg,review_score from order_reviews
group by review_score;

select count(customer_id),customer_city from customers
group by customer_city;

select sum(payment_value) Total_values,payment_type from order_payments
group by payment_type;

select order_status, count(*) as total_orders,round(count(*) * 100.0 / (select count(*)from orders),2) as percentage  from orders
group by order_status;

select payment_type,round(sum(payment_value)*100.0/(select sum(payment_value) from order_payments),2) from order_payments
group by payment_type;

select payment_type, round(avg(payment_value),2) from order_payments
group by payment_type