--VIEWS IN SQL

select * from employee

go
create view empview1
as
  select empid, empname, city from employee where empid=1006
GO

--EXECUTE VIEW
select * from empview1

-------------------------------------------------------------------
go
create view empview2
as
  select empid, empname, city from employee where empid=1006 and empname='Pratyush'
GO
select * from empview2

--CHANGE THE EXISTING VIEW
go
alter view empview1
as
   select * from employee where city='Mumbai'
GO
select * from empview1


--DROP THE VIEW
drop view empview1

--COMPLEX QUERIES:
--CREATE A VIEW AND ADD JOINING OF 2 TABLES QUERY INSIDE IT.
--EMPLOYEE, COMPANY
go
create view empcomp1
as
select 
    c.empid AS EmployeeID_Employee,
    c.empname AS EmployeeName,
    e.empid AS EmployeeID_Company,
    e.company_name
FROM employee c
JOIN company e ON c.empid = e.empid;
GO
select * from empcomp1
------------------------------------------------------------------------------------------------------------------------
select * from employee
select * from company
----------------------------------------------------------------------------------------------------------------------------

--DISPLAY ALL VIEWS
SELECT * FROM sys.views;

--DISPLAYS ALL STORED PROCEDURES

SELECT ROUTINE_SCHEMA, ROUTINE_NAME
FROM INFORMATION_SCHEMA.ROUTINES
WHERE ROUTINE_TYPE = 'PROCEDURE';


--INDEX
CREATE INDEX idx_order
ON orders(orderid);

--MULTI-COLUMN INDEX
CREATE INDEX idx_order_number
ON orders (orderid, number);

--UNIQUE INDEX
CREATE UNIQUE INDEX idx_unique_customer_id
ON customer (custid);

--DELETE INDEX
DROP INDEX idx_unique_customer_id

--DISPLAY ALL INDEX
SELECT *from SYS.INDEXES;

--RENAMING AN INDEX
EXEC sp_rename 'orders.idx_order','orders.idx_order_id','INDEX';



--1NF NORMALIZATION
CREATE TABLE Product_1NF (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    usage VARCHAR(100),
    category VARCHAR(100),
    manufacturer VARCHAR(100),
    color VARCHAR(50),
    price DECIMAL(10, 2),
    size VARCHAR(20),
    description TEXT,
    number_in_stock INT
);
INSERT INTO Product_1NF (product_id, product_name, usage, category, manufacturer, color, price, size, description, number_in_stock) VALUES(1, 'Face Cream', 'Skincare', 'Beauty', 'LOréal', 'White', 299.99, '50ml', 'Moisturizing cream', 100),(2, 'Shampoo', 'Hair Care', 'Hygiene', 'Dove', 'Blue', 149.99, '200ml', 'Soft hair shampoo', 50);
select * from Product_1NF



--2NF NORMALIZATION
CREATE TABLE Category (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(100)
);
INSERT INTO Category (category_id, category_name) VALUES(1, 'Beauty'),(2, 'Hygiene');
select * from Category
-- Manufacturer Table
CREATE TABLE Manufacturer (
    manufacturer_id INT PRIMARY KEY,
    manufacturer_name VARCHAR(100)
);
INSERT INTO Manufacturer (manufacturer_id, manufacturer_name) VALUES(1, 'LOréal'),(2, 'Dove');
select * from Manufacturer
-- Product Table
CREATE TABLE Product_2NF (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    usage VARCHAR(100),
    category_id INT,
    manufacturer_id INT,
    color VARCHAR(50),
    price DECIMAL(10,2),
    size VARCHAR(20),
    description TEXT,
    number_in_stock INT,
    FOREIGN KEY (category_id) REFERENCES Category(category_id),
    FOREIGN KEY (manufacturer_id) REFERENCES Manufacturer(manufacturer_id)
);
INSERT INTO Product_2NF (product_id, product_name, usage, category_id, manufacturer_id, color, price, size, description, number_in_stock) VALUES(1, 'Face Cream', 'Skincare', 1, 1, 'White', 299.99, '50ml', 'Moisturizing cream', 100),(2, 'Shampoo', 'Hair Care', 2, 2, 'Blue', 149.99, '200ml', 'Soft hair shampoo', 50);
select * from Product_2NF



-- 3NF NORMALIZATION
CREATE TABLE UsageType (
    usage_id INT PRIMARY KEY,
    usage_name VARCHAR(100)
);
INSERT INTO UsageType (usage_id, usage_name) VALUES(1, 'Skincare'),(2, 'Hair Care');
select * from UsageType
-- Color Table
CREATE TABLE Color (
    color_id INT PRIMARY KEY,
    color_name VARCHAR(50)
);
INSERT INTO Color (color_id, color_name) VALUES(1, 'White'),(2, 'Blue');
select * from Color
-- Size Table
CREATE TABLE Size (
    size_id INT PRIMARY KEY,
    size_value VARCHAR(20)
);
INSERT INTO Size (size_id, size_value) VALUES(1, '50ml'),(2, '200ml');
select * from Size
-- Updated Product Table (3NF)
CREATE TABLE Product_3NF (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    usage_id INT,
    category_id INT,
    manufacturer_id INT,
    color_id INT,
    price DECIMAL(10,2),
    size_id INT,
    description TEXT,
    number_in_stock INT,
    FOREIGN KEY (usage_id) REFERENCES UsageType(usage_id),
    FOREIGN KEY (category_id) REFERENCES Category(category_id),
    FOREIGN KEY (manufacturer_id) REFERENCES Manufacturer(manufacturer_id),
    FOREIGN KEY (color_id) REFERENCES Color(color_id),
    FOREIGN KEY (size_id) REFERENCES Size(size_id)
);
INSERT INTO Product_3NF (product_id, product_name, usage_id, category_id, manufacturer_id, color_id, price, size_id, description, number_in_stock) VALUES(1, 'Face Cream', 1, 1, 1, 1, 299.99, 1, 'Moisturizing cream', 100),(2, 'Shampoo', 2, 2, 2, 2, 149.99, 2, 'Soft hair shampoo', 50);
select * from Product_1NF
select * from Product_2NF
select * from Product_3NF



  