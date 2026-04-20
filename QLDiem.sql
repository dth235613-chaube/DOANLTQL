USE QLDiem; -- Đảm bảo bạn đang sử dụng đúng tên cơ sở dữ liệu

-- Xóa dữ liệu từ các bảng phụ thuộc trước
DELETE FROM ChiTietBangDiem;
DELETE FROM BangDiem;
DELETE FROM TaiKhoan;
DELETE FROM SinhVien;
DELETE FROM MonHoc;
DELETE FROM Khoa;


-- Reset identity cho các bảng có IDENTITY
IF EXISTS (SELECT * FROM sys.identity_columns WHERE OBJECT_NAME(OBJECT_ID) = 'ChiTietBangDiem' AND last_value IS NOT NULL)
    DBCC CHECKIDENT('ChiTietBangDiem', RESEED, 0);

IF EXISTS (SELECT * FROM sys.identity_columns WHERE OBJECT_NAME(OBJECT_ID) = 'BangDiem' AND last_value IS NOT NULL)
    DBCC CHECKIDENT('BangDiem', RESEED, 0);

IF EXISTS (SELECT * FROM sys.identity_columns WHERE OBJECT_NAME(OBJECT_ID) = 'SinhVien' AND last_value IS NOT NULL)
    DBCC CHECKIDENT('SinhVien', RESEED, 0);

IF EXISTS (SELECT * FROM sys.identity_columns WHERE OBJECT_NAME(OBJECT_ID) = 'MonHoc' AND last_value IS NOT NULL)
    DBCC CHECKIDENT('MonHoc', RESEED, 0);

IF EXISTS (SELECT * FROM sys.identity_columns WHERE OBJECT_NAME(OBJECT_ID) = 'Khoa' AND last_value IS NOT NULL)
    DBCC CHECKIDENT('Khoa', RESEED, 0);

SET IDENTITY_INSERT Khoa ON;
INSERT INTO Khoa (ID, TenKhoa)
VALUES 
(1, N'Công nghệ thông tin'),
(2, N'Kinh tế'),
(3, N'Ngoại ngữ');
SET IDENTITY_INSERT Khoa OFF;

SET IDENTITY_INSERT SinhVien ON;
INSERT INTO SinhVien (ID, HoTenSV, NgaySinh, GioiTinh, DiaChi, DienThoai, Lop, GhiChu, KhoaID)
VALUES 
(1, N'Nguyễn Văn A', '2002-03-15', N'Nam', N'Hà Nội', '0901234567', 'CNTT1', NULL, 1),
(2, N'Lê Thị B', '2003-07-20', N'Nữ', N'Hồ Chí Minh', '0912345678', 'CNTT2', NULL, 1),
(3, N'Trần Văn C', '2002-11-02', N'Nam', N'Đà Nẵng', '0987654321', 'KT1', NULL, 2),
(4, N'Phạm Văn D', '2003-01-10', N'Nam', N'Hải Phòng', '0901122334', 'CNTT3', NULL, 1),
(5, N'Hoàng Thị E', '2002-12-25', N'Nữ', N'Huế', '0911222333', 'CNTT3', NULL, 1),
(6, N'Đỗ Văn F', '2003-05-05', N'Nam', N'Bắc Ninh', '0903344556', 'KT2', NULL, 2),
(7, N'Ngô Thị G', '2002-07-17', N'Nữ', N'Nghệ An', '0933344556', 'KT1', NULL, 2),
(8, N'Trịnh Văn H', '2003-03-03', N'Nam', N'Thanh Hóa', '0945566778', 'NN1', NULL, 3),
(9, N'Vũ Thị I', '2002-10-10', N'Nữ', N'Hà Tĩnh', '0956677889', 'NN2', NULL, 3),
(10, N'Lý Văn J', '2003-09-09', N'Nam', N'Ninh Bình', '0967788990', 'CNTT1', NULL, 1),
(11, N'Tạ Thị K', '2002-08-08', N'Nữ', N'Quảng Bình', '0978899001', 'KT2', NULL, 2),
(12, N'Bùi Văn L', '2003-04-14', N'Nam', N'Nam Định', '0989900112', 'CNTT2', NULL, 1),
(13, N'Tống Thị M', '2002-06-06', N'Nữ', N'Hà Nam', '0990011223', 'NN1', NULL, 3);
SET IDENTITY_INSERT SinhVien OFF;

