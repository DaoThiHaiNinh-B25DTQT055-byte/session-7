CREATE DATABASE session07;
USE session07;
-- BTTH
CREATE TABLE Nhan_Vien(
 ID INT PRIMARY KEY,
 Ho_ten VARCHAR(100),
 Phong_ban VARCHAR(50),
 Luong INT,
 Nam_sinh INT
);

INSERT INTO Nhan_vien (ID, Ho_ten, Phong_ban, Luong, Nam_sinh)
VALUES (1, 'Nguyễn Văn An', 'Kỹ thuật', 25000000, 1990),
(2, 'Trần Thị Bình', 'Kinh doanh', 18000000, 1992),
(3, 'Lê Văn Cường', 'Kỹ thuật', 30000000, 1988),
(4, 'Phạm Thị Dung', 'Nhân sự', 16000000, 1995),
(5, 'Hoàng Văn Giang', 'Kỹ thuật', 22000000, 1991),
(6, 'Vũ Thị Hà', 'Kinh doanh', 19000000, 1996),
(7, 'Nguyễn Minh Hùng', 'Kỹ thuật', 35000000, 1989),
(8, 'Đặng Thu Lan', 'Marketing', 21000000, 1994),
(9, 'Bùi Văn Kiên', 'Nhân sự', 17000000, 1997),
(10, 'Ngô Bảo Ngọc', 'Kinh doanh', 20000000, 1993);

-- phan 1
SELECT *
FROM Nhan_vien
WHERE Ho_ten LIKE 'Nguyễn%';

SELECT *
FROM Nhan_vien
WHERE Luong BETWEEN 15000000 AND 20000000;

SELECT *
FROM Nhan_vien
WHERE Phong_ban IN ('Kinh doanh', 'Nhân sự');

-- phan 2
SELECT COUNT(*) AS 'Tổng nhân viên'
FROM Nhan_vien;

SELECT
MAX(Luong) AS 'Lương cao nhất',
MIN(Luong) AS 'Lương thấp nhất'
FROM Nhan_vien;

SELECT AVG(Luong) AS 'Lương trung bình'
FROM Nhan_vien;

-- phan 3
SELECT Phong_ban, COUNT(*) AS 'Số lượng'
FROM Nhan_vien
GROUP BY Phong_ban;

SELECT Phong_ban, AVG(luong) AS 'Lương trung bình'
FROM Nhan_vien
GROUP BY Phong_ban;

SELECT Phong_ban, COUNT(*) AS 'Số lượng'
FROM Nhan_vien
GROUP BY Phong_ban
HAVING COUNT(*) > 3;

SELECT *
FROM Nhan_vien
ORDER BY Luong DESC
LIMIT 3;

-- Bai 1
CREATE TABLE San_pham(
 ID INT PRIMARY KEY,
 Ten_san_pham VARCHAR(255),
 Danh_muc VARCHAR(100),
 Gia_ban INT,
 So_luong_ton INT
);

INSERT INTO San_pham (ID, Ten_san_pham, Danh_muc, Gia_ban, So_luong_ton)
VALUES(1, 'Laptop Dell XPS 13', 'Laptop', 28000000, 15),
(2, 'iPhone 14 Pro Max', 'Điện thoại', 32000000, 30),
(3, 'Bàn phím cơ Logitech', 'Phụ kiện', 2500000, 50),
(4, 'Laptop MacBook Air M2', 'Laptop', 29500000, 20),
(5, 'Samsung Galaxy S23 Ultra', 'Điện thoại', 26000000, 25),
(6, 'Chuột không dây Fuhlen', 'Phụ kiện', 450000, 100),
(7, 'Tai nghe Sony WH-1000XM5', 'Phụ kiện', 8500000, 40),
(8, 'Laptop HP Envy 15', 'Laptop', 24000000, 18);

SELECT *
FROM San_pham
WHERE Gia_ban BETWEEN 20000000 AND 30000000;

SELECT *
FROM San_pham
WHERE Ten_san_pham LIKE '%laptop%';

SELECT COUNT(*) AS So_luong_phu_kien
FROM San_pham
WHERE Danh_muc = 'Phu kien';

SELECT *
FROM San_pham
ORDER BY Gia_ban DESC
LIMIT 3;

