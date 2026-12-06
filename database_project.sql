/* Customersجدول ال */
CREATE TABLE Customers (
customer_id INT PRIMARY KEY,
name VARCHAR(100) NOT NULL,
email VARCHAR(150) UNIQUE NOT NULL,
password_hash VARCHAR(255) NOT NULL,
created_at DATE
);
/* بياناته */
INSERT INTO Customers VALUES (1, 'Sara Ahmed', 'sara@example.com', 'DEMO_HASH_001', DATE '2026-11-01');
INSERT INTO Customers VALUES (2, 'Nora Ali', 'nora@example.com', 'DEMO_HASH_002', DATE '2026-11-02');
INSERT INTO Customers VALUES (3, 'Maha Khalid', 'maha@example.com', 'DEMO_HASH_003', DATE '2026-11-03');
INSERT INTO Customers VALUES (4, 'Lama Saad', 'lama@example.com', 'DEMO_HASH_004', DATE '2026-11-04');
INSERT INTO Customers VALUES (5, 'Reem Omar', 'reem@example.com', 'DEMO_HASH_005', DATE '2026-11-05');
INSERT INTO Customers VALUES (6, 'Huda Ali', 'huda@email.com', 'hash6', DATE '2026-12-02');
INSERT INTO Customers VALUES (7, 'Nada Ahmed', 'nada@email.com', 'hash7', DATE '2026-12-02');
COMMIT;
SELECT * FROM Customers;

/* categoriesجدول ال */
CREATE TABLE categories (
category_id INT PRIMARY KEY,
category_name VARCHAR(80) NOT NULL
);
/* بياناته */
INSERT INTO categories VALUES (1, 'Beauty and Care');
INSERT INTO categories VALUES (2, 'Furniture');
INSERT INTO categories VALUES (3, 'Electronics');
INSERT INTO categories VALUES (4, 'Clothing');
INSERT INTO categories VALUES (5, 'Books');
INSERT INTO Categories VALUES (6, 'Sports');
INSERT INTO Categories VALUES (7, 'Home Appliances');
COMMIT;
SELECT * FROM Categories;

/* Productsجدول ال */
CREATE TABLE Products (
product_id INT PRIMARY KEY,
name VARCHAR2(150) NOT NULL,
price NUMBER(10,2) NOT NULL CHECK (price >= 0),
quantity_in_stock INT NOT NULL CHECK (quantity_in_stock >= 0),
category_id INT,
CONSTRAINT fk_product_category FOREIGN KEY (category_id) 
REFERENCES categories(category_id) 
ON DELETE SET NULL
);
/* بياناته */
INSERT INTO Products VALUES (1, 'Laptop Dell Inspiron', 2500.00, 15, 3);
INSERT INTO Products VALUES (2, 'Wireless Mouse', 75.50, 50, 3);
INSERT INTO Products VALUES (3, 'Office Desk Chair', 450.00, 10, 2);
INSERT INTO Products VALUES (4, 'Bluetooth Headphones', 199.99, 30, 3);
INSERT INTO Products VALUES (5, 'Skincare Serum', 85.00, 25, 1);
INSERT INTO Products VALUES (6, 'USB-C Cable', 29.90, 40, 3);
INSERT INTO Products VALUES (7, 'Database Systems Book', 120.00, 20, 5);
INSERT INTO Products VALUES (9, 'Cotton T-Shirt', 65.00, 40, 4);
COMMIT;
SELECT * FROM Products;