SET IDENTITY_INSERT MonHoc ON;
INSERT INTO MonHoc (ID, TenMH, SoTinChi)
VALUES 
(1, N'Cơ sở dữ liệu', 3),
(2, N'Lập trình C#', 3),
(3, N'Tiếng Anh chuyên ngành', 2),
(4, N'Trí tuệ nhân tạo', 3),
(5, N'Phân tích dữ liệu', 3),
(6, N'Mạng máy tính', 3),
(7, N'Kỹ thuật lập trình', 3),
(8, N'Hệ điều hành', 3),
(9, N'Phát triển phần mềm', 3);
SET IDENTITY_INSERT MonHoc OFF;

SET IDENTITY_INSERT BangDiem ON;
INSERT INTO BangDiem (ID, HocKy, NamHoc, NgayNhapDiem, SinhVienID)
VALUES 
(1, 'HK1', '2024-2025', GETDATE(), 1),
(2, 'HK1', '2024-2025', GETDATE(), 2),
(3, 'HK1', '2024-2025', GETDATE(), 4),
(4, 'HK1', '2024-2025', GETDATE(), 5),
(5, 'HK1', '2024-2025', GETDATE(), 6),
(6, 'HK1', '2024-2025', GETDATE(), 7),
(7, 'HK1', '2024-2025', GETDATE(), 8),
(8, 'HK1', '2024-2025', GETDATE(), 9),
(9, 'HK1', '2024-2025', GETDATE(), 10),
(10, 'HK1', '2024-2025', GETDATE(), 11),
(11, 'HK1', '2024-2025', GETDATE(), 12),
(12, 'HK1', '2024-2025', GETDATE(), 13),
(13, 'HK2', '2024-2025', GETDATE(), 1),
(14, 'HK2', '2024-2025', GETDATE(), 2),
(15, 'HK2', '2024-2025', GETDATE(), 3),
(16, 'HK2', '2024-2025', GETDATE(), 4),
(17, 'HK2', '2024-2025', GETDATE(), 5),
(18, 'HK2', '2024-2025', GETDATE(), 6),
(19, 'HK2', '2024-2025', GETDATE(), 7),
(20, 'HK2', '2024-2025', GETDATE(), 8),
(21, 'HK2', '2024-2025', GETDATE(), 9),
(22, 'HK2', '2024-2025', GETDATE(), 10),
(23, 'HK2', '2024-2025', GETDATE(), 11),
(24, 'HK2', '2024-2025', GETDATE(), 12),
(25, 'HK2', '2024-2025', GETDATE(), 13),
(26, 'HK1', '2025-2026', GETDATE(), 1),
(27, 'HK1', '2025-2026', GETDATE(), 2),
(28, 'HK1', '2025-2026', GETDATE(), 3),
(29, 'HK1', '2025-2026', GETDATE(), 4),
(30, 'HK1', '2025-2026', GETDATE(), 5),
(31, 'HK1', '2025-2026', GETDATE(), 6),
(32, 'HK1', '2025-2026', GETDATE(), 7),
(33, 'HK1', '2025-2026', GETDATE(), 8),
(34, 'HK1', '2025-2026', GETDATE(), 9),
(35, 'HK1', '2025-2026', GETDATE(), 10),
(36, 'HK1', '2025-2026', GETDATE(), 11),
(37, 'HK1', '2025-2026', GETDATE(), 12),
(38, 'HK1', '2025-2026', GETDATE(), 13),
(39, 'HK2', '2025-2026', GETDATE(), 1),
(40, 'HK2', '2025-2026', GETDATE(), 2),
(41, 'HK2', '2025-2026', GETDATE(), 3),
(42, 'HK2', '2025-2026', GETDATE(), 4),
(43, 'HK2', '2025-2026', GETDATE(), 5),
(44, 'HK2', '2025-2026', GETDATE(), 6),
(45, 'HK2', '2025-2026', GETDATE(), 7),
(46, 'HK2', '2025-2026', GETDATE(), 8),
(47, 'HK2', '2025-2026', GETDATE(), 9),
(48, 'HK2', '2025-2026', GETDATE(), 10),
(49, 'HK2', '2025-2026', GETDATE(), 11),
(50, 'HK2', '2025-2026', GETDATE(), 12),
(51, 'HK2', '2025-2026', GETDATE(), 13);

