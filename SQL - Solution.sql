
with CTE as (
select orders.order_id,
	   orders.order_date,
       orders.order_quantity,
       (select max(promo_id) 
        from   promotions 
        where  orders.order_date >= promotions.start_date and 
			   orders.order_date <= promotions.end_date
		) as promotions  
from Orders)

select  count(CTE.order_id) "Non-Promo orders"
from    CTE 
where   promotions is null


