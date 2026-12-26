/*Business Context
A food delivery app records every order with the customer's name, delivery status, and driver tip amount. 
The loyalty team wants to recognize customers who consistently tip on their delivered orders.*/

-- Write your query for: 794. Frequent Tipping Delivery Customers | @Swiggy
select customer_name,
count(*) as tipped_orders,
sum(tip_amount) as total_tips,
round(avg(tip_amount),2) as avg_tip from 
food_deliveries where status = 'Delivered' and tip_amount >0
group by customer_name having count(*) >=3
order by total_tips desc
