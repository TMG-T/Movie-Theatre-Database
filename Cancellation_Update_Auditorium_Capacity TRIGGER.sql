DELIMITER $$
CREATE TRIGGER Cancellation_Update_Auditorium_Capacity
#after an insert is amde on booking where someone cancells a purchase
AFTER INSERT ON booking
FOR EACH ROW
BEGIN
#adds one seat from the auditoriums depending on the WHERE condition and changes is_booked to 0 for that seat
UPDATE theatre
SET auditorium_1_seats = auditorium_1_seats + 1, auditorium_2_seats = auditorium_2_seats + 1, 
	auditorium_3_seats = auditorium_3_seats + 1, is_booked = 0

#where clause verifies input by checking that the seat is one of the allowed 
#values and if the seat is already booked
WHERE seat.seat_number IN 
	(SELECT Allowed_Seats, seat.is_booked
    FROM AllowedValues
    INNER JOIN seat
    ON AllowedValues.Allowed_Seats = seat.seat_number
    INNER JOIN booking
    ON seat.sead_id = booking.seat_id
    WHERE seat.is_booked = 1 AND booking.paymemt_status = 'Cancelled'); 

#if it passes the where clause the auditorium seats are updated 
#and the changes are logged into the booking log table 
INSERT INTO booking_log (seat_number, time_of_booking, action_performed)
VALUES (seat_number, NOW(), 'Purchase Cancelled');
END$$
DELIMITER ;
