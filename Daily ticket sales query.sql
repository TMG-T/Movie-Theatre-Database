-- Count tickets sold by day 
SELECT 
#aggregating results from CASE statement to see how manpy purchases are completed
	COUNT(CASE WHEN payment_status = 'Completed' THEN 1 ELSE 0 END) AS Completed_Purchases,
    booking_time,
    SUM(price.price) AS price_per_day
FROM
	booking
INNER JOIN 
	price
ON
	booking.showtime_id = price.showtime_id
#organizing all results by day 
GROUP BY 
	booking_time