SET IDENTITY_INSERT BangDiem OFF;

SET IDENTITY_INSERT ChiTietBangDiem ON;
INSERT INTO ChiTietBangDiem (ID, BangDiemId, MonHocID, DiemChuyenCan, DiemGiuaKy, DiemCuoiKy)
VALUES 
(1, 1, 1, 9.0, 8.0, 7.0),  -- Nguyễn Văn A - CSDL
(2, 1, 2, 8.5, 7.5, 9.0),  -- Nguyễn Văn A - Lập trình C#
(3, 2, 1, 7.0, 6.5, 8.0),  -- Lê Thị B - CSDL
(4, 2, 3, 9.0, 9.0, 8.5),-- Lê Thị B - TA chuyên ngành
(5, 3, 1, 8.0, 7.0, 9.0),
(6, 3, 2, 9.0, 8.5, 7.5),
(7, 3, 3, 7.5, 6.5, 8.0),

(8, 4, 1, 9.0, 9.0, 8.5),
(9, 4, 2, 8.5, 7.5, 8.0),
(10, 4, 3, 8.0, 9.0, 9.0),

(11, 5, 1, 7.0, 8.0, 7.5),
(12, 5, 2, 6.5, 6.0, 7.0),
(13, 5, 3, 7.5, 7.5, 8.0),

(14, 6, 1, 9.0, 9.5, 9.0),
(15, 6, 2, 8.5, 8.5, 8.0),
(16, 6, 3, 8.0, 9.0, 9.5),

(17, 7, 1, 7.5, 6.5, 8.5),
(18, 7, 2, 8.0, 7.0, 7.0),
(19, 7, 3, 9.0, 8.5, 8.5),

(20, 8, 1, 6.5, 7.5, 7.5),
(21, 8, 2, 7.0, 7.0, 6.5),
(22, 8, 3, 8.0, 8.5, 8.0),

(23, 9, 1, 8.0, 8.0, 9.0),
(24, 9, 2, 9.0, 9.0, 9.0),
(25, 9, 3, 8.5, 8.0, 8.5),

(26, 10, 1, 6.0, 7.0, 6.5),
(27, 10, 2, 7.5, 6.5, 7.0),
(28, 10, 3, 8.0, 7.5, 7.5),

(29, 11, 1, 7.5, 8.5, 9.0),
(30, 11, 2, 8.0, 9.0, 8.5),
(31, 11, 3, 9.0, 8.0, 9.5),

(32, 12, 1, 8.5, 8.5, 9.0),
(33, 12, 2, 9.0, 9.5, 9.5),
(34, 12, 3, 8.0, 9.0, 8.5),
-- SV 1: AI, Phân tích DL, Mạng máy tính
(35, 13, 4, 9.0, 8.0, 7.5),
(36, 13, 5, 8.5, 8.5, 9.0),
(37, 13, 6, 9.0, 9.0, 8.5),

-- SV 2
(38, 14, 4, 7.5, 6.5, 8.0),
(39, 14, 5, 8.0, 8.0, 8.0),
(40, 14, 6, 7.5, 8.5, 7.0),

-- SV 3
(41, 15, 4, 8.0, 9.0, 9.0),
(42, 15, 5, 9.0, 9.0, 9.5),
(43, 15, 6, 8.5, 8.0, 8.5),

