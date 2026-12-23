/*Business Context
A food delivery platform logs every order with its neighborhood, placement timestamp, order total, and status. 
Operations wants to staff overnight couriers by finding neighborhoods with strong late-night delivered order volume.*/

select neighborhood,
count(*) as late_night_orders,
sum(order_total) as total_revenue
from delivery_orders where status = 'Delivered' 
and extract(hour from ordered_at) in (22, 23, 0,1,2,3)
group by neighborhood
having count(*) >=3
order by neighborhood desc, total_revenue desc, neighborhood asc
