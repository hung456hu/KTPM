/* =========================
   RESET DATABASE
   ========================= */
USE master;
GO

IF DB_ID('KTPM') IS NOT NULL
BEGIN
    ALTER DATABASE KTPM SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE KTPM;
END
GO

CREATE DATABASE KTPM;
GO

USE KTPM;
GO

/* =========================
   DROP VIEW (nếu có)
   ========================= */
IF OBJECT_ID('ViewHoSo', 'V') IS NOT NULL DROP VIEW ViewHoSo;
IF OBJECT_ID('ViewDonVi', 'V') IS NOT NULL DROP VIEW ViewDonVi;
GO

/* =========================
   DROP TABLE (theo thứ tự FK)
   ========================= */
IF OBJECT_ID('TaiKhoan', 'U') IS NOT NULL DROP TABLE TaiKhoan;
IF OBJECT_ID('Quyen', 'U') IS NOT NULL DROP TABLE Quyen;
IF OBJECT_ID('HoSo', 'U') IS NOT NULL DROP TABLE HoSo;

IF OBJECT_ID('DonVi', 'U') IS NOT NULL DROP TABLE DonVi;
IF OBJECT_ID('TenHanhChinh', 'U') IS NOT NULL DROP TABLE TenHanhChinh;
IF OBJECT_ID('HanhChinh', 'U') IS NOT NULL DROP TABLE HanhChinh;

IF OBJECT_ID('GiongCay', 'U') IS NOT NULL DROP TABLE GiongCay;
GO

/* =========================
   TABLE: HoSo
   ========================= */
CREATE TABLE HoSo (
    Id INT IDENTITY PRIMARY KEY,
    Ten NVARCHAR(50),
    SDT VARCHAR(50),
    Email VARCHAR(50),
    Ext TEXT
);
GO

INSERT INTO HoSo VALUES
(N'Vũ Song Tùng', '0989154248', 'tung.vusong@hust.edu.vn', NULL),
(N'Đào Lê Thu Thảo', '0989708960', 'thao.daolethu@hust.edu.vn', NULL);
GO

/* =========================
   TABLE: Quyen
   ========================= */
CREATE TABLE Quyen (
    Id INT IDENTITY PRIMARY KEY,
    Ten NVARCHAR(50),
    Ext VARCHAR(50)
);
GO

INSERT INTO Quyen VALUES
(N'Lập trình viên', 'Developer'),
(N'Quản trị hệ thống', 'Admin'),
(N'Cán bộ nghiệp vụ', 'Staff');
GO

/* =========================
   TABLE: TaiKhoan
   ========================= */
CREATE TABLE TaiKhoan (
    Ten VARCHAR(50) PRIMARY KEY,
    MatKhau VARCHAR(255),
    QuyenId INT,
    HoSoId INT,
    CONSTRAINT FK_TK_Quyen FOREIGN KEY (QuyenId) REFERENCES Quyen(Id),
    CONSTRAINT FK_TK_HoSo FOREIGN KEY (HoSoId) REFERENCES HoSo(Id)
);
GO

INSERT INTO TaiKhoan VALUES
('dev', '1234', 1, NULL),
('admin', '1234', 2, NULL),
('0989154248', '1234', 3, 1),
('0989708960', '1234', 3, 2);
GO

/* =========================
   VIEW: ViewHoSo
   ========================= */
CREATE VIEW ViewHoSo AS
SELECT 
    HoSo.*,
    TaiKhoan.Ten AS TenDangNhap,
    TaiKhoan.MatKhau,
    TaiKhoan.QuyenId,
    Quyen.Ten AS Quyen
FROM TaiKhoan
JOIN Quyen ON TaiKhoan.QuyenId = Quyen.Id
JOIN HoSo ON TaiKhoan.HoSoId = HoSo.Id;
GO

/* =========================
   TABLE: HanhChinh
   ========================= */
CREATE TABLE HanhChinh (
    Id INT IDENTITY PRIMARY KEY,
    Ten NVARCHAR(50),
    TrucThuocId INT NULL,
    CONSTRAINT FK_HC_PARENT FOREIGN KEY (TrucThuocId) REFERENCES HanhChinh(Id)
);
GO

INSERT INTO HanhChinh VALUES
(N'Tỉnh/Thành', NULL),
(N'Quận/Huyện', 1),
(N'Phường/Xã', 2),
(N'Tổ/Thôn', 3);
GO

/* =========================
   TABLE: TenHanhChinh
   ========================= */
CREATE TABLE TenHanhChinh (
    Ten NVARCHAR(50)
);
GO

INSERT INTO TenHanhChinh VALUES
(N'Ấp'), (N'Bản'), (N'Buôn'), (N'Huyện'), (N'Làng'),
(N'Phường'), (N'Quận'), (N'Sóc'), (N'Thành phố'),
(N'Thị xã'), (N'Thị trấn'), (N'Thôn'), (N'Tỉnh'),
(N'Tổ'), (N'Xã');
GO

/* =========================
   TABLE: DonVi
   ========================= */
CREATE TABLE DonVi (
    Id INT IDENTITY PRIMARY KEY,
    Ten NVARCHAR(50),
    HanhChinhId INT,
    TenHanhChinh NVARCHAR(50),
    TrucThuocId INT NULL,
    CONSTRAINT FK_DV_HC FOREIGN KEY (HanhChinhId) REFERENCES HanhChinh(Id),
    CONSTRAINT FK_DV_PARENT FOREIGN KEY (TrucThuocId) REFERENCES DonVi(Id)
);
GO

INSERT INTO DonVi VALUES
(N'Hà Nội', 1, N'Thành phố', NULL),
(N'Hai Bà Trưng', 2, N'Quận', 1),
(N'Bách Khoa', 3, N'Phường', 2),
(N'Đồng Tâm', 3, N'Phường', 2),
(N'Thái Bình', 1, N'Tỉnh', NULL),
(N'Thái Thụy', 2, N'Huyện', 5),
(N'Thụy Hải', 3, N'Xã', 6),
(N'Thụy Xuân', 3, N'Xã', 6);
GO

/* =========================
   VIEW: ViewDonVi
   ========================= */
CREATE VIEW ViewDonVi AS
SELECT 
    T.*,
    DV.Ten AS TrucThuoc
FROM (
    SELECT 
        DonVi.*,
        HanhChinh.Ten AS Cap
    FROM DonVi
    JOIN HanhChinh ON DonVi.HanhChinhId = HanhChinh.Id
) AS T
LEFT JOIN DonVi DV ON T.TrucThuocId = DV.Id;
GO

/* =========================
   TABLE: GiongCay
   ========================= */
CREATE TABLE GiongCay (
    Id INT IDENTITY PRIMARY KEY,
    Ten NVARCHAR(50),
    Nguon NVARCHAR(255)
);
GO

INSERT INTO GiongCay VALUES
(N'Vải', N'Hải Dương'),
(N'Nhãn', N'Hưng Yên'),
(N'Mít', N'Nam Định'),
(N'Dừa', N'Phú Xuyên');
GO

/* =========================
   TEST
   ========================= */
SELECT * FROM ViewHoSo;
SELECT * FROM ViewDonVi;
SELECT * FROM GiongCay;
GO