-- bai 2
CREATE TABLE Sach(
 ID INT PRIMARY KEY,
 Tieu_de VARCHAR(255),
 Tac_gia VARCHAR(255),
 The_loai VARCHAR(100),
 Nam_xuat_ban INT,
 Trang_thai VARCHAR(50)
);

INSERT INTO Sach (ID, Tieu_de, Tac_gia, The_loai, Nam_xuat_ban, Trang_thai)
VALUES(1, 'Dế Mèn phiêu lưu ký', 'Tô Hoài', 'Văn học', 1941, 'Có sẵn'),
(2, 'Cho tôi xin một vé đi tuổi thơ', 'Nguyễn Nhật Ánh', 'Văn học', 2008, 'Đã mượn'),
(3, 'Số đỏ', 'Vũ Trọng Phụng', 'Tiểu thuyết', 1936, 'Có sẵn'),
(4, 'Nhà giả kim', 'Paulo Coelho', 'Tiểu thuyết', 1988, 'Có sẵn'),
(5, 'Mắt biếc', 'Nguyễn Nhật Ánh', 'Văn học', 1990, 'Đã mượn'),
(6, 'Trên đường băng', 'Tony Buổi Sáng', 'Kỹ năng sống', 2015, 'Có sẵn'),
(7, 'Đắc nhân tâm', 'Dale Carnegie', 'Kỹ năng sống', 1936, 'Có sẵn');

SELECT *
FROM Sach
WHERE Tac_gia LIKE 'Nguyễn Nhật Ánh';

SELECT *
FROM Sach
WHERE The_loai IN ('Văn học','Tiểu thuyết');

SELECT COUNT(*) AS So_luong_sach
FROM Sach
WHERE Trang_thai LIKE 'Đã mượn';

SELECT *
FROM Sach
ORDER BY Nam_xuat_ban DESC
LIMIT 2;

-- bai 3
CREATE TABLE Phim(
 ID INT PRIMARY KEY,
 Tieu_de VARCHAR(255),
 Dao_dien VARCHAR(255),
 Nam_phat_hanh INT,
 The_loai VARCHAR(100),
 Diem_danh_gia DECIMAL(3,1)
);

INSERT INTO Phim (ID, Tieu_de, Dao_dien, Nam_phat_hanh, The_loai, Diem_danh_gia)
VALUES (1, 'Inception', 'Christopher Nolan', 2010, 'Khoa học viễn tưởng', 8.8),
(2, 'The Dark Knight', 'Christopher Nolan', 2008, 'Hành động', 9.0),
(3, 'Parasite', 'Bong Joon Ho', 2019, 'Tâm lý', 8.5),
(4, 'Mắt Biếc', 'Victor Vũ', 2019, 'Lãng mạn', 7.8),
(5, 'Interstellar', 'Christopher Nolan', 2014, 'Khoa học viễn tưởng', 8.6),
(6, 'Avengers: Endgame', 'Anthony Russo', 2019, 'Hành động', 8.4),
(7, 'Joker', 'Todd Phillips', 2019, 'Tâm lý', 8.4);

SELECT *
FROM Phim
WHERE Dao_dien LIKE 'Christopher Nolan';

SELECT *
FROM Phim
WHERE Nam_phat_hanh BETWEEN 2010 AND 2019;

SELECT AVG(Diem_danh_gia) AS Diem_danh_gia_trung_binh
FROM Phim
GROUP BY Diem_danh_gia;

SELECT *
FROM Phim
ORDER BY Diem_danh_gia DESC
LIMIT 3;

-- bai 4
CREATE TABLE Mon_an(
 ID INT PRIMARY KEY,
 Ten_mon VARCHAR(255),
 Danh_muc VARCHAR(100),
 Gia_tien INT,
 Trang_thai_phuc_vu VARCHAR(50)
);

