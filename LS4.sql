-- Tiêu chí             			OR            					IN
-- code sạch            			Dài lặp lại nhiều            	Gọn dễ đọc
-- Khả năng mở rộng            		Không tốt            			Tốt
-- Hiệu năng biên dịch            	Như nhau            			Như nhau

create database orders_manager;
use orders_manager;

CREATE TABLE ORDERS (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100),
    total_amount INT,
    status VARCHAR(20),
    reason VARCHAR(50)
);


INSERT INTO ORDERS (customer_name, total_amount, status, reason) VALUES
('An', 120000, 'FAILED', 'KHACH_HUY'),
('Binh', 150000, 'FAILED', NULL),
('Chi', 200000, 'FAILED', 'KHONG_CO_TAI_XE'),
('Dung', 175000, 'FAILED', NULL),
('Em', 90000, 'SUCCESS', NULL),

('Giang', 110000, 'FAILED', 'KHACH_HUY'),
('Huy', 130000, 'FAILED', 'QUAN_DONG_CUA'),
('Khanh', 220000, 'FAILED', 'KHONG_CO_TAI_XE'),
('Linh', 80000, 'FAILED', 'BOM_HANG'),
('Minh', 99000, 'SUCCESS', NULL),

('Nam', 145000, 'FAILED', 'KHACH_HUY'),
('Oanh', 210000, 'FAILED', 'QUAN_DONG_CUA'),
('Phuc', 170000, 'FAILED', 'KHONG_CO_TAI_XE'),
('Quang', 160000, 'FAILED', 'BOM_HANG'),
('Trang', 125000, 'SUCCESS', NULL);




SELECT * FROM ORDERS
WHERE reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');