-- SV 4
(44, 16, 4, 7.0, 7.5, 8.0),
(45, 16, 5, 8.0, 7.5, 8.5),
(46, 16, 6, 9.0, 9.0, 9.0),

-- SV 5
(47, 17, 4, 8.5, 8.0, 8.5),
(48, 17, 5, 7.5, 7.0, 7.5),
(49, 17, 6, 8.0, 8.0, 8.5),

-- SV 6
(50, 18, 4, 7.0, 7.5, 8.0),
(51, 18, 5, 6.5, 6.0, 7.0),
(52, 18, 6, 8.0, 7.5, 7.0),

-- SV 7
(53, 19, 4, 9.0, 9.5, 9.0),
(54, 19, 5, 8.5, 8.5, 8.0),
(55, 19, 6, 8.0, 9.0, 9.5),

-- SV 8
(56, 20, 4, 6.5, 7.5, 7.5),
(57, 20, 5, 7.0, 7.0, 6.5),
(58, 20, 6, 8.0, 8.5, 8.0),

-- SV 9
(59, 21, 4, 8.0, 8.0, 9.0),
(60, 21, 5, 9.0, 9.0, 9.0),
(61, 21, 6, 8.5, 8.0, 8.5),

-- SV 10
(62, 22, 4, 6.0, 7.0, 6.5),
(63, 22, 5, 7.5, 6.5, 7.0),
(64, 22, 6, 8.0, 7.5, 7.5),

-- SV 11
(65, 23, 4, 7.5, 8.5, 9.0),
(66, 23, 5, 8.0, 9.0, 8.5),
(67, 23, 6, 9.0, 8.0, 9.5),

-- SV 12
(68, 24, 4, 8.5, 8.5, 9.0),
(69, 24, 5, 9.0, 9.5, 9.5),
(70, 24, 6, 8.0, 9.0, 8.5),

-- SV 13
(71, 25, 4, 7.0, 6.5, 7.5),
(72, 25, 5, 6.5, 7.5, 8.0),
(73, 25, 6, 8.0, 8.5, 9.0),

(74, 26, 1, 9.0, 8.0, 8.5),
(75, 26, 2, 8.5, 7.5, 8.0),
(76, 26, 5, 9.0, 9.0, 8.5),

(77, 27, 1, 7.0, 6.5, 7.0),
(78, 27, 2, 7.5, 8.0, 7.5),
(79, 27, 5, 8.0, 8.0, 8.5),

(80, 28, 1, 8.0, 9.0, 9.0),
(81, 28, 2, 9.0, 9.0, 9.5),
(82, 28, 5, 8.5, 8.0, 8.5),

(83, 29, 1, 7.0, 7.5, 7.5),
(84, 29, 2, 8.0, 7.0, 8.0),
(85, 29, 5, 9.0, 9.0, 9.0),

(86, 30, 1, 8.5, 8.0, 8.5),
(87, 30, 2, 7.5, 7.5, 7.5),
(88, 30, 5, 8.0, 8.0, 8.5),

(89, 31, 1, 7.0, 7.5, 8.0),
(90, 31, 2, 6.5, 6.0, 7.0),
(91, 31, 5, 8.0, 7.5, 7.0),

(92, 32, 1, 9.0, 9.5, 9.0),
(93, 32, 2, 8.5, 8.5, 8.0),
(94, 32, 5, 8.0, 9.0, 9.5),

(95, 33, 1, 6.5, 7.5, 7.5),
(96, 33, 2, 7.0, 7.0, 6.5),
(97, 33, 5, 8.0, 8.5, 8.0),

(98, 34, 1, 8.0, 8.0, 9.0),
(99, 34, 2, 9.0, 9.0, 9.0),
(100, 34, 5, 8.5, 8.0, 8.5),

(101, 35, 1, 6.0, 7.0, 6.5),
(102, 35, 2, 7.5, 6.5, 7.0),
(103, 35, 5, 8.0, 7.5, 7.5),

