create table movie_desc (
	movie_id int AUTO_INCREMENT PRIMARY KEY,
	title varchar(200) NOT NULL,
	genre varchar(50),
	duration_mins int,
	rating varchar(20),
	release_date DATE,
	description text NOT NULL
);

CREATE TABLE theatre (
	theatre_id int AUTO_INCREMENT PRIMARY KEY,
    theatre_name varchar(200) NOT NULL,
    theatre_location varchar(150) NOT NULL,
    auditorium_1_seats int NOT NULL, 
    auditorium_2_seats int NOT NULL,
    auditorium_3_seats int NOT NULL
);

CREATE TABLE user (
	user_id int AUTO_INCREMENT PRIMARY KEY,
	first_name varchar(50) NOT NULL,
	last_name varchar(50) NOT NULL,
	email_address varchar(100) UNIQUE NOT NULL,
	password_hash varchar(100) NOT NULL
);

CREATE TABLE price (
	price_id int AUTO_INCREMENT PRIMARY KEY,
    seat_type enum('Standard', 'Premium', 'VIP') NOT NULL,
    price decimal (10,2) NOT NULL,
    showtime_id INT,
    seat_id INT,
FOREIGN KEY (showtime_id)
	REFERENCES showtime(showtime_id)
    ON UPDATE CASCADE 
    ON DELETE CASCADE,
FOREIGN KEY (seat_id)
	REFERENCES seat(seat_id)
    ON UPDATE CASCADE 
    ON DELETE CASCADE
);

create table showtime (
	showtime_id int AUTO_INCREMENT PRIMARY KEY,
    show_date DATE NOT NULL,
    start_time TIME NOT NULL,
    avalible_seats int NOT NULL,
    movie_id INT,
    theatre_id INT,
FOREIGN KEY (movie_id)
	REFERENCES movie_desc(movie_id)
    ON UPDATE CASCADE 
    ON DELETE CASCADE,
FOREIGN KEY (theatre_id)
	REFERENCES theatre(theatre_id)
    ON UPDATE CASCADE
    ON DELETE CASCADE 
);

create table booking (
	booking_id int AUTO_INCREMENT PRIMARY KEY,
	booking_time timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL,
    payment_status enum('Pending', 'Completed', 'Cancelled') NOT NULL DEFAULT 'Pending',
    user_id INT,
    showtime_id INT,
    seat_id INT,
FOREIGN KEY (user_id)
	REFERENCES user(user_id)
    ON UPDATE CASCADE 
    ON DELETE CASCADE,
FOREIGN KEY (showtime_id)
	REFERENCES showtime(showtime_id)
    ON UPDATE CASCADE 
    ON DELETE CASCADE,
FOREIGN KEY (seat_id)
	REFERENCES seat(seat_id)
    ON UPDATE CASCADE 
    ON DELETE CASCADE

);

create table seat (
	seat_id int auto_increment PRIMARY KEY,
	seat_number varchar (10) NOT NULL,
    seat_type enum ('Standard', 'Premium','VIP') NOT NULL,
    seat_location enum ('A1', 'A2', 'A3') NOT NULL,
    is_booked boolean NOT NULL DEFAULT TRUE,
    theatre_id INT,
FOREIGN KEY (theatre_id)
	REFERENCES theatre(theatre_id)
    ON UPDATE CASCADE 
    ON DELETE CASCADE
);

CREATE TABLE AllowedValues (
    Allowed_Seats VARCHAR(3) PRIMARY KEY
);

CREATE TABLE booking_log (
seat_number VARCHAR(5),
time_of_booking DATE,
action_performed VARCHAR(50)
);

INSERT INTO movie_desc (title, genre, duration_mins, rating, release_date, description)
VALUES
('Interstellar', 'Sci-Fi', 169, 'PG-13', '2014-11-07', 'Explorers travel through a wormhole to save humanity.'),
('The Dark Knight', 'Action', 152, 'PG-13', '2008-07-18', 'Batman faces the Joker in Gotham City.'),
('La La Land', 'Romance', 128, 'PG-13', '2016-12-09', 'A musician and actress fall in love in LA.'),
('Inception', 'Sci-Fi', 148, 'PG-13', '2010-07-16', 'A thief enters dreams to plant an idea.'),
('Parasite', 'Thriller', 132, 'R', '2019-05-30', 'A poor family schemes to join a wealthy household.'),
('Dune', 'Sci-Fi', 155, 'PG-13', '2021-10-22', 'A noble family becomes involved in interplanetary war.'),
('Soul', 'Animation', 100, 'PG', '2020-12-25', 'A musician journeys through the afterlife.'),
('Oppenheimer', 'Drama', 180, 'R', '2023-07-21', 'The story of J. Robert Oppenheimer and the atomic bomb.'),
('Barbie', 'Comedy', 114, 'PG-13', '2023-07-21', 'Barbie ventures into the real world.'),
('The Matrix', 'Sci-Fi', 136, 'R', '1999-03-31', 'A hacker discovers the truth about reality.');