INSERT INTO Mon_an (ID, Ten_mon, Danh_muc, Gia_tien, Trang_thai_phuc_vu)
VALUES (1, 'Phở Bò Tái', 'Món chính', 50000, 'Đang phục vụ'),
(2, 'Cơm Gà Xối Mỡ', 'Món chính', 45000, 'Đang phục vụ'),
(3, 'Gỏi Cuốn Tôm Thịt', 'Khai vị', 30000, 'Đang phục vụ'),
(4, 'Bún Bò Huế', 'Món chính', 55000, 'Tạm ngưng'),
(5, 'Nước Cam Ép', 'Đồ uống', 25000, 'Đang phục vụ'),
(6, 'Chè Hạt Sen', 'Tráng miệng', 20000, 'Đang phục vụ'),
(7, 'Cà Phê Sữa Đá', 'Đồ uống', 22000, 'Đang phục vụ'),
(8, 'Bò Lúc Lắc', 'Món chính', 70000, 'Đang phục vụ');

SELECT *
FROM Mon_an
WHERE Danh_muc IN ('Món chính','Khai vị');

SELECT *
FROM mon_an
WHERE gia_tien = (
    SELECT MIN(gia_tien)
    FROM mon_an
    WHERE trang_thai_phuc_vu = 'Đang phục vụ'
);

SELECT *
FROM mon_an
WHERE ten_mon LIKE '%Bò%';

SELECT *
FROM mon_an
ORDER BY gia_tien ASC
LIMIT 3;

-- bai 5
CREATE TABLE orders (
 order_id INT PRIMARY KEY,
 customer_id INT,
 categories VARCHAR(100),
 total_price INT,
 order_time DATE,
 order_status VARCHAR(50) CHECK(order_status IN ('Hoan thanh', 'Da huy'))
);

INSERT INTO orders (order_id, customer_id, categories, total_price, order_time, order_status)
VALUES (1, 101, 'Dien tu', 15000000, '2023-01-15', 'Hoan thanh'),
(2, 102, 'Thoi trang', 2500000, '2023-01-20', 'Hoan thanh'),
(3, 101, 'Dien tu', 8000000, '2023-02-10', 'Hoan thanh'),
(4, 103, 'Gia dung', 5000000, '2023-02-12', 'Da huy'),
(5, 102, 'Thoi trang', 3000000, '2023-03-05', 'Hoan thanh'),
(6, 101, 'Gia dung', 4500000, '2023-03-08', 'Hoan thanh'),
(7, 104, 'Dien tu', 22000000, '2023-04-18', 'Hoan thanh'),
(8, 103, 'Thoi trang', 1800000, '2023-04-22', 'Hoan thanh'),
(9, 102, 'Dien tu', 12000000, '2022-12-10', 'Hoan thanh');

SELECT customer_id, SUM(total_price) AS total_spending
FROM orders
GROUP BY customer_id
ORDER BY total_spending DESC;

SELECT categories,
COUNT(*) AS order_count
FROM orders
GROUP BY categories;

SELECT customer_id 
FROM orders
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT categories, SUM(total_price) AS total_spending
FROM orders
WHERE order_status LIKE 'Hoan thanh'
GROUP BY categories
HAVING SUM(total_price) > 10000000;
-- tinh doanh thu theo tung ngay
	 -- nhom theo ngay dat
     -- tinh tong tien theo tung nhom
SELECT order_id, SUM(total_price) AS 'doanh thu'
FROM orders
GROUP BY order_time;
-- dem so don hang theo tung trang thai
	-- nhom theo trang thai
    -- dem so don hang theo tung nhom trang thai
SELECT order_status, COUNT(order_id)
FROM orders
GROUP BY order_status;

-- bai 6
CREATE TABLE nhat_ky_nguoi_dung(
 id_nhat_ky INT PRIMARY KEY,
 id_nguoi_dung INT,
 id_bai_viet INT,
 chuyen_muc VARCHAR(100),
 thoi_gian_doc_giay INT,
 ngay_ghi_nhat_ky DATE
);

INSERT INTO nhat_ky_nguoi_dung (id_nhat_ky, id_nguoi_dung, id_bai_viet, chuyen_muc, thoi_gian_doc_giay, ngay_ghi_nhat_ky)
VALUES (1, 1, 101, 'Lap trinh', 300, '2023-10-01'),
(2, 2, 102, 'Thiet ke', 180, '2023-10-01'),
(3, 1, 103, 'Lap trinh', 450, '2023-10-02'),
(4, 3, 104, 'Bao mat', 600, '2023-10-03'),
(5, 2, 101, 'Lap trinh', 240, '2023-10-03'),
(6, 1, 104, 'Bao mat', 500, '2023-10-04'),
(7, 4, 102, 'Thiet ke', 120, '2023-10-04'),
(8, 3, 101, 'Lap trinh', 320, '2023-10-05'),
(9, 2, 105, 'Thiet ke', 200, '2023-10-05');

