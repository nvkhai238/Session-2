-- DROP TABLE hotel.RoomTypes
-- ALTER DATABASE HotelDB SET search_path TO hotel, public;

CREATE TABLE hotel.RoomTypes (
	room_type_id SERIAL PRIMARY KEY,
	type_name VARCHAR(50) NOT NULL UNIQUE,
	price_per_night NUMERIC(10,2) CHECK (price_per_night > 0),
	max_capacity INT CHECK (max_capacity > 0)
);

CREATE TABLE hotel.Rooms (
	room_id SERIAL PRIMARY KEY,
	room_number VARCHAR(10) NOT NULL UNIQUE,
	room_type_id INT,
	Foreign Key (room_type_id) References hotel.RoomTypes(room_type_id),
	status VARCHAR(20) CHECK (status IN ('Available','Occupied','Maintenance'))
);

CREATE TABLE hotel.Customers (
	customer_id SERIAL PRIMARY KEY,
	full_name VARCHAR(100) NOT NULL,
	email VARCHAR(100) UNIQUE NOT NULL,
	phone VARCHAR(15) NOT NULL
);

CREATE TABLE hotel.Bookings (
	booking_id SERIAL PRIMARY KEY,
	customer_id INT,
	Foreign Key (customer_id) references hotel.Customers(customer_id),
	room_id INT,
	Foreign key (room_id) references hotel.Rooms(room_id),
	check_in DATE NOT NULL,
	check_out DATE NOT NULL,
	status VARCHAR(20) CHECK (status IN ('Pending','Confirmed','Cancelled'))
);

ALTER TABLE hotel.Bookings
ADD CONSTRAINT chk_check_out_after_check_in 
CHECK (check_out > check_in);

CREATE TABLE hotel.Payments (
	payment_id SERIAL PRIMARY KEY,
	booking_id INT,
	Foreign Key(booking_id) References hotel.Bookings(booking_id),
	amount NUMERIC(10,2) CHECK (amount >= 0),
	payment_date DATE NOT NULL,
	method VARCHAR(20) CHECK (method IN ('Credit Card','Cash','Bank Transfer'))
);

INSERT INTO hotel.Bookings (customer_id, room_id, check_in, check_out, status)
VALUES (1, 101, '2023-10-20', '2023-11-15', 'Pending');