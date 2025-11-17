-- bai 1 -------------------------------------------------------------------------
create database quanlythuvien;
use quanlythuvien;
CREATE TABLE TacGia (
    MaTacGia INT PRIMARY KEY AUTO_INCREMENT,
    TenTacGia VARCHAR(100) NOT NULL,
    QuocTich VARCHAR(50)
);

CREATE TABLE DocGia (
    MaDocGia INT PRIMARY KEY AUTO_INCREMENT,
    TenDocGia VARCHAR(100) NOT NULL,
    DiaChi VARCHAR(255),
    SoDienThoai VARCHAR(15) UNIQUE
);
 
 -- bai 2 ----------------------------------------------------------------------
 INSERT INTO TacGia (TenTacGia, QuocTich)
 VALUES
('Nguyễn Nhật Ánh', 'Việt Nam'),
('J.K. Rowling', 'Anh'),
('Haruki Murakami', 'Nhật Bản'),
('Dale Carnegie', 'Mỹ');

INSERT INTO DocGia (TenDocGia, DiaChi, SoDienThoai)
VALUES
('Nguyễn Văn A', '123 Đường ABC, Hà Nội', '0901234567'),
('Trần Thị B', '456 Đường XYZ, TP.HCM', '0912345678'),
('Lê Văn C', '789 Đường LMN, Đà Nẵng', '0923456789'),
('Phạm Thị D', '101 Đường QRS, Hà Nội', '0934567890'),
('Hoàng Văn E', '202 Đường UVW, Cần Thơ', '0945678901');

-- bai 3 --------------------------------------------------------------------
select *
from TacGia
where QuocTich = 'Việt Nam';

select *
from DocGia
where DiaChi LIKE 'Hà Nội';

select TenDocGia, SoDienThoai
from DocGia;

-- bai 4 ---------------------------------------------------------------------
UPDATE DocGia
SET DiaChi = '200 Đường XYZ, TP. Thủ Đức'
WHERE MaDocGia = 2;
DELETE from TacGia
where MaTacgia = 3;
SELECT * FROM DocGia WHERE MaDocGia = 2;
SELECT * FROM TacGia;

-- bai 5-------------------------------------------------------------------------
create table Sach (
MaSach INT PRIMARY KEY AUTO_INCREMENT,
TenSach varchar (200) NOT NULL,
NamXuatBan INT,
MaTacGia INT,
FOREIGN KEY (MaTacGia) REFERENCES TacGia(MaTacGia)
);
INSERT INTO Sach (TenSach, NamXuatBan, MaTacGia) 
VALUES
('Cho tôi xin một vé đi tuổi thơ', 2008, 1),
('Mắt biếc', 1990, 1),
('Harry Potter và Hòn đá Phù thủy', 1997, 2),
('Harry Potter và Phòng chứa Bí mật', 1998, 2),
('Đắc nhân tâm', 1936, 4);

-- bai 6------------------------------------------------------
select * 
from Sach
where NamXuatBan >=1990 and NamXuatBan <= 2000;
select *
FROM Sach
WHERE TenSach = 'Harry Potter và Hòn đá Phù thủy'
   OR TenSach = 'Harry Potter và Phòng chứa Bí mật';
SELECT *
FROM Sach
WHERE MaTacGia = 1 AND NamXuatBan > 2000;

-- bai 7-----------------------------------------------------------------

SELECT *
FROM Sach
ORDER BY NamXuatBan DESC;

SELECT *
FROM DocGia
ORDER BY TenDocGia ASC;

 CREATE TABLE PhieuMuon (
    MaPhieuMuon INT PRIMARY KEY AUTO_INCREMENT,
    NgayMuon DATE,
    NgayTra DATE,
    MaDocGia INT,
    MaSach INT,
    FOREIGN KEY (MaDocGia) REFERENCES DocGia(MaDocGia),
    FOREIGN KEY (MaSach) REFERENCES Sach(MaSach)
);

-- bài 8-----------------------------------------------------------------
ALTER TABLE Sach
ADD TrangThai VARCHAR(50);
UPDATE Sach
SET TrangThai = 'còn hàng'
WHERE NamXuatBan < 2000;
UPDATE Sach 
SET TrangThai = 'mới nhập'
WHERE NamXuatBan >= 2000;
-- bài 9 -------------------------------------------------------------------
INSERT INTO  PhieuMuon (MaDocGia, MaSach, NgayMuon, NgayTra)
values
(1, 1, '2024-01-10', '2024-01-25'),
(2, 3, '2024-02-15', NULL),
(1, 2, '2024-03-01', '2024-03-15'),
(3, 4, '2024-03-05', NULL),
(5, 5, '2024-04-20', '2024-05-01');
select *
from PhieuMuon
where MaDocGia = 1;

select *
from PhieuMuon
where NgayTra IS NULL;

-- bài 10-------------------------------------------------------------------
select *
from PhieuMuon
where MaDocGia = 1 AND NgayTra IS NULL;

DELETE FROM PhieuMuon
where MaDocGia =1;
DELETE FROM MaDocGia
where MaDocGia =1;
-- Kiểm tra số phiếu chưa trả
SELECT COUNT(*) AS SoPhieuChuaTra 
FROM PhieuMuon 
WHERE MaDocGia = 1 AND NgayTra IS NULL;


