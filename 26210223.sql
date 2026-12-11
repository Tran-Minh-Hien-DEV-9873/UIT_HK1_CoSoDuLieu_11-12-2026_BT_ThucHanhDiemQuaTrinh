-- Tran minh hien
-- MA SO SINH VIEN: 26210223
-- BÀI TẬP LÀM: 11/12/2026

CREATE DATABASE QuanLyBanHang;
GO

USE QuanLyBanHang;
GO

-- Tao Bang KhachHang
CREATE TABLE KHACHHANG
(
    MAKH    char(4) PRIMARY KEY,
    HOTEN   varchar(40),
    DCHI    varchar(50),
    SODT    varchar(20),
    NGSINH  smalldatetime,
    DOANHSO money,
    NGDK    smalldatetime,
    CMND    varchar(10)
);

-- 2. Bang nhan vien
-- Chua khai bao khoa chinh theo yeu cau de bai
CREATE TABLE NHANVIEN
(
    MANV char(4) NOT NULL,
    HOTEN varchar(40),
    SODT varchar(20),
    NGVL smalldatetime
);

-- 3. Bang san pham
CREATE TABLE SANPHAM
(
    MASP   char(4) PRIMARY KEY,
    TENSP  varchar(40),
    DVT    varchar(20),
    NUOCSX varchar(40),
    GIA    money
);

-- 4. Bang hoa don
-- Chua tao khoa ngoai MANV
CREATE TABLE HOADON
(
    SOHD   int PRIMARY KEY,
    NGHD   smalldatetime,
    MAKH   char(4) FOREIGN KEY REFERENCES KHACHHANG(MAKH),
    MANV   char(4),
    TRIGIA money
);

-- 5. Bang chi tiet hoa don
CREATE TABLE CTHD
(
    SOHD int FOREIGN KEY REFERENCES HOADON(SOHD),
    MASP char(4) FOREIGN KEY REFERENCES SANPHAM(MASP),
    SL   int,

    CONSTRAINT PK_CTHD PRIMARY KEY (SOHD, MASP)
);
GO



SELECT name
FROM sys.tables
ORDER BY name;


-- Bài 2.1. Thực hành có hướng dẫn (làm theo mẫu)
-- Yêu cầu 1: Thêm thuộc tính GHI_CHU vào bảng KHACHHANG

ALTER TABLE KHACHHANG
ADD GHI_CHU varchar(20);

-- Yêu cầu 2: Sửa kiểu dữ liệu GHI_CHU từ varchar(20) sang varchar(50)
ALTER TABLE KHACHHANG
ALTER COLUMN GHI_CHU varchar(50);

-- Yêu cầu 3: Thêm khóa chính NHANVIEN và khóa ngoại HOADON
-- Them khoa chinh cho NHANVIEN
ALTER TABLE NHANVIEN
ADD CONSTRAINT PK_NV PRIMARY KEY (MANV);

-- Them khoa ngoai cho HOADON
ALTER TABLE HOADON
ADD CONSTRAINT FK_HD_NV
FOREIGN KEY (MANV)
REFERENCES NHANVIEN(MANV);

-- Yêu cầu 4: Thêm ràng buộc CHECK và UNIQUE
-- Gia san pham phai >= 500
ALTER TABLE SANPHAM
ADD CONSTRAINT CK_GIA CHECK (GIA >= 500);

-- CMND khong duoc trung lap
ALTER TABLE KHACHHANG
ADD CONSTRAINT UQ_KH_CMND UNIQUE (CMND);
GO

-- Bài 2.2. Bài tập tự thực hiện (DDL)
-- Câu 2.1. Thêm thuộc tính LOAIKH có kiểu dữ liệu tinyint vào bảng KHACHHANG

ALTER TABLE KHACHHANG
ADD LOAIKH tinyint;

EXEC sp_help 'KHACHHANG';

-- Câu 2.2. Sửa kiểu dữ liệu của cột DCHI trong bảng KHACHHANG thành varchar(100)
ALTER TABLE KHACHHANG
ALTER COLUMN DCHI varchar(100);

