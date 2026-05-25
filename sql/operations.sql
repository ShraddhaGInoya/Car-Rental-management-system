-- 1 Check active promotions and associated cars:
USE easy_car_rental;
SELECT p.code, p.discount_percentage, c.brand , c.model
FROM easy_car_rental.promotion p
JOIN car c ON p.car_id = c.car_id
WHERE CURDATE() BETWEEN p.start_date AND p.end_date;

-- 2 Check cars to be returned today
 
SELECT r.rental_id, c.car_id, c.brand, c.model, r.return_date, cu.name
FROM easy_car_rental.rental r
JOIN car c ON r.car_id = c.car_id
JOIN customer cu ON r.customer_id = cu.customer_id
WHERE r.return_date = CURDATE();

-- 3 Show current rented cars:
 
SELECT c.car_id, c.brand, c.model, r.rental_date, r.return_date, cu.name
FROM easy_car_rental.rental r
JOIN car c ON r.car_id = c.car_id
JOIN customer cu ON r.customer_id = cu.customer_id
WHERE r.status = 'Active'
Limit 10;

-- 4 Check available cars for rent:

SELECT * FROM easy_car_rental.car
WHERE status = 'Available'
Limit 10;

-- 5 Revenues generated in month:

SELECT SUM(final_amount) AS total_revenue
FROM easy_car_rental.invoice
WHERE MONTH(issue_date) = MONTH(CURDATE()) AND YEAR(issue_date) =
YEAR(CURDATE());

-- 6 Most Rented Cars This Month:

SELECT c.car_id, c.BRAND, c.model, COUNT(*) AS rental_count
FROM easy_car_rental.rental r
JOIN car c ON r.car_id = c.car_id
WHERE MONTH(r.rental_date) = MONTH(CURDATE()) AND YEAR(r.rental_date) =
YEAR(CURDATE())
GROUP BY c.car_id
ORDER BY rental_count;

-- 7 Find most rented car of all time:

SELECT c.car_id, c.brand, c.model, COUNT(r.rental_id) AS rental_count
FROM easy_car_rental.car c
JOIN rental r ON c.car_id = r.car_id
GROUP BY c.car_id
ORDER BY rental_count desc
LIMIT 10;

-- 8  Customers with most rentals:

SELECT cu.customer_id, cu.name, COUNT(*) AS total_rentals
FROM easy_car_rental.rental r
JOIN customer cu ON r.customer_id = cu.customer_id
GROUP BY cu.customer_id
ORDER BY total_rentals desc
LIMIT 10;

-- 9 Unpaid invoices

SELECT * FROM easy_car_rental.invoice
WHERE status = 'Pending'
Limit 10;


-- 10 Daily income report:

SELECT DATE(issue_date) AS date, SUM(final_amount) AS daily_total
FROM easy_car_rental.invoice
WHERE issue_date >= CURDATE() - INTERVAL 7 DAY
GROUP BY DATE(issue_date)
ORDER BY DATE(issue_date);

-- 11 Record new car rental

INSERT INTO rental (customer_id, car_id, rental_date, return_date, status, staff_id)
VALUES (5, 12, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 5 DAY),
'Active', 3);
-- Update the car status
UPDATE car
SET status = 'Rented'
WHERE car_id = 12; -- Update car_id accordingly.

-- 12  Update Return of Rental
UPDATE rental
SET status = 'Completed',
return_date = CURDATE()
WHERE rental_id = 150; -- UPDATE RENTAL_ID ACCORDINGLY
-- Update the car status
UPDATE car
SET status = 'Available'
WHERE car_id = (
SELECT car_id FROM rental WHERE rental_id = 150 --UPDATE RENTAL ID
);

-- 13 Set Invoice payment
UPDATE invoice
SET status = 'Paid'
WHERE invoice_id = 1072;

-- 14 Add Promotion
INSERT INTO promotion (
code, discount_percentage, start_date, end_date, car_id, car_type_id
) VALUES (
'NEWYEAR2025', 15.00, '2025-12-25', '2026-01-10', 12, 2
);
 
 -- 15 Delete Promotion
 DELETE FROM easy_car_rental.promotion
WHERE promotion_id = 19;

-- 16 Extend Promotion

UPDATE promotion
SET end_date = DATE_ADD(end_date, INTERVAL 7 DAY)
WHERE code = 'NEWYEAR2025';

-- 17  Add new car
INSERT INTO car (
brand, model, year, color, daily_rate, status, type_id
) VALUES (
'Toyota', 'Camry', 2023, 'Silver', 98.50, 'Available', 1
);

-- 18  Delete car
DELETE FROM car
WHERE car_id = 51;

-- 19  Record car maintenance
INSERT INTO maintenance (
car_id, maintenance_date, description, cost
) VALUES (
51, '2025-03-23', 'Oil change and tire rotation', 120.00
);