/* Ordersجدول ال */
CREATE TABLE Orders (
order_id INT PRIMARY KEY,
customer_id INT NOT NULL,
product_id INT NOT NULL,
quantity INT NOT NULL CHECK (quantity > 0),
order_date DATE NOT NULL,
FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
FOREIGN KEY (product_id) REFERENCES Products(product_id)
);
/* بياناته */
INSERT INTO Orders VALUES (1, 1, 1, 1, DATE '2026-11-14');
INSERT INTO Orders VALUES (2, 1, 2, 2, DATE '2026-11-06');
INSERT INTO Orders VALUES (3, 2, 2, 3, DATE '2026-11-08');
INSERT INTO Orders VALUES (4, 3, 4, 1, DATE '2026-11-10');
INSERT INTO Orders VALUES (5, 4, 5, 2, DATE '2026-11-12');
INSERT INTO Orders VALUES (6, 5, 3, 1, DATE '2026-11-13');
INSERT INTO Orders VALUES (7, 2, 3, 2, DATE '2026-11-18');
COMMIT;
SELECT * FROM Orders;

/* Shipments جدول ال */
CREATE TABLE Shipments (
shipment_id INT PRIMARY KEY,
order_id INT NOT NULL,
address VARCHAR2(255) NOT NULL,
shipped_date DATE,
status VARCHAR2(30) DEFAULT 'Pending' NOT NULL CHECK (
status IN ('Pending', 'Shipped', 'In Transit', 'Delivered')
),
CONSTRAINT fk_shipment_order FOREIGN KEY (order_id)
REFERENCES Orders(order_id)
);

/* بياناته */
INSERT INTO Shipments VALUES (1, 1, 'Al Nakheel District, Riyadh', NULL, 'Pending');
INSERT INTO Shipments VALUES (2, 2, 'Al Rawdah District, Jeddah', DATE '2026-11-07', 'Delivered');
INSERT INTO Shipments VALUES (3, 3, 'Al Safra District, Buraydah', DATE '2026-11-09', 'Delivered');
INSERT INTO Shipments VALUES (4, 4, 'Al Olaya District, Al Khobar', DATE '2026-11-11', 'In Transit');
INSERT INTO Shipments VALUES (5, 5, 'Al Narjis District, Riyadh', DATE '2026-11-13', 'Shipped');
INSERT INTO Shipments VALUES (6, 6, 'Al Malaz District, Riyadh',DATE '2026-11-15', 'Shipped');
INSERT INTO Shipments VALUES (7, 3, 'Al Yasmin District, Riyadh',DATE '2026-11-16', 'In Transit');
COMMIT;
SELECT * FROM Shipments;

/* جدول ال Shopping cart */
CREATE TABLE Shopping_Cart (
customer_id INT NOT NULL,
product_id INT NOT NULL,
quantity INT NOT NULL CHECK (quantity > 0),
added_at DATE NOT NULL,
CONSTRAINT pk_cart PRIMARY KEY (customer_id, product_id),
CONSTRAINT fk_cart_customer FOREIGN KEY (customer_id)
REFERENCES Customers(customer_id) ON DELETE CASCADE,
CONSTRAINT fk_cart_product FOREIGN KEY (product_id)
REFERENCES Products(product_id) ON DELETE CASCADE
);

/*بياناته */
INSERT INTO Shopping_Cart VALUES (1, 1, 1, DATE '2026-11-13');
INSERT INTO Shopping_Cart VALUES (1, 2, 2, DATE '2026-11-14');
INSERT INTO Shopping_Cart VALUES (2, 4, 1, DATE '2026-11-15');
INSERT INTO Shopping_Cart VALUES (3, 5, 3, DATE '2026-11-16');
INSERT INTO Shopping_Cart VALUES (4, 3, 1, DATE '2026-11-17');
INSERT INTO Shopping_Cart VALUES (2, 1, 1, DATE '2026-11-18');
INSERT INTO Shopping_Cart VALUES (3, 2, 2, DATE '2026-11-19');
INSERT INTO Shopping_Cart VALUES (5, 4, 1, DATE '2026-11-20');    
COMMIT;
SELECT * FROM Shopping_Cart;