--Câu 2.3. Xóa thuộc tính GHI_CHU vừa tạo ở Bài 2.1 khỏi bảng KHACHHANG
ALTER TABLE KHACHHANG
DROP COLUMN GHI_CHU;

-- Câu 2.4. Thêm ràng buộc CHECK cho cột DVT của bảng SANPHAM
-- Yêu cầu đề bài: DVT chỉ nhận một trong các giá trị 'cay', 'hop', 'cai', 'quyen', 'chuc'.

ALTER TABLE SANPHAM
ADD CONSTRAINT CK_DVT
CHECK (DVT IN ('cay', 'hop', 'cai', 'quyen', 'chuc'));

-- Câu 2.5. Thêm ràng buộc CHECK cho cột SL trong bảng CTHD phải lớn hơn hoặc bằng 1
ALTER TABLE CTHD
ADD CONSTRAINT CK_SL
CHECK (SL >= 1);

-- Câu 2.6. Thử thách xóa ràng buộc và bảng
CREATE TABLE TEST_BANG
(
    ID int PRIMARY KEY,
    MASP char(4),

    CONSTRAINT FK_TEST_SP
    FOREIGN KEY (MASP)
    REFERENCES SANPHAM(MASP)
);

ALTER TABLE TEST_BANG
DROP CONSTRAINT FK_TEST_SP;

DROP TABLE TEST_BANG;

SELECT name
FROM sys.tables
WHERE name = 'TEST_BANG';

-- PHẦN III. BƯỚC 3 – THÊM DỮ LIỆU MẪU VÀO CƠ SỞ DỮ LIỆU

SET DATEFORMAT dmy;
GO

INSERT INTO NHANVIEN (MANV, HOTEN, SODT, NGVL)
VALUES
('NV01', 'Nguyen Nhu Nhut', '0927345678', '13/04/2006'),
('NV02', 'Le Thi Phi Yen', '0987567390', '21/04/2006'),
('NV03', 'Nguyen Van B', '0997047382', '27/04/2006'),
('NV04', 'Ngo Thanh Tuan', '0913758498', '24/06/2006'),
('NV05', 'Nguyen Thi Truc Thanh', '0918590387', '20/07/2006');

-- check data 
SELECT * FROM NHANVIEN;

INSERT INTO KHACHHANG
(
    MAKH, HOTEN, DCHI, SODT,
    NGSINH, DOANHSO, NGDK, CMND
)
VALUES
(
    'KH01', 'Nguyen Van A',
    '731 Tran Hung Dao, Q5, TpHCM',
    '08823451', '22/10/1960',
    13060000, '22/07/2006', '079060001'
),
(
    'KH02', 'Tran Ngoc Han',
    '23/5 Nguyen Trai, Q5, TpHCM',
    '0908256478', '03/04/1974',
    280000, '30/07/2006', '079074002'
),
(
    'KH03', 'Tran Ngoc Linh',
    '45 Nguyen Canh Chan, Q1, TpHCM',
    '0938776266', '12/06/1980',
    3860000, '05/08/2006', '079080003'
),
(
    'KH04', 'Tran Minh Long',
    '50/34 Le Dai Hanh, Q10, TpHCM',
    '0917325476', '09/03/1965',
    250000, '02/10/2006', '079065004'
),
(
    'KH05', 'Le Nhat Minh',
    '34 Truong Dinh, Q3, TpHCM',
    '08246108', '10/03/1950',
    21000, '28/10/2006', '079050005'
);

-- check dataa
SELECT MAKH, HOTEN, DOANHSO, LOAIKH
FROM KHACHHANG;

INSERT INTO SANPHAM (MASP, TENSP, DVT, NUOCSX, GIA)
VALUES
('BC01', 'But chi', 'cay', 'Singapore', 3000),
('BC02', 'But chi', 'cay', 'Singapore', 5000),
('BB01', 'But bi', 'cay', 'Viet Nam', 5000),
('BB02', 'But bi', 'cay', 'Trung Quoc', 7000),
('BB03', 'But bi', 'hop', 'Thai Lan', 100000),
('TV01', 'Tap 100 giay mong', 'quyen', 'Trung Quoc', 2500),
('TV02', 'Tap 200 giay mong', 'quyen', 'Trung Quoc', 4500),
('ST01', 'So tay 500 trang', 'quyen', 'Trung Quoc', 40000),
('ST04', 'So tay', 'quyen', 'Thai Lan', 55000);

