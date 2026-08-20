DROP DATABASE IF EXISTS retail_practice;
CREATE DATABASE retail_practice;
USE retail_practice;

-- ============================
-- TABLE: employees
-- ============================
CREATE TABLE employees (
    employee_id   INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department    VARCHAR(30),
    hire_date     DATE,
    salary        DECIMAL(10,2),
    manager_id    INT NULL
);

INSERT INTO employees VALUES
(1, 'Ravi Kumar',    'Sales',    '2019-03-15', 55000, NULL),
(2, 'Anita Sharma',  'Sales',    '2020-06-01', 48000, 1),
(3, 'Deepak Verma',  'Sales',    '2021-01-10', 45000, 1),
(4, 'Priya Singh',   'Support',  '2018-11-20', 52000, NULL),
(5, 'Kunal Mehta',   'Support',  '2022-02-14', 40000, 4),
(6, 'Neha Gupta',    'Marketing','2019-08-05', 50000, NULL),
(7, 'Suresh Rao',    'Sales',    '2023-04-01', 38000, 1),
(8, 'Pooja Iyer',    'Marketing','2021-09-12', 47000, 6);

-- ============================
-- TABLE: customers
-- ============================
CREATE TABLE customers (
    customer_id   INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city          VARCHAR(30),
    state         VARCHAR(30),
    signup_date   DATE,
    email         VARCHAR(60)
);

INSERT INTO customers VALUES
(101, 'Amit Joshi',     'Lucknow',   'Uttar Pradesh', '2022-01-05', 'amit.j@example.com'),
(102, 'Sneha Reddy',    'Hyderabad', 'Telangana',     '2021-11-20', 'sneha.r@example.com'),
(103, 'Rahul Nair',     'Kochi',     'Kerala',        '2023-02-14', 'rahul.n@example.com'),
(104, 'Kavita Desai',   'Mumbai',    'Maharashtra',   '2020-07-19', 'kavita.d@example.com'),
(105, 'Manoj Tiwari',   'Lucknow',   'Uttar Pradesh', '2022-09-30', 'manoj.t@example.com'),
(106, 'Divya Pillai',   'Chennai',   'Tamil Nadu',    '2023-05-01', 'divya.p@example.com'),
(107, 'Arjun Malhotra', 'Delhi',     'Delhi',         '2019-12-11', 'arjun.m@example.com'),
(108, 'Shalini Rao',    'Bangalore', 'Karnataka',     '2021-03-25', 'shalini.r@example.com'),
(109, 'Vikram Seth',    'Pune',      'Maharashtra',   '2022-06-17', 'vikram.s@example.com'),
(110, 'Nisha Bhatt',    'Ahmedabad', 'Gujarat',       '2023-08-08', 'nisha.b@example.com');

-- ============================
-- TABLE: products
-- ============================
CREATE TABLE products (
    product_id     INT PRIMARY KEY,
    product_name   VARCHAR(50),
    category       VARCHAR(30),
    price          DECIMAL(10,2),
    stock_quantity INT
);

INSERT INTO products VALUES
(201, 'Wireless Mouse',     'Electronics', 599.00,  150),
(202, 'Mechanical Keyboard','Electronics', 2499.00, 80),
(203, 'USB-C Hub',          'Electronics', 1299.00, 60),
(204, 'Office Chair',       'Furniture',   6999.00, 25),
(205, 'Standing Desk',      'Furniture',   14999.00,10),
(206, 'Notebook Set',       'Stationery',  199.00,  500),
(207, 'Gel Pen Pack',       'Stationery',  99.00,   700),
(208, 'Desk Lamp',          'Furniture',   1499.00, 40),
(209, 'Webcam HD',          'Electronics', 1999.00, 55),
(210, 'Bluetooth Speaker',  'Electronics', 2299.00, 45),
(211, 'Whiteboard',         'Stationery',  899.00,  30),
(212, 'Filing Cabinet',     'Furniture',   4599.00, 15);