/* جدول الPayments */
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    amount NUMBER(10,2) NOT NULL CHECK (amount > 0),
    payment_method VARCHAR(30) NOT NULL CHECK (
        payment_method IN ('Apple Pay', 'Credit Card', 'Cash')
    ),
    payment_status VARCHAR(20) DEFAULT 'Pending' NOT NULL CHECK (
        payment_status IN ('Paid', 'Pending', 'Failed', 'Refunded')
    ),
    payment_date DATE,
    transaction_ref VARCHAR(40) NOT NULL UNIQUE,
    CONSTRAINT fk_payment_order FOREIGN KEY (order_id)
        REFERENCES Orders(order_id)
);

/*بياناته */
INSERT INTO Payments VALUES (101, 1, 1000.00, 'Credit Card', 'Paid', DATE '2026-11-14', 'T001');
INSERT INTO Payments VALUES (102, 1, 1500.00, 'Credit Card', 'Pending', NULL, 'T002');
INSERT INTO Payments VALUES (103, 2, 151.00, 'Apple Pay', 'Paid', DATE '2026-11-06', 'T003');
INSERT INTO Payments VALUES (104, 3, 226.50, 'Apple Pay', 'Paid', DATE '2026-11-08', 'T004');
INSERT INTO Payments VALUES (105, 4, 199.99, 'Credit Card', 'Paid', DATE '2026-11-10', 'T005');
INSERT INTO Payments VALUES (106, 5, 170.00, 'Cash', 'Pending', NULL, 'T006');
INSERT INTO Payments VALUES (107, 6, 450.00, 'Cash', 'Failed', DATE '2026-11-13', 'T007');
COMMIT;
SELECT * FROM Payments;

/* الكويريز، حاليا 20 فقط */
--Q1. Find the customers who have placed more than one order using GROUP BY + HAVING
Select c.customer_id , c.name , count(o.order_id)  total_orders
From Customers  c JOIN Orders  o on c.customer_id = o.customer_id
Group by  c.customer_id, c.name
Having  count(o.order_id) > 1;

--Q2. Find the products that have never been ordered by any customer using  NOT EXISTS
Select p.product_id, p.name
From Products p
where NOT EXISTS (
    Select *
    From Orders o
    Where o.product_id = p.product_id
);

--Q3. Find the customers who have purchased products from the Electronics category
Using EXISTS + JOIN

Select c.customer_id , c.name
From Customers  c Where  EXISTS (
    Select *
    From Orders  o
    JOIN Products  p ON o.product_id = p.product_id
    JOIN Categories   cat ON p.category_id = cat.category_id
    Where  o.customer_id = c.customer_id
    and cat.category_name = 'Electronics'
);

--Q4. Find the most expensive product in each category using Correlated Subquery.

Select p1.name, p1.price, p1.category_id 
From Products  p1 
Where p1.price=(
Select MAX(p2.price)
From Products  p2 
Where p2.category_id = p1.category_id
);

--Q5. Find the customers who placed orders after November 10, 2026 using join and DATE con
Select c.name, o.order_id, o.order_date
From Customers  c
JOIN Orders  o ON c.customer_id = o.customer_id
Where o.order_date > DATE '2026-11-10';

--Q6. Find the products that have been ordered by at least two different customers Using JOIN + GROUP BY + HAVING.

Select p.product_id, p.name,
       Count(DISTINCT o.customer_id) AS total_customers
From Products  p
JOIN Orders  o ON p.product_id = o.product_id
Group by  p.product_id, p.name
Having Count(DISTINCT o.customer_id) >= 2;

---Q7Find customers who have products in their shopping cart but have not ordered them Using LEFT OUTER JOIN + IS NULL

Select DISTINCT c.customer_id, c.name
From Customers c
JOIN Shopping_Cart  sh
ON c.customer_id = sh.customer_id
LEFT OUTER JOIN Orders  o
ON sh.customer_id = o.customer_id
AND sh.product_id = o.product_id
WHERE o.order_id IS NULL;