INSERT INTO theatre (theatre_name, theatre_location, auditorium_1_seats, auditorium_2_seats, auditorium_3_seats)
VALUES
('Regal Union Square', 'New York, NY', 150, 120, 100),
('AMC Empire 25', 'New York, NY', 200, 150, 120),
('Alamo Drafthouse Brooklyn', 'Brooklyn, NY', 120, 90, 90),
('Cinemark 18', 'Los Angeles, CA', 180, 140, 120),
('ArcLight Hollywood', 'Los Angeles, CA', 160, 130, 100),
('Regal Battery Park', 'New York, NY', 140, 110, 100),
('Landmark Sunshine Cinema', 'New York, NY', 130, 100, 80),
('Cinemark Mountain View', 'Mountain View, CA', 150, 120, 100),
('Regal Walnut Creek', 'Walnut Creek, CA', 140, 100, 80),
('AMC Boston Common', 'Boston, MA', 175, 140, 110);

INSERT INTO theatre (theatre_name, theatre_location, auditorium_1_seats, auditorium_2_seats, auditorium_3_seats)
VALUES
('Regal Union Square', 'New York, NY', 150, 120, 100),
('AMC Empire 25', 'New York, NY', 200, 150, 120),
('Alamo Drafthouse Brooklyn', 'Brooklyn, NY', 120, 90, 90),
('Cinemark 18', 'Los Angeles, CA', 180, 140, 120),
('ArcLight Hollywood', 'Los Angeles, CA', 160, 130, 100),
('Regal Battery Park', 'New York, NY', 140, 110, 100),
('Landmark Sunshine Cinema', 'New York, NY', 130, 100, 80),
('Cinemark Mountain View', 'Mountain View, CA', 150, 120, 100),
('Regal Walnut Creek', 'Walnut Creek, CA', 140, 100, 80),
('AMC Boston Common', 'Boston, MA', 175, 140, 110);

INSERT INTO user (first_name, last_name, email_address, password_hash)
VALUES
('Timothy', 'Golubowski', 'tim@example.com', 'hash1'),
('Sarah', 'Johnson', 'sarah.j@example.com', 'hash2'),
('Daniel', 'Cruz', 'dan.cruz@example.com', 'hash3'),
('Emily', 'Stone', 'em.stone@example.com', 'hash4'),
('Michael', 'Gomez', 'mike.gomez@example.com', 'hash5'),
('Rachel', 'Kim', 'rachel.kim@example.com', 'hash6'),
('Liam', 'Martinez', 'liam.m@example.com', 'hash7'),
('Olivia', 'Turner', 'olivia.t@example.com', 'hash8'),
('Noah', 'Henderson', 'noah.h@example.com', 'hash9'),
('Ava', 'Reed', 'ava.reed@example.com', 'hash10');

INSERT INTO showtime (show_date, start_time, avalible_seats, movie_id, theatre_id)
VALUES
('2025-12-01', '18:00:00', 150, 1, 1),
('2025-12-01', '21:00:00', 120, 2, 2),
('2025-12-02', '19:30:00', 100, 3, 3),
('2025-12-02', '20:15:00', 180, 4, 4),
('2025-12-03', '17:45:00', 130, 5, 5),
('2025-12-03', '20:00:00', 110, 6, 6),
('2025-12-04', '16:30:00', 90, 7, 7),
('2025-12-04', '19:00:00', 150, 8, 8),
('2025-12-05', '18:15:00', 140, 9, 9),
('2025-12-05', '21:30:00', 175, 10, 10);

INSERT INTO seat (seat_number, seat_type, seat_location, is_booked, theatre_id)
VALUES
('A1', 'Standard', 'A1', FALSE, 1),
('A2', 'Premium', 'A2', FALSE, 2),
('A3', 'VIP', 'A3', FALSE, 3),
('B1', 'Standard', 'A1', FALSE, 4),
('B2', 'Premium', 'A2', FALSE, 5),
('B3', 'VIP', 'A3', FALSE, 6),
('C1', 'Standard', 'A1', FALSE, 7),
('C2', 'Premium', 'A2', FALSE, 8),
('C3', 'VIP', 'A3', FALSE, 9),
('D1', 'Standard', 'A1', FALSE, 10);

INSERT INTO price (seat_type, price, showtime_id, seat_id)
VALUES
('Standard', 12.50, 1, 1),
('Premium', 15.00, 2, 2),
('VIP', 18.50, 3, 3),
('Standard', 11.00, 4, 4),
('Premium', 14.00, 5, 5),
('VIP', 20.00, 6, 6),
('Standard', 10.50, 7, 7),
('Premium', 16.00, 8, 8),
('VIP', 19.00, 9, 9),
('Standard', 13.00, 10, 10);


INSERT INTO booking (payment_status, user_id, showtime_id, seat_id)
VALUES
('Completed', 1, 1, 1),
('Pending', 2, 2, 2),
('Completed', 3, 3, 3),
('Cancelled', 4, 4, 4),
('Completed', 5, 5, 5),
('Pending', 6, 6, 6),
('Completed', 7, 7, 7),
('Completed', 8, 8, 8),
('Pending', 9, 9, 9),
('Completed', 10, 10, 10);


INSERT INTO AllowedValues (Allowed_Seats) VALUES
('A1'),
('A2'),
('A3'),
('B1'),
('B2'),
('B3'),
('C1'),
('C2'),
('C3');








