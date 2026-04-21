CREATE DATABASE hotel_inventory;
USE hotel_inventory;

CREATE TABLE Rooms (
    room_id INT PRIMARY KEY,
    room_name VARCHAR(100)
);

CREATE TABLE Bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    room_id INT
);

INSERT INTO Rooms VALUES
(1,'Standard'),
(2,'Deluxe'),
(3,'VIP'),
(4,'Suite');

INSERT INTO Bookings (room_id) VALUES
(1),
(2),
(NULL);  --  gây lỗi cho NOT IN


--  Có thể trả về rỗng do NULL
-- SELECT room_id, room_name
-- FROM Rooms
-- WHERE room_id NOT IN (SELECT room_id FROM Bookings);

SELECT r.room_id, r.room_name
FROM Rooms r
WHERE NOT EXISTS (
    SELECT 1
    FROM Bookings b
    WHERE b.room_id = r.room_id
);

SELECT r.room_id, r.room_name
FROM Rooms r
LEFT JOIN Bookings b 
    ON r.room_id = b.room_id
WHERE b.room_id IS NULL;