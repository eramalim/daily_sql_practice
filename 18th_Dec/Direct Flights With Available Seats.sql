/*Business Context
A travel search engine stores upcoming flights with their airline, number of layover stops, remaining seat count, and ticket price. 
Two companions want to search for nonstop flights that have enough seats available for both of them.*/

-- Write your query for: 770. Direct Flights With Available Seats | @Expedia
select flight_id, 
airline,
ticket_price,
seats_available from Flights
where seats_available >=2 and
stops = 0 order by ticket_price, flight_id