--Q8 Find customers whose shopping cart contains more than one product Using JOIN + GROUP BY + HAVING

Select c.customer_id, c.name
       Count(sh.product_id) AS total_products
From Customers c
LEFT OUTER JOIN Shopping_Cart  sh
ON c.customer_id = sh.customer_id
Group by c.customer_id, c.name
Having count(sh.product_id) > 1 ;

--Q9 Find the shopping cart items of customers who have pending shipments Using JOIN + Subquery

Select sh.customer_id, sh.product_id, sh.quantity
From Shopping_Cart  sh
Where  sh.customer_id IN(
    Select o.customer_id
    From Orders   o
    JOIN Shipments  s
    ON o.order_id = s.order_id
 '); Where s.status = 'Pending
  
--Q10Find products that are not added to any shopping cart using LEFT OUTER JOIN + IS NULL

Select  p.product_id, p.name, p.price
From Products   p
LEFT OUTER JOIN Shopping_Cart  sh
ON p.product_id = sh.product_id
Where sh.product_id IS NULL;

-- 11 عرض العملاء الذين يتجاوز إجمالي إنفاقهم 500 ريال
SELECT
    c.customer_id,
    c.name AS customer_name,
    COUNT(o.order_id) AS total_orders,
    SUM(o.quantity * p.price) AS total_spent
FROM Customers c
INNER JOIN Orders o ON c.customer_id = o.customer_id
INNER JOIN Products p ON o.product_id = p.product_id
GROUP BY c.customer_id, c.name
HAVING SUM(o.quantity * p.price) > 500
ORDER BY SUM(o.quantity * p.price) DESC;

--عرض فئات المنتجات التي لا تحتوي على أي منتجات حاليا12

SELECT
    cat.category_id,
    cat.category_name
FROM Categories cat
LEFT OUTER JOIN Products p ON cat.category_id = p.category_id
WHERE p.product_id IS NULL;

 --13عرض المنتجات التي سعرها أعلى من متوسط أسعار جميع المنتجات
SELECT
    p.product_id,
    p.name AS product_name,
    cat.category_name,
    p.price
FROM Products p
INNER JOIN Categories cat ON p.category_id = cat.category_id
WHERE p.price > (SELECT AVG(price) FROM Products)
ORDER BY p.price DESC;

--14عرض الطلبات التي لم يتم تسجيل شحنة لها بعد
SELECT
    o.order_id,
    c.name AS customer_name,
    p.name AS product_name,
    o.quantity,
    o.order_date
FROM Orders o
INNER JOIN Customers c ON o.customer_id = c.customer_id
INNER JOIN Products p ON o.product_id = p.product_id
WHERE NOT EXISTS (
    SELECT *
    FROM Shipments s
    WHERE s.order_id = o.order_id
);

-- 15 عرض المنتجات ذات المخزون المنخفض (15 أو أقل) أو التي طُلبت بكمية 2 فأكثر
SELECT
    p.product_id,
    p.name AS product_name,
    p.quantity_in_stock
FROM Products p
WHERE p.quantity_in_stock <= 15
UNION
SELECT
    p.product_id,
    p.name AS product_name,
    p.quantity_in_stock
FROM Products p
INNER JOIN Orders o ON p.product_id = o.product_id
WHERE o.quantity >= 2;

--16 Find customers who do not have a shopping cart.

SELECT customer_id, name
FROM Customers
WHERE customer_id NOT IN (
    SELECT customer_id
    FROM Shopping_Cart
);

--17 Count shipments for each status.
SELECT status, COUNT(*)
FROM Shipments
GROUP BY status;

--18 Show the total quantity of each product in shopping carts.
SELECT product_id, SUM(quantity)
FROM Shopping_Cart
GROUP BY product_id;

--19 Show the total price of each order.
SELECT o.order_id, o.quantity * p.price AS total_price
FROM Orders o
JOIN Products p ON o.product_id = p.product_id;

--20 Find customers registered after November 2, 2026.
SELECT name, created_at
FROM Customers
WHERE created_at > DATE '2026-11-02';

/* Triggers : كاملة */
-- Prevent inserting a customer with an invalid ID.
CREATE OR REPLACE TRIGGER trg_customer_id
BEFORE INSERT ON Customers
FOR EACH ROW
BEGIN
    IF :NEW.customer_id <= 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Invalid customer ID');
    END IF;
END;

-- خصم الكمية من المخزون عند إضافة طلب جديد
CREATE OR REPLACE TRIGGER trg_deduct_stock
AFTER INSERT ON Orders
FOR EACH ROW
BEGIN
    UPDATE Products
    SET quantity_in_stock = quantity_in_stock - :NEW.quantity
    WHERE product_id = :NEW.product_id;
END;


--استرجاع الكمية إلى المخزون عند حذف أو إلغاء طلب 
CREATE OR REPLACE TRIGGER trg_restore_stock
AFTER DELETE ON Orders
FOR EACH ROW
BEGIN
    UPDATE Products
    SET quantity_in_stock = quantity_in_stock + :OLD.quantity
    WHERE product_id = :OLD.product_id;
END;


/*View 1*/
-- display details of the products currently in customers' shopping carts
CREATE VIEW Customer_Cart_Details AS
SELECT
    c.customer_id,
    c.name,
    p.product_id,
    p.name AS product_name,
    sh.quantity,
    p.quantity_in_stock,
    sh.added_at
FROM Shopping_Cart sh
JOIN Customers c ON sh.customer_id = c.customer_id
JOIN Products p ON sh.product_id = p.product_id;

/*View 2*/
-- Display a summary that provides a comprehensive overview of each customer's activity.
CREATE VIEW Customer_Activity_Summary AS
SELECT
    c.customer_id,
    c.name,
    c.email,
    c.created_at,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT sh.product_id) AS cart_items_count
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
LEFT JOIN Shopping_Cart sh ON c.customer_id = sh.customer_id
GROUP BY c.customer_id, c.name, c.email, c.created_at;

