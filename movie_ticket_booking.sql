
CREATE TABLE Screens (
    screen_id INT PRIMARY KEY,
    screen_name VARCHAR(50),
    total_seats INT
);

CREATE TABLE Movies (
    movie_id INT PRIMARY KEY,
    title VARCHAR(100),
    genre VARCHAR(50),
    duration INT
);

CREATE TABLE Shows (
    show_id INT PRIMARY KEY,
    movie_id INT,
    screen_id INT,
    show_time DATETIME,
    FOREIGN KEY (movie_id) REFERENCES Movies(movie_id),
    FOREIGN KEY (screen_id) REFERENCES Screens(screen_id)
);

CREATE TABLE Seats (
    seat_id INT PRIMARY KEY,
    screen_id INT,
    seat_number VARCHAR(10),
    FOREIGN KEY (screen_id) REFERENCES Screens(screen_id)
);

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    phone VARCHAR(15)
);

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    show_id INT,
    seat_id INT,
    customer_id INT,
    booking_time DATETIME,
    FOREIGN KEY (show_id) REFERENCES Shows(show_id),
    FOREIGN KEY (seat_id) REFERENCES Seats(seat_id),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

INSERT INTO Screens VALUES
(1, 'Screen A', 50),
(2, 'Screen B', 60);

INSERT INTO Movies VALUES
(101, 'Avatar 2', 'Sci-Fi', 190),
(102, 'KGF 2', 'Action', 170);

INSERT INTO Shows VALUES
(1001, 101, 1, '2025-01-15 10:00:00'),
(1002, 102, 2, '2025-01-15 14:00:00');

INSERT INTO Seats VALUES 
(1, 1, 'A1'), (2, 1, 'A2'), (3, 1, 'A3'),
(4, 2, 'B1'), (5, 2, 'B2');

INSERT INTO Customers VALUES
(1, 'Aishwarya', '9876543210'),
(2, 'Rahul', '9123456789');

INSERT INTO Bookings VALUES
(5001, 1001, 1, 1, NOW()),
(5002, 1002, 4, 2, NOW());
