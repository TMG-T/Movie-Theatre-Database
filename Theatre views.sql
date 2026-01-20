
CREATE VIEW Top_Performing_Theatre AS
SELECT theatre.theatre_id, SUM(PRICE)
FROM price
INNER JOIN showtime
ON price.showtime_id = showtime.showtime_id
INNER JOIN theatre 
ON showtime.theatre_id = theatre.theatre_id
GROUP BY theatre_id
HAVING SUM(PRICE) > AVG(PRICE)
ORDER BY SUM(PRICE) ASC; 

CREATE VIEW Under_Performing_Theatre AS
SELECT theatre.theatre_id, SUM(PRICE)
FROM price
INNER JOIN showtime
ON price.showtime_id = showtime.showtime_id
INNER JOIN theatre 
ON showtime.theatre_id = theatre.theatre_id
GROUP BY theatre_id
HAVING SUM(PRICE) < AVG(PRICE)
ORDER BY SUM(PRICE) ASC; 


