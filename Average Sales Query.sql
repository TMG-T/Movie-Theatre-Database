-- On Average, how many seats by type were bought.
SELECT 
#averaging the total amounts of each each type of seat bought 
	 ROUND(AVG(CASE WHEN seat_type = 'Standard' THEN 1 ELSE 0 END) * 100, 2)  AS Percent_Standard_Seat,
     ROUND(AVG(CASE WHEN seat_type = 'Premium' THEN 1 ELSE 0 END) * 100, 2) AS Percent_Premium_Seat,
     ROUND(AVG(CASE WHEN seat_type = 'VIP' THEN 1 ELSE 0 END) * 100, 2) AS Percent_VIP_Seat
FROM seat;
