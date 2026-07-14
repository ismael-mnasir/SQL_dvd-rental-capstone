/* ============================================================
   SECTION 2 — DQL (General Analysis Queries)
   ============================================================ */

/* QUESTION 8:
   "List the top 10 longest movies along with their length and title."
*/
SELECT title, length
FROM film
ORDER BY length DESC
LIMIT 10;

/* QUESTION 9:
   "Find all customers who have rented more than 10 movies."
*/
SELECT c.customer_id, c.first_name, c.last_name, COUNT(r.rental_id) AS total_rentals
FROM customer c
JOIN rental r ON c.customer_id = r.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING COUNT(r.rental_id) > 10
ORDER BY total_rentals DESC;

/* QUESTION 10:
   "Get the average rental rate for each movie rating."
*/
SELECT rating, AVG(rental_rate) AS avg_rental_rate
FROM film
GROUP BY rating
ORDER BY avg_rental_rate DESC;

/* QUESTION 11:
   "Find the top 5 cities with the most customers."
*/
SELECT ci.city, COUNT(c.customer_id) AS total_customers
FROM customer c
JOIN address a ON c.address_id = a.address_id
JOIN city ci ON a.city_id = ci.city_id
GROUP BY ci.city
ORDER BY total_customers DESC
LIMIT 5;

/* QUESTION 12:
   "Show the total revenue collected by each staff member."
*/
SELECT s.staff_id, s.first_name, s.last_name, SUM(p.amount) AS total_revenue
FROM payment p
JOIN staff s ON s.staff_id = p.staff_id
GROUP BY s.staff_id, s.first_name, s.last_name;

/* QUESTION 13:
   "Retrieve the 10 most rented films along with how many times each was rented."
*/
SELECT f.title, COUNT(r.rental_id) AS rental_count
FROM film f
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY f.title
ORDER BY rental_count DESC
LIMIT 10;

/* QUESTION 14:
   "Find the customer who has spent the most in total payments."
*/
SELECT c.customer_id, c.first_name, c.last_name, SUM(p.amount) AS total_spent
FROM customer c
JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_spent DESC
LIMIT 1;

/* QUESTION 15:
   "List all movies that have never been rented."
*/
SELECT DISTINCT f.title
FROM film f
LEFT JOIN inventory i ON f.film_id = i.film_id
LEFT JOIN rental r ON i.inventory_id = r.inventory_id
WHERE r.rental_id IS NULL;
