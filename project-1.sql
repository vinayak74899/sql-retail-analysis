CREATE DATABASE ecommerce_project ;
use ecommerce_project ;


CREATE TABLE categories (
category_id INT PRIMARY KEY,
category_name VARCHAR(50)

);

INSERT INTO categories VALUES
(1, 'Electronics'),
(2, 'Fashion'),
(3, 'Home Appliances'),
(4, 'Books'),
(5, 'Sports');

CREATE TABLE products (
  product_id INT PRIMARY KEY,
  product_name VARCHAR(100),
  category_id INT,
  price DECIMAL(10,2),
  rating DECIMAL(2,1),
  FOREIGN KEY (category_id) REFERENCES categories(category_id)
);
INSERT INTO products VALUES
(101, 'Smartphone A10', 1, 15000, 4.4),
(102, 'Laptop Z5', 1, 55000, 4.6),
(103, 'T-shirt Premium', 2, 799, 4.1),
(104, 'Washing Machine 7kg', 3, 23000, 4.3),
(105, 'Fiction Novel X', 4, 399, 4.5),
(106, 'Badminton Racket Pro', 5, 1299, 4.2),
(107, 'Bluetooth Speaker Mini', 1, 2499, 4.3),
(108, 'Jeans Slim Fit', 2, 1199, 4.0),
(109, 'Microwave Oven 20L', 3, 8999, 4.4),
(110, 'Cricket Bat Super', 5, 2400, 4.1);

# 1. show all products 
SELECT * FROM PRODUCTS;
#2. Show only Electronics items
SELECT product_name , price from products 
where category_id = "1";

# 3. Products priced below 1000
SELECT product_name , price from products 
where price  <  "1000";
# 4.Sort by rating (highest first)
SELECT product_name ,rating from products 
order by rating DESC;

# Highest priced product .
select total(price) from products ;
select product_name ,price from products 
order by price desc 
limit 1;

# 2. Count products per category.
select * from categories ;
select * from products ;
select c.category_name , count(*) as products_count from products  p
 join categories  c on p.category_id = c.category_id group by c.category_name ;

# 3. Average price by category.
select c.category_name , avg(price) as Avg_price  from products  p
 join categories  c on p.category_id = c.category_id group by category_name   ;

#4. Highest-rated product per category.
select p.product_name,c.category_name , p.rating from products p
join categories c on p.category_id = c.category_id order by c. category_name ;