-- ============================
-- TABLE: orders
-- ============================
CREATE TABLE orders (
    order_id    INT PRIMARY KEY,
    customer_id INT,
    employee_id INT,
    order_date  DATE,
    ship_date   DATE NULL,
    status      VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

INSERT INTO orders VALUES
(1001, 101, 1, '2024-01-05', '2024-01-07', 'Delivered'),
(1002, 102, 2, '2024-01-10', '2024-01-13', 'Delivered'),
(1003, 101, 1, '2024-01-15', '2024-01-18', 'Delivered'),
(1004, 103, 3, '2024-02-01', '2024-02-05', 'Delivered'),
(1005, 104, 2, '2024-02-10', NULL,         'Cancelled'),
(1006, 105, 7, '2024-02-14', '2024-02-16', 'Delivered'),
(1007, 106, 1, '2024-02-20', '2024-02-23', 'Delivered'),
(1008, 101, 3, '2024-03-02', '2024-03-05', 'Delivered'),
(1009, 107, 2, '2024-03-08', NULL,         'Pending'),
(1010, 108, 7, '2024-03-15', '2024-03-19', 'Delivered'),
(1011, 102, 1, '2024-03-22', '2024-03-25', 'Delivered'),
(1012, 109, 3, '2024-04-01', NULL,         'Pending'),
(1013, 110, 2, '2024-04-05', '2024-04-09', 'Delivered'),
(1014, 104, 1, '2024-04-12', '2024-04-14', 'Delivered'),
(1015, 105, 7, '2024-04-18', NULL,         'Cancelled'),
(1016, 101, 2, '2024-05-01', '2024-05-04', 'Delivered'),
(1017, 103, 1, '2024-05-09', '2024-05-12', 'Delivered'),
(1018, 106, 3, '2024-05-15', NULL,         'Pending'),
(1019, 108, 7, '2024-05-22', '2024-05-25', 'Delivered'),
(1020, 102, 2, '2024-06-02', '2024-06-05', 'Delivered');

-- ============================
-- TABLE: order_items
-- ============================
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id      INT,
    product_id    INT,
    quantity      INT,
    unit_price    DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1001, 201, 2, 599.00),
(1001, 206, 5, 199.00),
(1002, 202, 1, 2499.00),
(1003, 204, 1, 6999.00),
(1003, 208, 1, 1499.00),
(1004, 203, 3, 1299.00),
(1005, 205, 1, 14999.00),
(1006, 207, 10, 99.00),
(1006, 206, 4, 199.00),
(1007, 209, 2, 1999.00),
(1008, 210, 1, 2299.00),
(1008, 201, 1, 599.00),
(1009, 202, 2, 2499.00),
(1010, 211, 2, 899.00),
(1010, 206, 3, 199.00),
(1011, 212, 1, 4599.00),
(1012, 201, 4, 599.00),
(1013, 204, 2, 6999.00),
(1014, 203, 1, 1299.00),
(1014, 207, 5, 99.00),
(1015, 205, 1, 14999.00),
(1016, 209, 1, 1999.00),
(1017, 210, 2, 2299.00),
(1018, 202, 1, 2499.00),
(1019, 206, 10, 199.00),
(1020, 208, 2, 1499.00);
select * from order_items;

