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
SELECT o.order_date, o.order_date,
CONCAT(c.first_name, ' ', c.last_name) AS customer_name 
FROM orders o
JOIN customers c 
ON o.customer_id = c.customer_id;


