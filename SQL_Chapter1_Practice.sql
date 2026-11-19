----------11 oct 26-------

SELECT * FROM production.products;


SELECT product_name, list_price
FROM production.products;

SELECT
list_price,
list_price * 0.8 AS discounted_price 
FROM production.products;

SELECT
list_price AS Price,
product_name AS Products
FROM production.products;

SELECT list_price AS [Retail Price],
product_name AS [Product Name]
FROM production.products;

SELECT DISTINCT category_id FROM production.products;

SELECT 
list_price FROM 
production.products
ORDER BY list_price DESC;

SELECT 
product_name,
model_year,
list_price
FROM production.products
ORDER BY model_year ASC, list_price DESC;

SELECT 
list_price 
FROM production.products
WHERE list_price >1000;
---------------my--------------
SELECT 
list_price 
FROM production.products
WHERE list_price >1000                          
ORDER BY list_price ASC;

SELECT 
DISTINCT list_price 
FROM production.products
WHERE list_price >1000
ORDER BY list_price ASC;
---------------my--------------

SELECT 
list_price 
FROM production.products
WHERE list_price >=2899.99;

SELECT 
list_price 
FROM production.products
WHERE list_price <=1000
ORDER BY list_price DESC;

SELECT 
list_price 
FROM production.products
WHERE list_price = 999.99
ORDER BY list_price DESC;

SELECT
model_year,
list_price 
FROM production.products
WHERE list_price >= 999.99
AND model_year = 2018

SELECT
model_year,
list_price 
FROM production.products
WHERE list_price <= 999.99
AND model_year = 2018
ORDER BY list_price DESC;

SELECT
model_year,
list_price 
FROM production.products
WHERE list_price >= 999.99
AND model_year = 2018
ORDER BY list_price DESC;

SELECT
model_year,
list_price 
FROM production.products
WHERE list_price = 999.99
AND model_year = 2018

SELECT
model_year,
list_price 
FROM production.products
WHERE list_price <> 999.99
AND model_year = 2018
ORDER BY list_price DESC;

SELECT
model_year,
list_price 
FROM production.products
WHERE list_price <> 999.99
AND model_year = 2018
ORDER BY list_price ASC;

------13 oct 2026

SELECT
product_name,
model_year,
list_price
FROM production.products
WHERE model_year = 2018
OR list_price > 2000;

SELECT 
product_name,
model_year,
list_price
FROM production.products
WHERE model_year = 2018
AND (list_price < 500 OR list_price > 2000);

SELECT 
product_name,
list_price
FROM production.products
WHERE list_price BETWEEN 500 AND 2000;

SELECT 
product_name,
list_price
FROM production.products
WHERE list_price BETWEEN 500 AND 2000
ORDER BY list_price ASC;
--------------------------------------------------------
SELECT DISTINCT
list_price AS PRICE,
brand_id AS BRAND,
category_id AS CATEGORY,
model_year AS YEAR
FROM production.products
WHERE list_price NOT BETWEEN 1000 AND 20000 
AND list_price < 500 AND list_price > 200
AND (model_year = 2016 OR model_year = 2018)
AND brand_id BETWEEN 1 AND 3 
AND category_id BETWEEN 2 AND 4
ORDER BY 
list_price ASC,
category_id DESC;
--------------------------------------------------------

SELECT
product_name,
list_price,
list_price * 0.9 AS Discounted_price,
category_id,
brand_id
FROM production.products;

SELECT
product_name,
list_price,
list_price * 0.2 AS [Discounted Amount],
list_price * 0.8 AS [Final Amount]
FROM production.products;

SELECT 
product_name,
list_price,
list_price * 0.2 AS [Discounted Amount],
list_price - (list_price * 0.2) AS [FInal Price]
FROM production .products;


SELECT 
product_name,
model_year,
list_price
FROM production.products
WHERE model_year IN (2019,2020,2018,2016)
ORDER BY model_year ASC;

SELECT 
product_name,
model_year,
list_price
FROM production.products
WHERE model_year NOT IN (2019,2020,2018,2016)
ORDER BY model_year ASC;

SELECT 
product_name,
list_price
FROM production.products
WHERE product_name LIKE '%Trek%'
ORDER BY list_price ASC;

SELECT 
product_name,
list_price
FROM production.products
WHERE product_name LIKE '%B_ke%'

SELECT 
product_name,
list_price
FROM production.products
WHERE product_name LIKE 'Trek_%'

SELECT 
product_name,
list_price
FROM production.products
WHERE product_name LIKE 'Trek_%'
ORDER BY product_name ASC;

SELECT 
product_name,
list_price
FROM production.products
WHERE product_name LIKE 'Trek_%'
ORDER BY product_name DESC;

SELECT
    product_name,
    list_price
FROM production.products
WHERE product_name NOT LIKE '%Trek%'
ORDER BY product_name ASC;

SELECT 
first_name,
last_name,
phone
FROM sales.customers
WHERE phone is NULL;

SELECT 
first_name,
last_name,
phone
FROM sales.customers
WHERE phone is NOT NULL
ORDER BY phone ASC;

SELECT 
first_name,
last_name,
state,
phone 
FROM sales.customers
WHERE phone is NULL
AND state = 'NY';


SELECT 
first_name,
last_name,
state,
phone 
FROM sales.customers
WHERE phone is NOT NULL
AND state = 'NY';


SELECT 
first_name,
last_name,
state,
phone 
FROM sales.customers
WHERE phone is NOT NULL
AND state = 'NY'
ORDER BY phone ASC;