-- ============================
-- TABLE: payments
-- ============================
CREATE TABLE payments (
    payment_id     INT PRIMARY KEY AUTO_INCREMENT,
    order_id       INT,
    payment_date   DATE,
    amount         DECIMAL(10,2),
    payment_method VARCHAR(20),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

INSERT INTO payments (order_id, payment_date, amount, payment_method) VALUES
(1001, '2024-01-05', 2193.00,  'Card'),
(1002, '2024-01-10', 2499.00,  'UPI'),
(1003, '2024-01-15', 8498.00,  'Card'),
(1004, '2024-02-01', 3897.00,  'UPI'),
(1006, '2024-02-14', 1786.00,  'Cash'),
(1007, '2024-02-20', 3998.00,  'Card'),
(1008, '2024-03-02', 2898.00,  'UPI'),
(1010, '2024-03-15', 2395.00,  'Card'),
(1011, '2024-03-22', 4599.00,  'UPI'),
(1013, '2024-04-05', 13998.00, 'Card'),
(1014, '2024-04-12', 1794.00,  'UPI'),
(1016, '2024-05-01', 1999.00,  'Cash'),
(1017, '2024-05-09', 4598.00,  'Card'),
(1019, '2024-05-22', 1990.00,  'UPI'),
(1020, '2024-06-02', 2998.00,  'Card');


show tables;

-- Practice Questions for Subqueries

-- 1. Find all customers who have never placed an order. *(use `NOT IN` or `NOT EXISTS`)*
select * from customers where customer_id not in (select customer_id from orders);

-- 2. Find the names of employees who earn more than the average salary of all employees.
select employee_name, salary from employees where salary > (select avg(salary) from employees); 

-- 3. List all products whose price is greater than the average price of products in their **own category**. *(correlated subquery)*
select p1.product_name, p1.category, p1.price from products p1 where p1.price > (select avg(p2.price) from products p2 where p1.category = p2.category);

-- 4. Find the order(s) with the highest total value (`quantity × unit_price` summed per order), using a subquery — not a window function.

select order_id, order_total 
from (
	select order_id, sum(quantity * unit_price) order_total from order_items group by order_id ) as order_totals
    where order_total = (select max(order_total) 
		from(
        select sum(quantity * unit_price) as order_total from order_items group by order_id ) as max_calc
	);
			

SELECT order_id, order_total
FROM (
    SELECT order_id, SUM(quantity * unit_price) AS order_total
    FROM order_items
    GROUP BY order_id
) AS order_totals
WHERE order_total = (
    SELECT MAX(order_total)
    FROM (
        SELECT SUM(quantity * unit_price) AS order_total
        FROM order_items
        GROUP BY order_id
    ) AS max_calc
);

-- 5. List customers who placed at least one order handled by 'Ravi Kumar'. *(subquery with `IN`)*

select customer_id, customer_name from customers where customer_id in (select customer_id from orders where employee_id =
(select employee_id from employees where employee_name = 'ravi kumar'));

-- 6. Find employees who have never handled an order. *(use `NOT EXISTS`)*
select employee_id emp_id, employee_name Never_handle_order from employees where employee_id
not  in (select employee_id from orders);

-- 7. Find the second-highest priced product using a subquery (no `LIMIT`/`OFFSET` allowed).

select product_name, category, price second_highest_price 
from products where price = 
(select max(price) from products where price < 
	(select max(price) from products)
);

-- 8. For each order, show the order_id and a flag column `is_above_avg_payment` that shows 'Yes' 
-- if the payment amount is above the average payment amount, else 'No'. *(subquery in `SELECT`)*
select order_id, case
when amount > (select avg(amount) from payments) then "yes"
else "No"
end 
as flag_column 
from payments;
use retail_practice;
-- 9. List all orders placed by customers from 'Maharashtra', without joining the `customers` table directly in the `FROM`/`JOIN` clause — use a subquery in `WHERE` instead.
 
select * from orders where customer_id in (select customer_id from customers where state = "maharashtra");

-- 10. Find products that were never ordered. *(anti-join style subquery)*/
select * from products where product_id not in (select distinct product_id from order_items);

-- Practice Question for window function


-- 1. Rank employees by salary within each department using `RANK()`.
select employee_name, salary, department, 
	rank() over(partition by department order by salary desc) Emp_rank 
		from employees;

-- For each customer, number their orders in chronological order (1st order, 2nd order, ...) using `ROW_NUMBER()`.
select c.customer_id, c.customer_name, 
row_number() over(partition by o.customer_id 
order by order_date) orders_num from customers c
inner join orders o
 on c.customer_id = o.customer_id; 

-- 3. Calculate a running total of payment `amount`, ordered by `payment_date`.
select payment_id, order_id,payment_date,
 sum(amount) over(order by payment_date)  running_total 
	from payments;
    
-- For each order, show the previous order's order_date` placed by the *same customer*, using `LAG()`
select customer_id, order_id, 
lag(order_date) over(partition by customer_id order by order_date) previous_orders
 from orders order by customer_id,order_date;
 
 -- 5. For each order, show the *next* order's `order_date` placed by the same customer, using `LEAD()`.
select order_id, customer_id, 
lead(order_date) over(partition by customer_id order by order_date)
as proceeding_order_date
from orders ;
 
 -- 6. Find each product's price rank within its category using `DENSE_RANK()`, and also show category average price using a window `AVG() OVER (PARTITION BY ...)`.
select product_name, category, price,
	dense_rank() over(partition by category order by price) Price_ranking_categ,
		avg(price) over(partition by category) Category_avg_price from products;
        
-- 7. Split all products into 4 price-based buckets (quartiles) using `NTILE(4)`.
select product_name, 
category,
 price, 
 ntile(4) over(order by price desc) Price_based_number 
 from products;

-- 8. For each employee, calculate the difference between their salary and the highest salary in their department (`MAX() OVER (PARTITION BY department)`).

select Employee_name, department, salary,
 max(salary) over(partition by department) Department_highest_salary,
 max(salary) over(partition by department) - salary As salary_difference 
 from employees; 
 
 -- 9. Find the top 2 highest-value orders **per customer** using `ROW_NUMBER()` inside a subquery/CTE.
WITH order_totals AS (
    SELECT o.order_id, o.customer_id,
           SUM(oi.quantity * oi.unit_price) AS order_value
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY o.order_id, o.customer_id
),
ranked AS (
    SELECT *, ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_value DESC) AS rn
    FROM order_totals
)
SELECT *
FROM ranked
WHERE rn <= 2;



