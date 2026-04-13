CREATE Database "EcommerceDB";

CREATE Schema shop;

CREATE TABLE shop.Users (
	user_id Serial Primary key,
	username varchar(50) NOT NULL Unique,
	email varchar(100) NOT NULL Unique,
	password varchar(100) NOT NULL,
	role varchar(20) NOT NULL Check (role IN ('Customer', 'Admin'))
);

CREATE TABLE shop.Categories (
	category_id Serial Primary key,
	category_name varchar(100) NOT NULL Unique
);

CREATE TABLE shop.Products (
	product_id Serial Primary key,
	product_name varchar(100) NOT NULL,
	price Numeric(10,2) NOT NULL Check (price > 0),
	stock integer NOT NULL Check (stock >= 0),
	category_id integer References shop.Categories(category_id)
);

CREATE TABLE shop.Orders (
	order_id Serial Primary key,
	user_id integer References shop.Users(user_id),
	order_date date NOT NULL,
	status varchar(20) NOT NULL Check (status IN ('Pending', 'Shipped', 'Delivered', 'Cancelled'))
);

CREATE TABLE shop.OrderDetails (
	order_detail_id Serial Primary key,
	order_id integer References shop.Orders(order_id),
	product_id integer References shop.Products(product_id),
	quantity integer NOT NULL Check (quantity > 0),
	price_each Numeric(10,2) NOT NULL Check (price_each > 0)
);

-- Bảng Payments (Thanh toán)
CREATE TABLE shop.Payments (
	payment_id Serial Primary key,
	order_id integer References shop.Orders(order_id),
	amount Numeric(10,2) NOT NULL Check (amount >= 0),
	payment_date date NOT NULL,
	method varchar(30) NOT NULL Check (method IN ('Credit Card', 'Momo', 'Bank Transfer', 'Cash'))
);

SELECT datname FROM pg_database;

SELECT table_name 
FROM information_schema.tables 
WHERE table_schema = 'shop';

SELECT column_name, data_type, is_nullable, column_default
FROM information_schema.columns
WHERE table_schema = 'shop' AND table_name = 'products';