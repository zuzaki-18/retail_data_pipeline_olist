use retail_pipeline_db;

select o.order_id,o.order_status,c.customer_city
from customers c
inner join orders o on c.customer_id = o.customer_id;

select o.order_id,o.order_status,p.payment_type,p.payment_value
from orders o
inner join order_payments p on o.order_id = p.order_id; 

select o.order_id,o.order_status,a.review_score
from orders o
inner join order_reviews a on o.order_id = a.order_id;

select c.customer_id,c.customer_city,o.order_id,o.order_status
from customers c
left join orders o on c.customer_id = o.customer_id;

select o.order_id,o.order_status,r.review_id,r.review_score
from orders o
left join order_reviews r on o.order_id = r.order_id;

select o.order_id,p.product_id,p.product_category_name,s.seller_id,a.price
from orders o
join order_items a on o.order_id = a.order_id
join products p on a.product_id = p.product_id
join sellers s on a.seller_id = s.seller_id;

select c.customer_city,o.order_id,o.order_status,p.payment_type,p.payment_value
from customers c
join orders o on c.customer_id = o.customer_id
join order_payments p on p.order_id = o.order_id;

select c.customer_city,sum(a.payment_value) as total_revenue
from customers c
join orders o on c.customer_id = o.customer_id
join order_payments a on o.order_id = a.order_id
group by c.customer_city;

select o.order_status,avg(r.review_score) as avg_review_score
from orders o
join order_reviews r on o.order_id = r.order_id
group by o.order_status;

select c.customer_id, c.customer_city,sum(a.payment_value) as total_payment 
from customers c
join orders o on c.customer_id = o.customer_id
join order_payments a on o.order_id = a.order_id
group by c.customer_id,c.customer_city
order by total_payment desc limit 10;
