create database dulieunhanvien;
use dulieunhanvien;

create table nhan_vien(
manhanvien int primary key auto_increment,
hoten varchar(100),
phongban varchar(50),
luong int,
namsinh int
);
insert into nhan_vien (manhanvien, hoten, phongban, luong, namsinh) values
(1, 'Nguyễn Văn An', 'Kỹ thuật', 25000000, 1990),
(2, 'Trần Thị Bình', 'Kinh doanh', 18000000, 1992),
(3, 'Lê Văn Cường', 'Kỹ thuật', 30000000, 1988),
(4, 'Phạm Thị Dung', 'Nhân sự', 16000000, 1995),
(5, 'Hoàng Văn Giang', 'Kỹ thuật', 22000000, 1991),
(6, 'Vũ Thị Hà', 'Kinh doanh', 19000000, 1996),
(7, 'Nguyễn Minh Hùng', 'Kỹ thuật', 35000000, 1989),
(8, 'Đặng Thu Lan', 'Marketing', 21000000, 1994),
(9, 'Bùi Văn Kiên', 'Nhân sự', 17000000, 1997),
(10, 'Ngô Bảo Ngọc', 'Kinh doanh', 20000000, 1993);

select *
from nhan_vien 
where hoten like ' Nguyễn%';

SELECT * FROM nhan_vien 
WHERE luong BETWEEN 15000000 AND 20000000;

SELECT * FROM nhan_vien 
WHERE phongban IN ('Kinh doanh', 'Nhân sự');

SELECT COUNT(*) AS tongnhanvien 
FROM nhan_vien;

SELECT MAX(luong) AS luongcaonhat, MIN(luong) AS luongthapnhat 
FROM nhan_vien;

SELECT AVG(luong) AS luongtrungbinh 
FROM nhan_vien;

SELECT phongban, COUNT(*) AS soluong 
FROM nhan_vien 
GROUP BY phongban;

SELECT phongban, AVG(luong) AS luongtrungbinh
FROM nhan_vien 
GROUP BY phongban;

SELECT phongban, COUNT(*) AS soluong 
FROM nhan_vien 
GROUP BY phongban 
HAVING COUNT(*) > 3;

SELECT * FROM nhan_vien 
ORDER BY luong DESC 
LIMIT 3;
 