SELECT id_nguoi_dung,
SUM(thoi_gian_doc_giay) AS tong_thoi_gian_doc
FROM nhat_ky_nguoi_dung
GROUP BY id_nguoi_dung
ORDER BY tong_thoi_gian_doc DESC;

SELECT chuyen_muc,
COUNT(*) AS so_luot_doc
FROM nhat_ky_nguoi_dung
GROUP BY chuyen_muc;

 SELECT id_bai_viet
 FROM nhat_ky_nguoi_dung
 GROUP BY id_bai_viet
 HAVING COUNT(DISTINCT id_nguoi_dung) > 1;
 
 SELECT id_nguoi_dung,
 AVG(thoi_gian_doc_giay) AS thoi_gian_trung_binh
 FROM nhat_ky_nguoi_dung
 GROUP BY id_nguoi_dung
 HAVING AVG(thoi_gian_doc_giay) > 350;

-- bai 7
use quanlythuvien;
create table giao_dich(
	id_giao_dich INT PRIMARY KEY,
	id_khach_hang INT,
	id_san_pham INT,
	ten_san_pham VARCHAR(255),
	danh_muc VARCHAR(100),
	so_luong INT,
	don_gia INT,
	ngay_giao_dich DATE,
	khu_vuc VARCHAR(100) 
);
insert into giao_dich
values(1, 101, 1, 'Laptop A', 'Dien tu', 1, 20000000, '2023-01-15', 'Ha Noi'),
	(2, 102, 2, 'Dien thoai B', 'Dien tu', 2, 15000000, '2023-02-20', 'TP.HCM'),
	(3, 101, 3, 'Ao so mi C', 'Thoi trang', 5, 500000, '2023-03-10', 'Ha Noi'),
	(4, 103, 1, 'Laptop A', 'Dien tu', 1, 20000000, '2023-03-12', 'Da Nang'),
	(5, 102, 4, 'Quan jean D', 'Thoi trang', 3, 700000, '2023-04-05', 'TP.HCM'),
	(6, 101, 2, 'Dien thoai B', 'Dien tu', 1, 15000000, '2023-05-08', 'Ha Noi'),
	(7, 104, 5, 'Noi com dien E', 'Gia dung', 2, 2000000, '2023-05-18', 'TP.HCM'),
	(8, 103, 3, 'Ao so mi C', 'Thoi trang', 10, 500000, '2023-06-22', 'Da Nang'),
	(9, 102, 1, 'Laptop A', 'Dien tu', 1, 21000000, '2023-07-10', 'TP.HCM'),
	(10, 105, 6, 'May xay sinh to F', 'Gia dung', 1, 1500000, '2022-12-01', 'Ha Noi'),
	(11, 101, 4, 'Quan jean D', 'Thoi trang', 2, 700000, '2023-08-15', 'Ha Noi');

    select h.id_khach_hang, sum(h.so_luong*h.don_gia) as tong_chi_tieu_2023
    from giao_dich h
    where h.ngay_giao_dich like '%2023%'
    group by h.id_khach_hang
    having sum(h.so_luong*h.don_gia)> 30000000;

    select h.khu_vuc, sum(so_luong) as tong_so_luong, sum(so_luong*h.don_gia) as tong_doanh_thu
    from giao_dich h
    where h.ten_san_pham like 'Laptop A'
    group by h.khu_vuc
    having SUM(h.so_luong) >= 1;

    select h.danh_muc, avg(h.so_luong * h.don_gia) as gia_tri_trung_binh
    from giao_dich h 
    where h.khu_vuc like '%TP.HCM%'
    group by h.danh_muc
    having avg(h.so_luong * h.don_gia)>5000000;

    select h.id_khach_hang
    from giao_dich h
    where h.ngay_giao_dich like '%2023%'
    group by h.id_khach_hang
    having COUNT(DISTINCT h.danh_muc)>=2;