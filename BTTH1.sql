CREATE DATABASE CINE_MAGIC;
USE CINE_MAGIC;

CREATE TABLE movies (
	 id INT PRIMARY KEY AUTO_INCREMENT, 
     title VARCHAR(150) NOT NULL, 
     duration_minutes INT NOT NULL, 
     age_restriction INT CHECK( age_restriction = 0 OR age_restriction = 13 OR age_restriction = 16 OR age_restriction = 18) DEFAULT 0
);

CREATE TABLE rooms (
	id INT PRIMARY KEY AUTO_INCREMENT, 
    name_rooms VARCHAR(100) NOT NULL, 
    max_seats INT NOT NULL, 
    status_rooms BOOLEAN DEFAULT TRUE
);

CREATE TABLE showtimes (
	id INT PRIMARY KEY AUTO_INCREMENT, 
    movie_id INT, 
    room_id INT, 
    show_time TIME, 
    ticket_price DECIMAL(12,0) CHECK (ticket_price >= 0) NOT NULL,
    FOREIGN KEY (movie_id) REFERENCES movies(id),
    FOREIGN KEY (room_id) REFERENCES rooms(id)
);

CREATE TABLE bookings (
	 id INT PRIMARY KEY AUTO_INCREMENT, 
     showtime_id INT, 
     customer_name VARCHAR(100) NOT NULL, 
     phone VARCHAR(15) NOT NULL, 
     booking_date DATE NOT NULL,
     FOREIGN KEY (showtime_id) REFERENCES showtimes(id)
);


