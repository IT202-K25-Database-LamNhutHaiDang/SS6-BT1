CREATE DATABASE BookingDB;
USE BookingDB;

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(100),
    total_price DECIMAL(10,2),
    status VARCHAR(50)
);

INSERT INTO Bookings VALUES
(1, 'An', 'Ha Noi', 200, 'COMPLETED'),
(2, 'Binh', 'Ha Noi', 300, 'COMPLETED'),
(3, 'Cuong', 'Da Nang', 150, 'PENDING'),
(4, 'Dung', 'Da Nang', 400, 'COMPLETED'),
(5, 'Ha', 'HCM', 0, 'COMPLETED'),
(6, 'Lan', 'HCM', 600, 'COMPLETED');

-- ĐOẠN CODE SAI
/*
SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
AND SUM(total_price) > 0
GROUP BY city;
*/
-- Lỗi xảy ra vì:
-- WHERE chạy trước GROUP BY
-- Nhưng SUM(total_price) chỉ được tạo ra sau khi GROUP BY hoàn thành
-- Nên SQL báo lỗi vì WHERE không thể dùng hàm tổng hợp

-- CODE ĐÚNG

SELECT city,
       SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;

-- Giải thích:
-- WHERE:
-- lọc từng dòng dữ liệu trước
-- chỉ lấy booking có status = 'COMPLETED'

-- GROUP BY:
-- gom dữ liệu theo city

-- SUM(total_price):
-- tính tổng doanh thu từng thành phố

-- HAVING:
-- lọc các nhóm có doanh thu > 0