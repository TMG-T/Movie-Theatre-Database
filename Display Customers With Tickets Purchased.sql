-- Display all customers who purchased tickets.
SELECT 
	user_id AS Users_With_Completed_Purchases
FROM 
	booking
WHERE 
	payment_status = 'Completed';
