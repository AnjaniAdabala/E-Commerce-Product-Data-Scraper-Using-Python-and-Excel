CREATE DATABASE ecommerce_scraper;
USE ecommerce_scraper;
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(255),
    price VARCHAR(50),
    rating VARCHAR(50),
    availability VARCHAR(100),
    product_url TEXT
);
SELECT * FROM products;
SELECT COUNT(*) AS total_products
FROM products;
SELECT rating, COUNT(*) AS total_books
FROM products
GROUP BY rating;
SELECT availability, COUNT(*) AS total_products
FROM products
GROUP BY availability;
SELECT product_name, price, availability
FROM products
WHERE rating = 'Five';
SELECT
product_name,
CAST(
REPLACE(REPLACE(price,'Â£',''),'£','')
AS DECIMAL(10,2)
) AS clean_price,
rating,
availability
FROM products
ORDER BY clean_price DESC;
SELECT 
    product_name,
CAST(
REPLACE(REPLACE(price,'Â£',''),'£','')
AS DECIMAL(10,2)) AS clean_price,
rating
FROM products
ORDER BY clean_price ASC;
SELECT 
ROUND(
AVG(
CAST(
REPLACE(REPLACE(price,'Â£',''),'£','')
AS DECIMAL(10,2)
)
),2
) AS average_price
FROM products;