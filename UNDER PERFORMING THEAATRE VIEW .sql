CREATE VIEW Under_Performing_Theatre AS
SELECT theatre.theatre_id AS Under_Performing_Theatres, theatre.theatre_name, SUM(PRICE) AS total_theatre_revenue
FROM price
#Joing tables together so data can be grouped by theatre id and location 
INNER JOIN showtime
ON price.showtime_id = showtime.showtime_id
INNER JOIN theatre 
ON showtime.theatre_id = theatre.theatre_id
GROUP BY theatre.theatre_id, theatre.theatre_name

#comparing the sum of PRICE being compared to each individual theatre's average
HAVING SUM(PRICE) < 
	(SELECT AVG(PRICE) FROM price)
ORDER BY SUM(PRICE) ASC; 
