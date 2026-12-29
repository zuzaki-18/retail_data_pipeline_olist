use retail_pipeline_db;

select count(*) as total_number, order_status from orders
group by order_status
order by order_status desc;

select count(*), order_status from orders
group by order_status having order_status = 'canceled';

select month(order_purchase_timestamp) as month_wise,count(order_id) from orders
where year(order_purchase_timestamp) = 2018
group by month_wise
order by month_wise