SELECT 
first_name,
last_name,
state,
phone
FROM sales.customers
WHERE state = 'NY'
AND phone is NOT NULL
ORDER BY last_name DESC;
                                        --------------------HERE I WILL DO JOINS LATER-------------------
CREATE VIEW dbo.ExpensiveProducts
AS
SELECT
    product_name,
    list_price
FROM production.products
WHERE list_price > 1000;

SELECT *
FROM dbo.ExpensiveProducts;

SELECT
    product_name,
    list_price
FROM dbo.ExpensiveProducts;

ALTER VIEW dbo.ExpensiveProducts
AS
SELECT
    product_name,
    list_price,
    model_year
FROM production.products
WHERE list_price > 2000;

DROP VIEW dbo.ExpensiveProducts;

CREATE VIEW dbo.ProductBrands
AS
SELECT
    p.product_name,
    b.brand_name,
    p.list_price
FROM production.products AS p
INNER JOIN production.brands AS b
    ON p.brand_id = b.brand_id;

SELECT *
FROM dbo.ProductBrands;

SELECT
AVG(list_price) AS avg_price,
MIN(list_price) AS cheapest,
MAX(list_price) AS priciest,
SUM(list_price) AS catalog_value
FROM production.products;

SELECT
category_id,
COUNT(*) AS product_count,
AVG(list_price) AS avg_price
FROM production.products
GROUP BY category_id;

SELECT 
c.category_name,
p.product_name,
p.model_year,
p.list_price
FROM production.products AS p
RIGHT JOIN production.categories AS c
ON p.category_id = c.category_id;

SELECT COUNT (*) list_price 
FROM 
production.products

SELECT 
p.product_name,
s.store_id
FROM
production.products AS p
RIGHT JOIN production.stocks AS s
ON
p.product_id = s.product_id
WHERE store_id = 1

SELECT
category_id,
brand_id,
COUNT(*) AS product_count
FROM production.products
GROUP BY category_id, brand_id
ORDER BY category_id, product_count DESC;

SELECT
COUNT(*) AS product_count
FROM production.products

SELECT TOP 10
    p.product_id,
    p.product_name,
    b.brand_id,
    brand_name
FROM production.products AS p
INNER JOIN production.brands AS b
ON b.brand_id = p.brand_id

SELECT TOP 10
    product_id,
    product_name,
    brand_id
FROM production.products;

SELECT *
FROM production.brands;

SELECT 
o.order_id,
c.first_name,
c.last_name,
o.order_date
FROM sales.customers AS c
INNER JOIN sales.orders AS o
on o.customer_id = c.customer_id

SELECT
c.customer_id,
c.first_name,
c.last_name,
o.order_id,
o.order_date
FROM sales.customers AS c
LEFT JOIN sales.orders AS o
ON c.customer_id = o.customer_id;

SELECT
c.first_name,
c.last_name,
o.order_id,
o.order_date
FROM sales.customers AS c
RIGHT JOIN sales.orders AS o
ON c.customer_id = o.customer_id;

SELECT
    c.customer_id,
    c.first_name,
    o.order_id,
    o.order_date
FROM sales.customers AS c
FULL OUTER JOIN sales.orders AS o
    ON c.customer_id = o.customer_id;

    SELECT
    e.first_name AS Employee,
    m.first_name AS Manager
FROM sales.staffs AS e
LEFT JOIN sales.staffs AS m
    ON e.manager_id = m.staff_id;

SELECT 
COUNT (product_id),

product_name,
brand_id,
category_id
FROM 
production.products 
GROUP BY
product_name,
brand_id,
category_id,
product_id 
ORDER BY product_name DESC

SELECT 
first_name,
last_name,
phone,
email
FROM 
sales.staffs
WHERE

----------------Hello--------------------

SELECT 
product_name,
list_price
FROM
production.products
WHERE
list_price BETWEEN 1000 AND 2000;

SELECT 
product_name,
list_price,
list_price / 1000 AS price_in_thousand
FROM production.products;

SELECT 
DISTINCT state
FROM 
sales.customers;

SELECT 
product_name,
list_price
FROM
production.products;

SELECT 
product_name,
list_price
FROM 
production.products
ORDER BY list_price ASC
OFFSET 0 ROWS
FETCH NEXT 5 ROWS ONLY;

SELECT 
product_name,
list_price
FROM
production.products
WHERE 
list_price BETWEEN 500 AND  1500
ORDER BY list_price ASC;

SELECT 
product_name, 
list_price,
category_id
FROM 
production.products
WHERE 
category_id IN (1 , 6)
ORDER BY category_id ASC;

SELECT 
product_name, 
list_price,
category_id
FROM 
production.products
WHERE 
category_id BETWEEN 1 AND 6
ORDER BY category_id ASC;

SELECT 
product_name, 
list_price,
category_id
FROM 
production.products
WHERE 
category_id IN (1 , 6)
AND
list_price < 1000
ORDER BY category_id ASC;

SELECT 
first_name,
last_name,
email
FROM    
sales.customers
WHERE
email LIKE '%.com'

SELECT 
first_name,
last_name,
phone
FROM
sales.customers
WHERE 
phone IS NULL

SELECT 
p.product_name,
b.brand_name
FROM
production.products AS p INNER JOIN
production.brands AS b
ON p.brand_id=b.brand_id;

SELECT 
st.store_name,
st.store_id,
s.staff_id
FROM
sales.stores AS st LEFT JOIN 
sales.staffs AS s ON st.store_id = s.store_id
WHERE s.staff_id IS NULL;