/*View 3*/
-- Display product details along with category name and stock status
CREATE OR REPLACE VIEW Product_Catalog_Details AS
SELECT 
    p.product_id,
    p.name AS product_name,
    p.price,
    p.quantity_in_stock,
    c.category_name,
    CASE 
        WHEN p.quantity_in_stock = 0 THEN 'Out of Stock'
        WHEN p.quantity_in_stock <= 15 THEN 'Low Stock'
        ELSE 'In Stock'
    END AS stock_status
FROM Products p
LEFT JOIN categories c ON p.category_id = c.category_id;

/*View 4*/
-- Summarize total products and total inventory value per category
CREATE OR REPLACE VIEW Category_Inventory_Summary AS
SELECT 
    c.category_id,
    c.category_name,
    COUNT(p.product_id) AS total_products,
    SUM(p.quantity_in_stock) AS total_units_in_stock,
    SUM(p.price * p.quantity_in_stock) AS total_inventory_value
FROM categories c
LEFT JOIN Products p ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name;

/* 1 التعديلات*/
Query 1 — INNER JOIN + Subquery
Write an SQL query to display customer names, product names, and quantities for orders placed by customers who have made more than one order.
SELECT
    c.name AS customer_name,
    p.name AS product_name,
    o.quantity
FROM Customers c
INNER JOIN Orders o
    ON c.customer_id = o.customer_id
INNER JOIN Products p
    ON o.product_id = p.product_id
WHERE c.customer_id IN (
    SELECT customer_id
    FROM Orders
    GROUP BY customer_id
    HAVING COUNT(*) > 1
)
ORDER BY c.customer_id;
Query 2 — LEFT JOIN + GROUP BY
Write an SQL query to display all customers and the total number of orders placed by each customer, including customers who have not placed any orders.
SELECT
    c.customer_id,
    c.name AS customer_name,
    COUNT(o.order_id) AS total_orders