with order_totals as (
select o.order_id, o.customer_id,
sum(oi.quantity * oi.unit_price) as orders_value
from orders o 
join order_items oi on o.order_id = oi.order_id
group by o.customer_id, o.order_id
),
ranked as(
select *, row_number() over(partition by customer_id order by orders_value desc) as rn
from order_totals
)
select order_id, customer_id, orders_value
from ranked
where rn<=2;
select order_id, customer_id, order_value, rn
from(
select o.order_id, o.customer_id, 
sum(oi.quantity * oi.unit_price) Order_value, 
row_number() over(partition by o.customer_id order by sum(oi.quantity * oi.unit_price) desc)
	rn
from orders o
join order_items oi on o.order_id = oi.order_id
group by o.customer_id, o.order_id
) t
where rn <= 2;

select order_id, customer_id, order_value, rn
from
(select o.order_id,
 o.customer_id, 
 sum(oi.quantity * oi.unit_price) order_value,
 row_number() over(partition by customer_id order by sum(oi.quantity * oi.unit_price) desc) as rn
  from orders o 
  inner join order_items oi
  on o.order_id = oi.order_id
  group by o.customer_id, o.order_id) t
  where rn <= 2;

--  Calculate a 3-order moving average of order total value per customer (order the orders chronologically, average current + previous 2).


with total_orders as (
	select
		o.order_id,
		o.customer_id,
		o.order_date,
		sum(oi.quantity * oi.unit_price) Order_value
	from orders o 
    join order_items oi 
    on o.order_id = oi.order_id
	group by o.order_id, o.customer_id, o.order_date
	)
select 
		order_id, 
		customer_id, 
		order_date , 
		order_value,
		avg(order_value) over(
		partition by customer_id 
		order by order_date 
		rows between 2 preceding and current row
		) moving_avg_last_3orders
	from total_orders
	order by customer_id, order_date;

-- B10: 3-order moving average of order total value, per customer

WITH order_totals AS (
    SELECT
        o.order_id,
        o.customer_id,
        o.order_date,
        SUM(oi.quantity * oi.unit_price) AS order_value
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY o.order_id, o.customer_id, o.order_date
)
SELECT
    customer_id,
    order_id,
    order_date,
    order_value,
    AVG(order_value) OVER (
        PARTITION BY customer_id
        ORDER BY order_date
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS moving_avg_last_3_orders
FROM order_totals
ORDER BY customer_id, order_date;

-- Practice Question for Date and Time Functions
/* .
2..
3. 
6. For each customer, calculate the number of days since their most recent order, relative to `CURDATE()`.
7. Find all orders where shipping took longer than 3 days, or is still pending (`ship_date IS NULL`).
8. Add 7 days to every delivered order's `ship_date` to simulate a "return window deadline", using `DATE_ADD()`.
9. Extract just the year and quarter from each `order_date` (hint: `QUARTER()` and `YEAR()`).
10. Find the day of the week (`Monday`, `Tuesday`, etc.) each order was placed on, and count how many orders fall on each weekday.

*/
--  List all orders placed in the month of February 2024.
select 
order_id, 
customer_id,
 order_date, 
 status
 from orders
 where year(order_date) = 2024 and
 monthname(order_date) = "february"
 ;

--  For every delivered order, calculate the number of days between `order_date` and `ship_date` using `DATEDIFF()`
select
order_date,
ship_date,
datediff(ship_date,order_date) delivery_days
from orders 
where status = "delivered";

-- Find all customers who signed up more than 3 years ago from today's date (`CURDATE()`).
select 
customer_id,
customer_name,
signup_date
from customers
where signup_date < date_sub(curdate(), interval 3 year);

-- 4. Show each order's `order_date` formatted as `DD-Mon-YYYY` (e.g., `05-Jan-2024`) using `DATE_FORMAT()`.
select
order_id,
customer_id,
date_format(order_date, '%d-%b-%y') order_date
from orders;

-- 5. Find the number of orders placed in each calendar month of 2024 (group by month name).
select 
order_id,
customer_id,
count(distinct customer_id),
monthname(order_date) month_name
from orders
group by monthname(order_date);


select * from customers;
select * from employees;
select * from order_items;
select * from orders;
select * from payments;
select * from products;