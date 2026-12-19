use sakila;

-- PART 1 

-- 1

SELECT  first_name,last_name,email FROM customer 
WHERE first_name ='MARY' ;

-- 2 

SELECT * FROM film 
WHERE rental_rate > 3.00 ;

-- 3 

SELECT title ,rating ,length FROM film 
WHERE rating IN( 'PG','PG-13');

-- 4 

SELECT first_name , last_name FROM customer
WHERE last_name LIKE 'S%';

-- 5 

SELECT customer_id , amount, payment_date FROM payment
WHERE amount BETWEEN 5 and 10 ;

-- 6 

SELECT title , length , rental_rate FROM film 
WHERE length BETWEEN 90 AND 120 
AND rental_rate <=3 ;

-- PART 2 

-- 7

SELECT title , length FROM film 
ORDER BY  length DESC
LIMIT 10 ;

-- 8 

SELECT amount FROM payment 
ORDER BY amount DESC 
LIMIT 5 ;

-- 9 

SELECT first_name , last_name FROM customer 
ORDER BY last_name ASC , first_name ASC ;

-- 10 

SELECT payment_id , payment_date , amount FROM payment 
ORDER BY payment_date DESC 
LIMIT 10 ;

-- PART 3 

-- 11 

SELECT store_id , count(customer_id ) AS total_customers 
FROM customer 
group by store_id ;

-- 12 

SELECT rating , count(film_id) AS total_films 
FROM film 
GROUP BY rating ;

-- 13 

SELECT rating , AVG(rental_rate) AS avg_sales  
FROM film 
GROUP BY rating ;

-- 14 

SELECT customer_id ,SUM( amount) AS total_sales 
FROM payment 
GROUP BY customer_id ;

-- 15 

SELECT staff_id , COUNT(rental_id) AS total_rentals 
FROM rental  
GROUP BY staff_id ;

-- PART 4 

-- 16 

SELECT rating , COUNT(film_id) AS total_films 
FROM film 
Group BY rating 
HAVING total_films >150 ;

-- 17 

SELECT customer_id , SUM(amount) AS total_sales 
FROM payment 
GROUP BY customer_id 
HAVING total_sales >100 ;

-- 18 

SELECT staff_id ,COUNT(rental_id) AS total_rental 
FROM rental 
GROUP BY staff_id 
HAVING total_rental > 500 ;

-- 19 

SELECT rating , AVG(rental_rate) AS AVG_rentals 
FROM film 
GROUP BY rating 
HAVING AVG_rentals > 2.50 ;

-- PART 5 

-- 20 

SELECT f.title , c.name FROM film f 
INNER JOIN  film_category fc 
                            ON f.film_id = fc.film_id 
 INNER JOIN category C 
                            ON FC.category_id = c.category_id ;
  
  -- 21 
  
  SELECT c.first_name ,c.last_name , r.rental_id , r.rental_date 
  FROM customer c 
  INNER JOIN rental r 
  
					ON c.customer_id = r.customer_id ;
 
 -- 22
 
 Select c.first_name , c.last_name , p.payment_id ,p.amount,p.payment_date 
 FROM customer c 
 INNER JOIN payment p ON c.customer_id = p.customer_id ;
 
 -- 23 
 
 SELECT f.title , l.name FROM film f 
 INNER JOIN language l ON F.language_id = l.language_id  ;
 
-- 24 

Select f.title , a.first_name , a.last_name FROM film f 
INNER JOIN film_actor fa
                          ON f.film_id = fa.film_id  
INNER JOIN actor a 
                   ON fa.actor_id = a.actor_id;                  
 
 -- 25 

 Select i.inventory_id , f.title  FROM film f
 INNER JOIN inventory i ON f.film_id = i.film_id ;
 
 -- PART 6 
 
 -- 26 
 
 SELECT c.first_name , c.last_name ,SUM(p.amount) AS total_sales 
 FROM customer c 
 INNER JOIN payment p ON c.customer_id = p.customer_id 
 GROUP BY c.first_name , c.last_name 
 ORDER BY total_sales DESC 
 LIMIT 5 ;
 
 -- 27 
 
 SELECT c.name , COUNT(fc.film_id)AS total_films FROM category c 
 INNER JOIN film_category fc ON c.category_id = fc.category_id 
 GROUP BY c.name 
 HAVING total_films >60 
 ORDER BY total_films DESC ;
 
 -- 28 
 
 SELECT f.title ,COUNT(r.rental_id) AS total_rentals FROM film f 
 INNER JOIN inventory i  ON f.film_id = i.film_id
 INNER JOIN rental r     ON i.inventory_id = r.inventory_id 
 GROUP BY f.film_id
 ORDER BY total_rentals DESC 
 LIMIT 10 ;
 
 -- 29 
 
 SELECT c.first_name ,c.last_name ,COUNT(r.rental_id) AS total_rentals FROM customer c 
 INNER JOIN rental r ON c.customer_id = r.customer_id 
 GROUP BY c.first_name ,c.last_name
 HAVING total_rentals  >= 20 
 ORDER BY total_rentals DESC ; 
 
 -- 30 
 
SELECT s.staff_id , s.first_name , s.last_name , sum(p.amount) AS total_sales 
FROM staff s 
INNER JOIN payment p ON s.staff_id = p.staff_id 
GROUP BY  s.staff_id , s.first_name , s.last_name 
ORDER BY total_sales DESC 
LIMIT 5 ;
 
 