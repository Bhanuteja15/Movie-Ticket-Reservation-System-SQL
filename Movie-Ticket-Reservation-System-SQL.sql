-- Create Database
CREATE DATABASE MovieTicketReservation;
USE MovieTicketReservation;

-- Movies Table
CREATE TABLE Movies (
    movie_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    genre VARCHAR(50),
    duration INT,
    rating DECIMAL(2,1)
);

-- Customers Table
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15)
);

-- Bookings Table
CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    movie_id INT,
    seats_booked INT,
    booking_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (movie_id) REFERENCES Movies(movie_id)
);

-- Insert Sample Movies
INSERT INTO Movies (title, genre, duration, rating) VALUES
('Inception', 'Sci-Fi', 148, 8.8),
('Avengers: Endgame', 'Action', 181, 8.4),
('Interstellar', 'Sci-Fi', 169, 8.7);

-- Insert Sample Customers
INSERT INTO Customers (customer_name, email, phone) VALUES
('Rahul Sharma', 'rahul@gmail.com', '9876543210'),
('Priya Singh', 'priya@gmail.com', '9876543211'),
('Amit Kumar', 'amit@gmail.com', '9876543212');

-- Insert Sample Bookings
INSERT INTO Bookings (customer_id, movie_id, seats_booked, booking_date) VALUES
(1, 1, 2, '2026-06-15'),
(2, 2, 4, '2026-06-16'),
(3, 3, 1, '2026-06-17');

-- View All Bookings
SELECT
    b.booking_id,
    c.customer_name,
    m.title AS movie_name,
    b.seats_booked,
    b.booking_date
FROM Bookings b
JOIN Customers c ON b.customer_id = c.customer_id
JOIN Movies m ON b.movie_id = m.movie_id;

-- Find Total Seats Booked Per Movie
SELECT
    m.title,
    SUM(b.seats_booked) AS total_seats
FROM Movies m
JOIN Bookings b ON m.movie_id = b.movie_id
GROUP BY m.title;

-- Find Customer Booking History
SELECT
    c.customer_name,
    m.title,
    b.seats_booked
FROM Customers c
JOIN Bookings b ON c.customer_id = b.customer_id
JOIN Movies m ON b.movie_id = m.movie_id;

-- Cancel a Booking
DELETE FROM Bookings
WHERE booking_id = 3;