FROM Customers c
LEFT JOIN Orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
ORDER BY c.customer_id;
Query 3 — RIGHT JOIN + Subquery
Write an SQL query using RIGHT JOIN and a subquery to display all products with a price greater than the average product price, including their order details if available.
SELECT
    p.product_id,
    p.name AS product_name,
    p.price,
    o.order_id,
    o.quantity
FROM Orders o
RIGHT JOIN Products p
    ON o.product_id = p.product_id
WHERE p.price > (
    SELECT AVG(price)
    FROM Products
)
ORDER BY p.product_id;
Query 4 — FULL OUTER JOIN
Write an SQL query to display all customers and their shopping cart information, including customers who have no items in their shopping carts.
SELECT
    c.customer_id,
    c.name AS customer_name,
    sc.product_id,
    sc.quantity
FROM Customers c
FULL OUTER JOIN Shopping_Cart sc
    ON c.customer_id = sc.customer_id
ORDER BY c.customer_id;
Query 5 — INNER JOIN + GROUP BY + HAVING
Question: Write an SQL query to display products that have been ordered more than once, showing the number of orders and the total quantity sold.
SELECT
    p.product_id,
    p.name AS product_name,
    COUNT(o.order_id) AS total_orders,
    SUM(o.quantity) AS total_quantity
FROM Products p
INNER JOIN Orders o
    ON p.product_id = o.product_id
GROUP BY p.product_id, p.name
HAVING COUNT(o.order_id) > 1
ORDER BY total_orders DESC;

/* 2 التعديلات*/
--VIWE 1 update تعديل كمية النتج في سلة العميل 
UPDATE Customer_Cart_Details
SET quantity = 3
WHERE customer_id = 1
AND product_id = 1;




--VIWE 1 delete حذف منتج من سلة العميل
DELETE FROM Customer_Cart_Details
WHERE customer_id = 1
AND product_id = 2;


--VIWE 2 update تعديل اسم العميل WITH TRIGGER 
CREATE OR REPLACE TRIGGER trg_update_customer_activity
INSTEAD OF UPDATE ON Customer_Activity_Summary
FOR EACH ROW
BEGIN
    UPDATE Customers
    SET name = :NEW.name
    WHERE customer_id = :OLD.customer_id;
END;


UPDATE Customer_Activity_Summary
SET name = 'Sara Mohammed'
WHERE customer_id = 1;

--VIWE 2 delete حذف عميل باستخدام trigger
CREATE OR REPLACE TRIGGER trg_delete_customer_activity
INSTEAD OF DELETE ON Customer_Activity_Summary
FOR EACH ROW
BEGIN
    DELETE FROM Customers
    WHERE customer_id = :OLD.customer_id;
END;

DELETE FROM Customer_Activity_Summary
WHERE customer_id = 7;



--VIWE 3 update تعديل سعر منتج
UPDATE Product_Catalog_Details
SET price = 2800
WHERE product_id = 1;

--VIWE 3 delete حذف منتج 
DELETE FROM Product_Catalog_Details
WHERE product_id = 7;


--VIWE 4 with trigger  update تعديل اسم فئة
CREATE OR REPLACE TRIGGER trg_update_category_summary
INSTEAD OF UPDATE ON Category_Inventory_Summary
FOR EACH ROW
BEGIN
    UPDATE Categories
    SET category_name = :NEW.category_name
    WHERE category_id = :OLD.category_id;
END;

UPDATE Category_Inventory_Summary
SET category_name = 'Technology'
WHERE category_id = 3;