INSERT INTO HOADON (SOHD, NGHD, MAKH, MANV, TRIGIA)
VALUES
(1001, '23/07/2006', 'KH01', 'NV01', 320000),
(1002, '12/08/2006', 'KH01', 'NV02', 840000),
(1003, '23/08/2006', 'KH02', 'NV01', 100000),
(1004, '01/09/2006', 'KH02', 'NV01', 180000),
(1005, '20/10/2006', 'KH01', 'NV02', 3800000),
(1006, '16/10/2006', 'KH01', 'NV03', 2430000),
(1007, '28/10/2006', 'KH03', 'NV03', 510000),
(1008, '28/10/2006', 'KH01', 'NV03', 440000),
(1009, '28/10/2006', 'KH03', 'NV04', 200000),
(1010, '01/11/2006', 'KH01', 'NV01', 5200000);

INSERT INTO CTHD (SOHD, MASP, SL)
VALUES
(1001, 'TV02', 10),
(1001, 'ST01', 5),
(1001, 'BC01', 5),
(1002, 'BB01', 20),
(1002, 'BB02', 20),
(1003, 'BB03', 10),
(1004, 'TV01', 20),
(1004, 'TV02', 10),
(1005, 'TV01', 50),
(1006, 'ST01', 20);
GO

-- check dataa
SELECT 'NHANVIEN' AS TenBang, COUNT(*) AS SoDong
FROM NHANVIEN

UNION ALL

SELECT 'KHACHHANG', COUNT(*)
FROM KHACHHANG

UNION ALL

SELECT 'SANPHAM', COUNT(*)
FROM SANPHAM

UNION ALL

SELECT 'HOADON', COUNT(*)
FROM HOADON

UNION ALL

SELECT 'CTHD', COUNT(*)
FROM CTHD;

-- PHẦN IV. BÀI 3.1 – KIỂM TRA LỖI RÀNG BUỘC KHI INSERT
-- Lệnh 1: Kiểm tra ràng buộc CHECK
INSERT INTO SANPHAM
VALUES ('SP99', 'Thuoc ke', 'cai', 'Viet Nam', 200);

-- Lệnh 2: Kiểm tra ràng buộc UNIQUE
INSERT INTO KHACHHANG (MAKH, HOTEN, CMND)
VALUES ('KH99', 'Pham Van C', '079060001');

-- Lệnh 3: Kiểm tra ràng buộc FOREIGN KEY
INSERT INTO CTHD
VALUES (9999, 'BC01', 2);

-- PHẦN V. BƯỚC 4 – CẬP NHẬT VÀ XÓA DỮ LIỆU
-- Bài 4.1. Thực hành có hướng dẫn
-- Yêu cầu 1: Tạo bảng sao SANPHAM1 và KHACHHANG1
SELECT *
INTO SANPHAM1
FROM SANPHAM;

SELECT *
INTO KHACHHANG1
FROM KHACHHANG;

--Yêu cầu 2: Cập nhật số điện thoại của nhân viên NV03
UPDATE NHANVIEN
SET SODT = '0989999999'
WHERE MANV = 'NV03';

-- Yêu cầu 3: Tăng giá 5% đối với sản phẩm do Thai Lan sản xuất
UPDATE SANPHAM1
SET GIA = GIA * 1.05
WHERE NUOCSX = 'Thai Lan';
GO

-- PHẦN VI. BÀI 4.2 – BÀI TẬP TỰ THỰC HIỆN (UPDATE & DELETE)
-- Câu 4.1. Cập nhật họ tên nhân viên NV03 thành Nguyen Van Minh và ngày vào làm thành 01/05/2006

