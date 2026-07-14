/* ============================================================
   SECTION 1 — DDL & DML (Scenario-Based)
   Capstone Project — DVD Rental Database
   ============================================================ */

/* ------------------------------------------------------------
   Scenario 1:
   "A new customer walks into the store to rent a movie.
    You need to capture all the necessary information."
------------------------------------------------------------ */

/* QUESTION 1:
   "Write the DDL to create a new temporary table called
    new_customer with appropriate fields."
*/
CREATE TEMP TABLE new_customer (
    customer_id INT PRIMARY KEY,
    store_id INT NOT NULL,
    first_name VARCHAR(30) NOT NULL,
    last_name VARCHAR(30) NOT NULL,
    email VARCHAR(50),
    address_id INT NOT NULL,
    activebool BOOLEAN DEFAULT TRUE,
    create_date DATE DEFAULT CURRENT_DATE,
    last_update TIMESTAMP DEFAULT NOW(),
    active INT DEFAULT 1
);

/* QUESTION 2:
   "Insert a record for the new customer into the new_customer table."
*/
INSERT INTO new_customer(customer_id, store_id,first_name,last_name,email,address_id,activebool,create_date,last_update,active)
VALUES
(605,1,'Hana','tamirat','hanicho@gmail.com',1,true,'2026-5-7','2026-6-10',1),
(606,2,'Ruth','Woldehiwot','ruthwoldehiwot@gmail.com',11,true,'2026-05-05','2026-05-06',1),
(607,2,'Ismael','Nasir','ismaelnasir@gmail.com',10,true,'2026-05-05','2026-05-06',1),
(608,2,'Eyob','Arega','aregaeyob3@gmail.com',10,true,'2026-05-05','2026-05-06',1);

/* QUESTION 3:
   "Insert the customer into the main customer table
    based on the record in new_customer."
*/
INSERT INTO customer(customer_id, store_id, first_name,last_name,email,address_id,activebool,create_date,last_update,active)
SELECT customer_id, store_id,first_name,last_name,email,address_id,activebool,create_date,last_update,active
FROM new_customer;

/* QUESTION 4:
   "Insert a new record into the rental table for this customer,
    including rental date, inventory_id, and staff_id."
*/
INSERT INTO rental(rental_id, rental_date,inventory_id,customer_id,return_date,staff_id)
VALUES (16050,'7/5/2026',12,605,'10/6/2026',1);

/* QUESTION 5:
   "Insert a corresponding payment record into the payment table
    for this rental, recording the amount and payment date."
*/
INSERT INTO payment(payment_id,customer_id,staff_id, rental_id, amount, payment_date)
VALUES (32099,605,1,16050,120,'2026/6/10');


/* ------------------------------------------------------------
   Scenario 2:
   "A new film is released and needs to be added to the system."
------------------------------------------------------------ */

/* QUESTION 6:
   "Create a temporary table new_film with fields such as title,
    description, release_year, language_id, rental_duration, etc."
*/
CREATE TEMP TABLE new_film (
    film_id INT NOT NULL PRIMARY KEY,
    title VARCHAR NOT NULL,
    description TEXT,
    release_year SMALLINT,
    language_id SMALLINT,
    rental_duration SMALLINT,
    rental_rate NUMERIC(4,2),
    length SMALLINT,
    replacement_cost NUMERIC(5,2),
    rating MPAA_RATING,
    last_update TIMESTAMP DEFAULT NOW(),
    special_features TEXT[],
    full_text TSVECTOR
);

/* QUESTION 7:
   "Insert a record for the new film into new_film table."
*/
INSERT INTO new_film (
    film_id, title, description, release_year, language_id, 
    rental_duration, rental_rate, length, replacement_cost, 
    rating, special_features, full_text
)
VALUES (
    1001, 
    'Dolovia', 
    'A movie about miners trapped in a cave-in in Shakiso', 
    2026, 
    1, 
    3, 
    19.90, 
    120, 
    15.00, 
    'PG-13', 
    '{Trailers}', 
    to_tsvector('english', 'A movie about miners trapped in a cave-in in Shakiso')
);

/* QUESTION 8:
   "Insert the new film into the main film table using the data
    from new_film."
*/
INSERT INTO film (
    film_id, title, description, release_year, language_id, 
    rental_duration, rental_rate, length, replacement_cost, 
    rating, special_features, fulltext
)
SELECT 
    film_id, 
    title, 
    description, 
    release_year, 
    language_id, 
    rental_duration, 
    rental_rate, 
    length, 
    replacement_cost, 
    rating, 
    special_features, 
    full_text
FROM new_film;

/* QUESTION 9:
   "Add inventory: insert 3 available copies of this new film
    into the inventory table."
*/
INSERT INTO inventory (inventory_id, film_id,store_id,last_update) 
VALUES 
(4582, 1001, 1, current_date),
(4583, 1001, 2, current_date),
(4584, 1001, 2, current_date);