/* 3 التعديلات*/
--Add a new product to the inventory.                                                                                        
INSERT INTO Products
VALUES (
8, 'Football', 90.00, 30,
(SELECT category_id
FROM Categories
WHERE category_name = 'Sports')
);
COMMIT; 
--2. Retrieve the total sales for a specific product.                                                                                                           
SELECT name, price *
(SELECT SUM(quantity)
FROM Orders
WHERE product_id = 2) AS total_sales
FROM Products
WHERE product_id = 2;       
--3. Find the most popular product (highest quantity sold).                                                                                                            
SELECT product_id, name
FROM Products
WHERE product_id IN (
SELECT product_id
FROM Orders
GROUP BY product_id
HAVING SUM(quantity) >= ALL (
SELECT SUM(quantity)
FROM Orders
GROUP BY product_id
));
--4. List all customers who made a purchase in the last month.                                                         
SELECT customer_id, name
FROM Customers
WHERE customer_id IN (
SELECT customer_id
FROM Orders
WHERE order_date BETWEEN DATE '2026-11-01'
AND DATE '2026-11-30');
--5. Update the quantity in stock for a specific product.                                                                   
UPDATE Products
SET quantity_in_stock = 25
WHERE product_id = (
SELECT product_id
FROM Products
WHERE name = 'Laptop Dell Inspiron'
);
COMMIT;

/* 4 التعديلات*/
-- Q21 Count customers who have placed more than one order, grouped by registration year/month
SELECT TO_CHAR(c.created_at, 'YYYY-MM') AS Registration_Month,
       COUNT(DISTINCT c.customer_id) AS Active_Customers_Count
FROM Customers c
WHERE c.customer_id IN (
    SELECT o.customer_id
    FROM Orders o
    GROUP BY o.customer_id
    HAVING COUNT(o.order_id) >= 1
)
GROUP BY TO_CHAR(c.created_at, 'YYYY-MM')
ORDER BY Registration_Month;

-- Q22 Calculate total stock and total inventory value per category, filtering categories above a threshold
SELECT cat.category_name,
       SUM(p.quantity_in_stock) AS Total_Stock,
       SUM(p.price * p.quantity_in_stock) AS Total_Inventory_Value
FROM Products p
JOIN categories cat
  ON p.category_id = cat.category_id
GROUP BY cat.category_name
HAVING SUM(p.quantity_in_stock) > 20
ORDER BY Total_Inventory_Value DESC;

-- Q23 Calculate Order Statistics for Each Product
SELECT p. product_1d,
p. name,
COUNT (o. order_id) AS Total_Orders, SUM (o. quantity) AS Total_Quantity,
AVG (o.quantity) AS Average_Quantity,
MAX (o.quantity) AS Max_Quantity, MIN(o. quantity) AS Min_Quantity
FROM Products p
JOIN Orders o
ON p.product_id = o.product_id
GROUP BY p.product_id, p. name HAVING SUM (o.quantity) >= 2;

--Q24 Calculate Payment Statistics for Each Customer
SELECT c. customer_id,
c. name,
COUNT (pay. payment_id) AS Total_Payments,
SUM (pay. amount) AS Total_Amount,
AVG (pay. amount) AS Average_Amount,
MAX (pay. amount) AS
Max_Amount,
MIN (pay. amount) AS Min_Amount
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
JOIN Payments pay
ON o. order_id = pay.order_id
GROUP BY .customer_id, c. name
HAVING COUNT (pay .payment_id) >= 2;

-- Q25 Display products priced above the overall average price AND ordered at least once
SELECT p.product_id,
       p.name AS Product_Name,
       p.price,
       (
           SELECT ROUND(AVG(price), 2)
           FROM Products
       ) AS Overall_Avg_Price
FROM Products p
WHERE p.price > (
    SELECT AVG(price)
    FROM Products
)
  AND EXISTS (
      SELECT 1
      FROM Orders o
      WHERE o.product_id = p.product_id
  )
ORDER BY p.price DESC;

