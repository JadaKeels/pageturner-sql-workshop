USE bookstore;
SELECT COUNT(*) FROM books; -- you should get 20

-- Tier 1 - Querying a Single Table -- 

-- Q1
SELECT title, price
FROM books
ORDER BY price DESC

-- Q2
SELECT title, publication_year
FROM books
WHERE publication_year > 2000; 

-- Q3
SELECT *
FROM customers
WHERE country = 'USA';

-- Q4
SELECT DISTINCT country
FROM customers;

-- Q5
SELECT title, price
FROM books
ORDER BY price
LIMIT 5;

-- Q6
SELECT *
FROM books
WHERE title LIKE '%Foundation%';

-- Q7 
SELECT *
FROM books 
WHERE stock_quantity = 0;

-- Teier 2 - Summarizing Data --

-- Q8
SELECT COUNT(*) AS total_books
FROM books;

-- Q9
SELECT ROUND(AVG(price), 2) AS average_price
FROM books;

-- Q10
SELECT 
MIN(price) AS lowest_price, MAX(price) AS highest_price
FROM books;

-- Q11
SELECT genre_id,
COUNT(*) AS book_count
FROM books 
GROUP BY genre_id;

-- Q12 
SELECT genre_id, 
SUM(stock_quantity) AS total_stock
FROM books
GROUP BY genre_id; 

-- Q13
SELECT genre_id, 
COUNT(*) AS book_count 
FROM books
GROUP BY genre_id 
HAVING COUNT(*) > 3;

-- Q14  
SELECT status, 
COUNT(*) AS order_count 
FROM orders
GROUP BY status;

-- Tier 3 - Combining Tables with JOINs --

-- Q15
SELECT b.title, CONCAT(a.first_name, ' ', a.last_name) AS author_name
FROM books b
JOIN authors a
ON b.author_id = a.author_id;

-- Q16 
SELECT b.title, g.name AS genre
FROM books b
JOIN genres g
ON b.genre_id = g.genre_id; 

-- Q17
SELECT o.order_date, o.order_date, CONCAT(c.first_name, ' ', c.last_name) AS customer_name 
FROM orders o
JOIN customers c 
ON o.customer_id = c.customer_id;

-- Q18
SELECT b.title, oi.quantity, oi.unit_price
FROM order_items oi
JOIN books b
ON oi.book_id = b.book_id;

-- Q19
SELECT a.author_id, CONCAT(a.first_name,' ',a.last_name) AS author_name, COUNT(b.book_id) AS books_written
FROM authors a
LEFT JOIN books b
ON a.author_id = b.author_id
GROUP BY a.author_id, a.first_name, a.last_name;

-- Q20
SELECT CONCAT(c.first_name,' ',c.last_name) AS customer_name, COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name;

-- Q21
SELECT b.title, ROUND(AVG(r.rating),1) AS average_rating
FROM books b
JOIN reviews r ON b.book_id = r.book_id
GROUP BY b.book_id, b.title;

-- Tier 4 — Subqueries & Nested Questions --

-- Q22
SELECT *
FROM books
WHERE price >
(
   SELECT AVG(price)
   FROM books
);

-- Q23
SELECT *
FROM books
WHERE book_id NOT IN
(
   SELECT book_id
   FROM order_items
);

-- Q24
SELECT *
FROM customers
WHERE customer_id NOT IN
(
   SELECT customer_id
   FROM orders
);

-- Q25
SELECT b.title, COUNT(r.review_id) AS total_reviews
FROM books b
JOIN reviews r
ON b.book_id = r.book_id
GROUP BY b.book_id, b.title
ORDER BY total_reviews DESC LIMIT 1;

-- Tier 5 — Stretch Challeng --

-- Q26
SELECT b.title, SUM(oi.quantity) AS total_copies
FROM books b
JOIN order_items oi
ON b.book_id = oi.book_id
GROUP BY b.book_id, b.title
ORDER BY total_copies DESC
LIMIT 1;

-- Q27
SELECT g.name, SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM genres g
JOIN books b
ON g.genre_id = b.genre_id
JOIN order_items oi
ON b.book_id = oi.book_id
GROUP BY g.genre_id, g.name
ORDER BY total_revenue DESC;

-- Q28
SELECT CONCAT(c.first_name,' ',c.last_name) AS customer_name, SUM(oi.quantity * oi.unit_price) AS total_spent
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_spent DESC;

-- Q29
SELECT CONCAT(a.first_name,' ',a.last_name) AS author_name, ROUND(AVG(r.rating),2) AS average_rating
FROM authors a
JOIN books b
ON a.author_id = b.author_id
JOIN reviews r
ON b.book_id = r.book_id
GROUP BY a.author_id, a.first_name, a.last_name
ORDER BY average_rating DESC
LIMIT 1;

-- Q30
SELECT g.name, b.title, b.price
FROM genres g
JOIN books b
ON g.genre_id = b.genre_id
WHERE b.price =
(
   SELECT MAX(b2.price)
   FROM books b2
   WHERE b2.genre_id = g.genre_id
);
