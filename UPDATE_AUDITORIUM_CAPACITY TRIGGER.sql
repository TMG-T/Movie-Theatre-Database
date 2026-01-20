DELIMITER $$
CREATE TRIGGER Update_Auditorium_Capacity
AFTER INSERT ON booking
FOR EACH ROW
BEGIN
UPDATE theatre
SET auditorium_1_seats = auditorium_1_seats - 1, auditorium_2_seats = auditorium_2_seats - 1, 
	auditorium_3_seats = auditorium_3_seats - 1, is_booked = 1
WHERE seat.seat_number IN 
	(SELECT Allowed_Seats, seat.is_booked
    FROM AllowedValues
    INNER JOIN seat
    ON AllowedValues.Allowed_Seats = seat.seat_number
    WHERE seat.is_booked != 1); 

INSERT INTO inventory_log (seat_number, time_of_booking)
VALUES (seat_number, NOW());
END$$
DELIMITER ;
