CREATE DATABASE DB_CN1;
GO
USE DB_CN1;
GO

-- ===========================
--  TABLE: DAT HANG (CN1)
-- ===========================
CREATE TABLE DatHang (
                         MasoDDH nchar(8) PRIMARY KEY,
                         NGAY datetime DEFAULT GETDATE(),
                         NhaCC nvarchar(100),
                         MANV int NOT NULL,         -- reference to DB_TRUNG_TAM
                         MAKHO nchar(4) NOT NULL    -- reference to DB_TRUNG_TAM
);
GO

-- ===========================
--  TABLE: CTDDH
-- ===========================
CREATE TABLE CTDDH (
                       MasoDDH nchar(8),
                       MAVT nchar(4),
                       SOLUONG int CHECK (SOLUONG > 0),
                       DONGIA float CHECK (DONGIA > 0),
                       PRIMARY KEY (MasoDDH, MAVT)
);
GO

-- ===========================
--  TABLE: PHIEU NHAP
-- ===========================
CREATE TABLE PhieuNhap (
                           MAPN nchar(8) PRIMARY KEY,
                           NGAY datetime DEFAULT GETDATE(),
                           MasoDDH nchar(8) UNIQUE NOT NULL,
                           MANV int NOT NULL,
                           MAKHO nchar(4) NOT NULL
);
GO

-- ===========================
--  TABLE: CHI TIET PHIEU NHAP
-- ===========================
CREATE TABLE CTPN (
                      MAPN nchar(8),
                      MAVT nchar(4),
                      SOLUONG int CHECK (SOLUONG > 0),
                      DONGIA float CHECK (DONGIA >= 0),
                      PRIMARY KEY (MAPN, MAVT)
);
GO

-- ===========================
--  TABLE: PHIEU XUAT
-- ===========================
CREATE TABLE PhieuXuat (
                           MAPX nchar(8) PRIMARY KEY,
                           NGAY datetime DEFAULT GETDATE(),
                           HOTENKH nvarchar(100),
                           MANV int NOT NULL,
                           MAKHO nchar(4) NOT NULL
);
GO

-- ===========================
--  TABLE: CHI TIET PHIEU XUAT
-- ===========================
CREATE TABLE CTPX (
                      MAPX nchar(8),
                      MAVT nchar(4),
                      SOLUONG int CHECK (SOLUONG > 0),
                      DONGIA float CHECK (DONGIA >= 0),
                      PRIMARY KEY (MAPX, MAVT)
);
GO
