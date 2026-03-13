CREATE DATABASE HotelDB;
create schema hotel;

create table hotel.RoomTypes(
	room_type_id serial primary key,
	type_name varchar(50) not null unique,
	price_per_night numeric(10,2) check (price_per_night > 0),
	max_capacity int check (max_capacity > 0 )
);

create table hotel.Rooms(
	room_id serial primary key,
	room_number VARCHAR(10) not null unique,
	room_type_id int,
	status VARCHAR(20) CHECK (status IN ('Available','Occupied','Maintenance')),
	Foreign key (room_type_id) REFERENCES hotel.RoomTypes(room_type_id)
);

create table hotel.Customers(
	customer_id serial primary key,
	full_name VARCHAR(100) not NULL,
	email VARCHAR(100) UNIQUE NOT NULL,
	phone varchar(15) not null
);

CREATE TABLE hotel.Bookings (
    booking_id SERIAL PRIMARY KEY,
    customer_id INT,
    room_id INT,
    check_in DATE NOT NULL,
    check_out DATE NOT NULL,
    status VARCHAR(20),

    FOREIGN KEY (customer_id) REFERENCES hotel.Customers(customer_id),

    CONSTRAINT fk_booking_room
        FOREIGN KEY (room_id)
        REFERENCES hotel.Rooms(room_id),

    CONSTRAINT chk_booking_status
        CHECK (status IN ('Pending','Confirmed','Cancelled'))
);

CREATE TABLE hotel.Payments (
    payment_id SERIAL PRIMARY KEY,
    booking_id INT,
    amount NUMERIC(10,2),
    payment_date DATE NOT NULL,
    method VARCHAR(20),

    CONSTRAINT fk_payment_booking
        FOREIGN KEY (booking_id)
        REFERENCES hotel.Bookings(booking_id),

    CONSTRAINT chk_payment_amount
        CHECK (amount >= 0),

    CONSTRAINT chk_payment_method
        CHECK (method IN ('Credit Card','Cash','Bank Transfer'))
);