(104, 36, 1, 7.5, 8.5, 9.0),
(105, 36, 2, 8.0, 9.0, 8.5),
(106, 36, 5, 9.0, 8.0, 9.5),

(107, 37, 1, 8.5, 8.5, 9.0),
(108, 37, 2, 9.0, 9.5, 9.5),
(109, 37, 5, 8.0, 9.0, 8.5),

(110, 38, 1, 7.0, 6.5, 7.5),
(111, 38, 2, 6.5, 7.5, 8.0),
(112, 38, 5, 8.0, 8.5, 9.0),

(113, 39, 7, 9.0, 8.0, 8.5),
(114, 39, 8, 8.5, 7.5, 8.0),
(115, 39, 9, 9.0, 9.0, 8.5),

(116, 40, 7, 7.0, 6.5, 7.0),
(117, 40, 8, 7.5, 8.0, 7.5),
(118, 40, 9, 8.0, 8.0, 8.5),

(119, 41, 7, 8.0, 9.0, 9.0),
(120, 41, 8, 9.0, 9.0, 9.5),
(121, 41, 9, 8.5, 8.0, 8.5),

(122, 42, 7, 7.0, 7.5, 7.5),
(123, 42, 8, 8.0, 7.0, 8.0),
(124, 42, 9, 9.0, 9.0, 9.0),

(125, 43, 7, 8.5, 8.0, 8.5),
(126, 43, 8, 7.5, 7.5, 7.5),
(127, 43, 9, 8.0, 8.0, 8.5),

(128, 44, 7, 7.0, 7.5, 8.0),
(129, 44, 8, 6.5, 6.0, 7.0),
(130, 44, 9, 8.0, 7.5, 7.0),

(131, 45, 7, 9.0, 9.5, 9.0),
(132, 45, 8, 8.5, 8.5, 8.0),
(133, 45, 9, 8.0, 9.0, 9.5),

(134, 46, 7, 6.5, 7.5, 7.5),
(135, 46, 8, 7.0, 7.0, 6.5),
(136, 46, 9, 8.0, 8.5, 8.0),

(137, 47, 7, 8.0, 8.0, 9.0),
(138, 47, 8, 9.0, 9.0, 9.0),
(139, 47, 9, 8.5, 8.0, 8.5),

(140, 48, 7, 6.0, 7.0, 6.5),
(141, 48, 8, 7.5, 6.5, 7.0),
(142, 48, 9, 8.0, 7.5, 7.5),

(143, 49, 7, 7.5, 8.5, 9.0),
(144, 49, 8, 8.0, 9.0, 8.5),
(145, 49, 9, 9.0, 8.0, 9.5),

(146, 50, 7, 8.5, 8.5, 9.0),
(147, 50, 8, 9.0, 9.5, 9.5),
(148, 50, 9, 8.0, 9.0, 8.5),

(149, 51, 7, 7.0, 6.5, 7.5),
(150, 51, 8, 6.5, 7.5, 8.0),
(151, 51, 9, 8.0, 8.5, 9.0);
SET IDENTITY_INSERT ChiTietBangDiem OFF;

SET IDENTITY_INSERT TaiKhoan ON;

INSERT INTO TaiKhoan (ID, HoVaTen, TenDangNhap, MatKhau, QuyenHan, SinhVienID)
VALUES
(1, N'Quản trị viên', 'admin', 'admin123', 'Admin', NULL),
(2, N'Giáo viên Nguyễn Thị D', 'giaovien', 'gv123', 'GiaoVien', NULL),
(3, N'Nguyễn Văn A', 'sv1', 'sv123', 'SinhVien', 1),
(4, N'Lê Thị B', 'sv2', 'sv123', 'SinhVien', 2);

SET IDENTITY_INSERT TaiKhoan OFF;


SELECT * FROM Khoa;
SELECT * FROM SinhVien;
SELECT * FROM MonHoc;
SELECT * FROM BangDiem;
SELECT * FROM ChiTietBangDiem;
SELECT * FROM TaiKhoan;
