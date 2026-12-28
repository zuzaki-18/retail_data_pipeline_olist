use retail_pipeline_db;

select * from orders ;

select distinct order_status from orders ;

select order_id,order_status,
case 
	when order_status = 'delivered' then 'Completed'
    when order_status = 'canceled' then 'cancelled'
    else  'Others'
    end as order_category
    from orders;
    
select order_id,payment_value,
	case 
		when payment_value < '100' then 'Low' 
		when payment_value between 100 and 500 then 'medium'
        when payment_value > 500 then 'high'
        end as Price_Category 
        from order_payments;
        
select distinct payment_type from order_payments;

select count(*),order_status from orders 
group by order_status having count(*) > 1000;

select count(*),payment_type from order_payments
group by payment_type having sum( payment_value )> 100000;

select order_id,payment_value from order_payments
where payment_value >(select avg(payment_value) from order_payments);

select cutomer_id,count(*) as total_orders from orders
group by customer_id having count(*) > (select avg(ord_count) from(