/* 5 التعديلات*/
--1. UPDATE مع Subquery (IN) — رفع سعر منتجات تصنيف معين بنسبة 10%:
UPDATE Products
SET price = price * 1.10
WHERE category_id IN (
    SELECT category_id
    FROM categories
    WHERE category_name = 'Electronics'
);
--2. UPDATE مع Subquery (EXISTS) — تحديث كمية المخزون للمنتجات الموجودة في سلة التسوق:
UPDATE Products p
SET quantity_in_stock = quantity_in_stock - 1
WHERE quantity_in_stock > 0
  AND EXISTS (
      SELECT 1
      FROM Shopping_Cart sc
      WHERE sc.product_id = p.product_id
  );
--3. DELETE مع Subquery (NOT IN) — حذف المنتجات التي ليس لها أي طلبات في جدول Orders
DELETE FROM Products
WHERE product_id NOT IN (
    SELECT DISTINCT product_id
    FROM Orders
);
--4. DELETE مع Subquery (EXISTS) — حذف عناصر السلة العائدة لعملاء سجلوا في تاريخ محدد:
DELETE FROM Shopping_Cart sc
WHERE EXISTS (
    SELECT 1
    FROM Customers c
    WHERE c.customer_id = sc.customer_id
      AND c.created_at < DATE '2026-11-03'
);
--5. ALTER (إضافة عمود مع قيد CHECK وتحديث قيمته عبر Subquery):
ALTER TABLE Products
ADD discounted_price NUMBER(10,2) CHECK (discounted_price >= 0);

UPDATE Products p
SET discounted_price = (
    SELECT p.price * 0.90
    FROM categories c
    WHERE c.category_id = p.category_id
      AND c.category_name = 'Electronics'
)
WHERE category_id IN (
    SELECT category_id
    FROM categories
    WHERE category_name = 'Electronics'
);
COMMIT;

/*6 التعديلات*/
/* View 5 */
-- Display detailed payment and order breakdown for each customer transaction
CREATE VIEW Customer_Payment_Invoice AS
SELECT
    pay.payment_id,
    o.order_id,
    c.name AS customer_name,
    c.email AS customer_email,
    p.name AS product_name,
    o.quantity,
    (o.quantity * p.price) AS order_total,
    pay.amount AS paid_amount,
    pay.payment_method,
    pay.payment_status,
    pay.payment_date
FROM Payments pay
INNER JOIN Orders o ON pay.order_id = o.order_id
INNER JOIN Customers c ON o.customer_id = c.customer_id
INNER JOIN Products p ON o.product_id = p.product_id;




/* View 6 */
-- Display comprehensive shipment tracking with customer, product, and category details
CREATE VIEW Shipment_Delivery_Overview AS
SELECT
    s.shipment_id,
    o.order_id,
    c.name AS customer_name,
    p.name AS product_name,
    cat.category_name,
    s.address,
    s.shipped_date,
    s.status,
    CASE
        WHEN s.shipped_date IS NULL THEN 'Awaiting Dispatch'
        WHEN s.status = 'Delivered' THEN 'Completed'
        ELSE 'Active Delivery'
    END AS tracking_stage
FROM Shipments s
INNER JOIN Orders o ON s.order_id = o.order_id
INNER JOIN Customers c ON o.customer_id = c.customer_id
INNER JOIN Products p ON o.product_id = p.product_id
INNER JOIN categories cat ON p.category_id = cat.category_id;





/* View 7 */
-- Display detailed order breakdown for high-value orders exceeding the average product price
CREATE VIEW High_Value_Order_Details AS
SELECT
    o.order_id,
    c.customer_id,
    c.name AS customer_name,
    p.product_id,
    p.name AS product_name,
    p.price AS unit_price,
    o.quantity,
    (o.quantity * p.price) AS total_order_value,
    o.order_date
FROM Orders o
INNER JOIN Customers c ON o.customer_id = c.customer_id
INNER JOIN Products p ON o.product_id = p.product_id
WHERE (o.quantity * p.price) > (
    SELECT AVG(price)
    FROM Products
);
