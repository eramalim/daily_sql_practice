/*Business Context
A logistics network tracks every delivered shipment with its carrier, promised transit hours, 
and actual transit hours. Carrier operations wants to audit carriers that repeatedly miss their delivery promises*/

-- Write your query for: 776. Delayed Package Deliveries By Carrier | @Amazon
select carrier_name,
count(*) as delayed_shipments,
round(avg(actual_hours - promised_hours),2) as avg_delay_hours
from shipments where actual_hours > promised_hours
group by carrier_name having count(*) >= 3 
order by delayed_shipments desc, avg_delay_hours desc, carrier_name asc 
