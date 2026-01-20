# Calculate total revenue per theatre, including refunds, cancellations by location, for financial analysis.

#Creating and populating temp table for later comparison 
CREATE TEMPORARY TABLE temp_booking_status(
booking_id INT PRIMARY KEY,
booking_status VARCHAR(50)
);

INSERT INTO temp_booking_status 
(SELECT booking_id, payment_status 
FROM booking
WHERE payment_status = 'Cancelled'
);

SELECT
	theatre_location, theatre_name, SUM(price) AS Revenue_Per_Theatre
FROM 
	THEATRE
    
#Joining tables to be able to group by theatre location and ID
INNER JOIN 
	SEAT
ON 
	theatre.theatre_id = seat.theatre_id
INNER JOIN
	price
ON
	seat.seat_id = price.seat_id
INNER JOIN 
	booking
ON
	seat.seat_id = booking.seat_id

#Checks if booking status is in temp to so cancelled payments are not added to revenue
WHERE booking.payment_status NOT IN 
	(SELECT booking_status
    FROM temp_booking_status)
GROUP BY 
	theatre_location, theatre_name

