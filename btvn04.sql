CREATE DATABASE hotel_manager;
USE hotel_manager;

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    hotel_id INT,
    hotel_name VARCHAR(100),
    total_price DECIMAL(15, 2),
    status VARCHAR(20)
);

INSERT INTO Bookings (booking_id, hotel_id, hotel_name, total_price, status)
VALUES
(1, 101, 'Khách sạn Marina', 3500000, 'COMPLETED'),
(2, 101, 'Khách sạn Marina', 4200000, 'COMPLETED'),
(3, 101, 'Khách sạn Marina', 3800000, 'CANCELED'),
(4, 102, 'Khách sạn Bình Dân', 1000000, 'COMPLETED'),
(5, 102, 'Khách sạn Bình Dân', 1200000, 'COMPLETED'),
(6, 103, 'Khách sạn Ảo thuật', 5000000, 'CANCELLED'),
(7, 103, 'Khách sạn Ảo thuật', 6000000, 'COMPLETED'),
(8, 103, 'Khách sạn ao Sen', 5000000, 'FAILED'),
(9, 103, 'Khách sạn ao Sen', 5900000, 'FAILED'),
(10, 103, 'Khách sạn Tây Hồ', 4000000, 'CANCELLED'),
(11, 103, 'Khách sạn Tây Hồ', 4500000, 'CANCELLED'),
(12, 103, 'Khách sạn Bình Minh', 5000000, 'FAILED'),
(13, 103, 'Khách sạn Bình Minh', 5200000, 'FAILED'),
(14, 103, 'Khách sạn La Mã', 3200000, 'COMPLETED'),
(15, 103, 'Khách sạn La Mã', 300000, 'COMPLETED');

SELECT hotel_id, hotel_name FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY hotel_id, hotel_name
HAVING COUNT(booking_id)>=1 AND AVG(total_price) > 3000000;