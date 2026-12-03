/*
Faith Coufal
Query 1: Write a query that generates a new userid and email for all of it’s customers by using a subquery as a inline view (temp table).
Query 1.A: First get the following query working that will generate a new userid for all customers. How to generate userid:
• First CONCAT the following parts: first 2 letters of the first name , an underscore, first 5 letters of the last name, the customer id
• Then LOWER case all letters
*/

SELECT customer_id, first_name, last_name, LOWER(CONCAT(LEFT(first_name, 2), '_', LEFT(last_name, 5), customer_id)) AS userid
FROM customer;

/*
Faith Coufal
Query 1.B: Generate a new company email for all customers, by using the previous query as a subquery in your FROM clause, that returns all the data from the
subquery using the wildcard character, plus generating the new email based on the userid followed by @sakila.org
*/

SELECT *, CONCAT(userid, '@sakila.org') AS new_email
FROM (
	SELECT customer_id, first_name, last_name, LOWER(CONCAT(LEFT(first_name, 2), '_', LEFT(last_name, 5), customer_id)) AS userid
	FROM customer
	) c ;
    
/*
Khumo Nakedi
Query 2: Write a query the displays the following rental information sorted by the rental date. Required functions: QUARTER, WEEK, TIME_FORMAT.
*/

SELECT rental_date,
	QUARTER (rental_date) AS rental_quarter,
    WEEK (rental_date, 0) AS rental_week,
    TIME_FORMAT (rental_date, '%h:%i %p') AS rental_time
FROM rental 
ORDER BY rental_date;
    
/*
Faith Coufal
Query 3: Your store will NOT be open during the holiday weekend. So, write a query that will establish a new due date based on the following rule. If it’s due on
the weekend (Sunday = DOW 1, Saturday = DOW 7) then establish a new due date by adding 2 if it’s due on a Saturday and adding 1 if it’s due on a Sunday.
Query 3.A: First get the subquery working that displays the following rental information. NOTE: that the rental duration is in the film table but to get to it you
must join the following tables: rental, inventory, and film. ALSO, filter to ONLY display rentals that have NOT been returned.
To display the due date, you must DATE_ADD the rental duration to the rental date.
To display the day of the week for the due date, you must use the DATE_ADD to create the due date nested inside of DAYOFWEEK
*/

SELECT 
    rental_id,
    customer_id,
    rental_date,
    rental_duration,
    DATE_ADD(rental_date,
        INTERVAL rental_duration DAY) AS due_date,
    DAYOFWEEK(DATE_ADD(rental_date,
                INTERVAL rental_duration DAY)) AS due_date_dow
FROM
    inventory i
        JOIN
    rental r ON i.inventory_id = r.inventory_id
        JOIN
    film f ON i.film_id = f.film_id
WHERE
    return_date IS NULL;
	
/*
Faith Coufal
Query 3.B: Use the previous query as a subquery in your FROM clause, base query will return all columns from the subquery using the wildcard (*) AND also use
a CASE function to create a new due date:
o DATE_ADD 2 if the due date DOW is Saturday (DOW = 7)
o DATE_ADD 1 if the due date DOW is Sunday (DOW = 1)
o OTHERWISE due date remands the same
Filter to only display DOW 7 & 1 and Sort by rental_id
*/	

SELECT *,
	CASE due_date_dow
		WHEN 7 THEN DATE_ADD(due_date, INTERVAL 2 DAY)
        WHEN 1 THEN DATE_ADD(due_date, INTERVAL 1 DAY)
        ELSE due_date
	END AS new_due_date
    
FROM
(
SELECT rental_id, customer_id, rental_date, rental_duration, DATE_ADD(rental_date, INTERVAL rental_duration DAY) AS due_date, DAYOFWEEK(DATE_ADD(rental_date, INTERVAL rental_duration DAY)) AS  due_date_dow
FROM inventory i JOIN rental r
		ON i.inventory_id = r.inventory_id
	JOIN film f
		ON i.film_id = f.film_id
WHERE return_date IS NULL
) f

WHERE due_date_dow  = 1 OR due_date_dow = 7;
