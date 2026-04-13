CREATE Database "SalesDB";
CREATE Schema sales;

CREATE TABLE sales.Customers (
	customer_id Serial Primary key,
	first_name varchar(50) NOT NULL,
	last_name varchar(50) NOT NULL,
	email varchar(100) NOT NULL Unique,
	phone varchar(20)
);

CREATE TABLE sales.Products (
	product_id Serial Primary key,
	product_name varchar(100) NOT NULL,
	price Numeric(10,2) NOT NULL,
	stock_quantity integer NOT NULL
);

CREATE TABLE sales.Orders (
	order_id Serial Primary key,
	customer_id integer References sales.Customers(customer_id),
	order_date date NOT NULL
);

CREATE TABLE sales.OrderItems (
	order_item_id Serial Primary key,
	order_id integer References sales.Orders(order_id),
	product_id integer References sales.Products(product_id),
	quantity integer Check (quantity >= 1)
);

SELECT datname FROM pg_database;

SELECT schema_name 
FROM information_schema.schemata;

SELECT column_name, data_type, character_maximum_length, is_nullable
FROM information_schema.columns
WHERE table_schema = 'sales' AND table_name = 'customers';