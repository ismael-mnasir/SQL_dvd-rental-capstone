/* ============================================================
   CASE STUDIES — DQL
   ============================================================ */

/* CASE STUDY 1:
   "Find customers who rented more than 20 movies and spent more
    than $100 in total. Return full name, email, total rentals,
    and total amount paid. Sort by highest total spent."
*/
SELECT 
    CONCAT(c.first_name, ' ', c.last_name) AS full_name,
    c.email,
    COUNT(DISTINCT r.rental_id) AS total_rentals,
    SUM(p.amount) AS total_amount_paid
FROM customer c
LEFT JOIN rental r ON c.customer_id = r.customer_id
LEFT JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.email
HAVING COUNT(DISTINCT r.rental_id) > 20
   AND SUM(p.amount) > 100
ORDER BY total_amount_paid DESC;

/* CASE STUDY 2:
   "Find all films rented fewer than 5 times. Return film title,
    rental count, and average rental rate. Sort by rental count
    ascending and limit to 20 films."
*/
SELECT 
    f.film_id, f.title,
    COUNT(r.rental_id) AS rental_count,
    AVG(f.rental_rate) AS average_rental_rate
FROM film f
LEFT JOIN inventory i ON f.film_id = i.film_id
LEFT JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY f.film_id, f.title
HAVING COUNT(r.rental_id) < 5
ORDER BY rental_count ASC
LIMIT 20;
