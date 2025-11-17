CREATE DATABASE DB_TRUNG_TAM;
GO
USE DB_TRUNG_TAM;
GO

-- ===========================
--  TABLE: CHI NHANH
-- ===========================
CREATE TABLE ChiNhanh (
                          MACN nchar(10) PRIMARY KEY,
                          TenCN nvarchar(100) UNIQUE NOT NULL,
                          DiaChi nvarchar(100),
                          SoDT nvarchar(15)
);
GO

-- ===========================
--  TABLE: NHAN VIEN
-- ===========================
CREATE TABLE NhanVien (
                          MANV INT PRIMARY KEY,
                          HO nvarchar(40),
                          TEN nvarchar(10),
                          DIACHI nvarchar(100),
                          NGAYSINH datetime,
                          LUONG float CHECK (LUONG >= 4000000),
                          MACN nchar(10) NOT NULL,
                          FOREIGN KEY (MACN) REFERENCES ChiNhanh(MACN)
);
GO

-- ===========================
--  TABLE: KHO
-- ===========================
CREATE TABLE Kho (
                     MAKHO nchar(4) PRIMARY KEY,
                     TENKHO nvarchar(30) UNIQUE NOT NULL,
                     DIACHI nvarchar(100),
                     MACN nchar(10) NOT NULL,
                     FOREIGN KEY (MACN) REFERENCES ChiNhanh(MACN)
);
GO
