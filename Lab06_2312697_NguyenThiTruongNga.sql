/*	Học phần: Cơ sở dữ liệu
	Lab06: Quản lý học viên
	SV thực hiện:	Nguyễn Thị Trường Nga
	Mã SV:			2312697
	Lớp:			CTK47A
	Thời gian:		14/03/2025 - 30/03/2025
*/	
----------------TAO CAU TRUC DU LIEU-----------
create database Lab06_QLHV
go
use Lab06_QLHV
go
---------------TAO CAC BANG DU LIEU------------
---------------TAO BANG CA HOC-----------------
create table CaHoc
(Ca tinyint primary key,
GioBatDau time,
GioKetThuc time)
go
--------------TAO BANG GIAO VIEN----------------
create table GiaoVien
(MSGV char(4) primary key,
HoGV nvarchar(20) not null,
TenGV nvarchar(10) not null,
DienThoai varchar(11))
go
--------------TAO BANG LOP-------------------------
create table Lop
(MaLop char(4) primary key,
TenLop nvarchar(30) not null,
NgayKG Datetime,
HocPhi int,
Ca tinyint references CaHoc(Ca),
SoTiet int,
SoHV int,
MSGV char(4) references GiaoVien(MSGV))
go
--------------TAO BANG HOC VIEN--------------------
create table HocVien
(MSHV char(6) primary key,
Ho nvarchar(20) not null,
Ten nvarchar(10)not null,
NgaySinh Datetime,
Phai nvarchar(4),
MaLop char(4) references Lop(MaLop))
go
---------------TAO BANG HOC PHI----------------
create table HocPhi
(SoBL char(4) primary key,
MSHV char(6) references HocVien(MSHV),
NgayThu Datetime,
SoTien int,
NoiDung	nvarchar(50) not null,
NguoiThu nvarchar(30))
go
----------------XEM CAC BANG----------------
select * from CaHoc
select * from GiaoVien
select * from Lop
select * from HocVien
select * from HocPhi

----------------------------THU TUC THEM DU LIEU VAO BANG-----------------
--Thu tuc them du lieu vao bang ca hoc
CREATE PROC ThemCaHoc
@ca tinyint,
@giobd time,
@giokt time
As
	If exists(select * from CaHoc where Ca = @ca) --kiểm tra có trùng khóa chính (Ca) 
		print N'Đã có ca học ' +@ca+ N' trong CSDL!'
	Else
		begin
			insert into CaHoc values(@ca, @giobd, @giokt)
			print N'Thêm ca học thành công.'
		end
go
--goi thuc hien thu tuc ThemCaHoc
exec ThemCaHoc 1,'7:30','10:45'
exec ThemCaHoc 2,'13:30','16:45'
exec ThemCaHoc 3,'17:30','20:45'
select * from CaHoc

--Thu tuc them du lieu vao bang GiaoVien
CREATE PROC ThemGiaoVien
@msgv char(4),
@hogv nvarchar(20),
@Tengv nvarchar(10),
@dienthoai varchar(11)
As
	If exists(select * from GiaoVien where MSGV = @msgv) --kiểm tra có trùng khóa chính (MSGV) 
		print N'Đã có giáo viên có mã số ' +@msgv+ N' trong CSDL!'
	Else
		begin
			insert into GiaoVien values(@msgv, @hogv, @Tengv, @dienthoai)
			print N'Thêm giáo viên thành công.'
		end
go
--goi thuc hien thu tuc ThemGiaoVien
exec ThemGiaoVien 'G001',N'Lê Hoàng',N'Anh', '858936'
exec ThemGiaoVien 'G002',N'Nguyễn Ngọc',N'Lan', '845623'
exec ThemGiaoVien 'G003',N'Trần Minh',N'Hùng', '823456'
exec ThemGiaoVien 'G004',N'Võ Thanh',N'Trung', '841256'
--Xem bảng GiaoVien
Select * from GiaoVien

--Thu tuc them du lieu vao bang Lop
create PROC ThemLop
@malop char(4),
@Tenlop nvarchar(20), 
@NgayKG datetime,
@HocPhi int, 
@Ca tinyint,
@sotiet int,
@sohv int, 
@msgv char(4)
As
	If exists(select * from CaHoc where Ca = @Ca) 
	   and exists(select * from GiaoVien where MSGV=@msgv) --kiểm tra các RBTV khóa ngoại
	Begin
		if exists(select * from Lop where MaLop = @malop) --kiểm tra có trùng khóa chính của quan hệ Lop 
			print N'Đã có lớp '+ @MaLop +' trong CSDL!'
		else	
			begin
				insert into Lop values(@malop, @Tenlop, @NgayKG, @HocPhi, @Ca, @sotiet, @sohv, @msgv)
				print N'Thêm lớp học thành công.'
			end
	  End
	Else -- Bị vi phạm ràng buộc khóa ngoại
		if not exists(select * from CaHoc where Ca = @Ca)
				print N'Không có ca học '+@Ca+' trong CSDL nên không thêm được lớp học.'
		if not exists(select * from GiaoVien where MSGV=@msgv)
				print N'Không có giáo viên '+@msgv+' trong CSDL nên không thêm được lớp học.'
go
--goi thuc hien thu tuc usp_ThemLopHoc---
set dateformat dmy
go
exec ThemLop 'E114',N'Excel 3-5-7','02/01/2008', 120000,1,45,0,'G003'
exec ThemLop 'E115',N'Excel 2-4-6','22/01/2008', 120000,3,45,0,'G001'
exec ThemLop 'W123',N'Word 2-4-6','18/02/2008', 100000,3,30,0,'G001'
exec ThemLop 'W124',N'Word 3-5-7','01/03/2008', 100000,1,30,0,'G003'
exec ThemLop 'A075',N'Access 2-4-6','18/12/2008', 150000,3,60,0,'G003'
--xem bảng Lop
Select * from Lop

---Thu tuc them du lieu vao bang HocVien
create PROC ThemHocVien
@MSHV char(6),
@Ho nvarchar(20),
@Ten nvarchar(10),
@NgaySinh Datetime,
@Phai nvarchar(4),
@MaLop char(4)
As
	If exists(select * from Lop where MaLop = @MaLop) --kiểm tra có RBTV khóa ngoại
	Begin
		if exists(select * from HocVien where MSHV = @MSHV) --kiểm tra có trùng khóa chính (MAHV) 
			print N'Đã có mã số học viên này trong CSDL!'
		else
			begin
				insert into HocVien values(@MSHV,@Ho, @Ten,@NgaySinh,@Phai,@MaLop)
				Update lop set SoHV = SoHV +1 where MaLop = @malop --cập nhật số học viên của lớp @MaLop thêm 1 đơn vị
				print N'Thêm học viên thành công.'
			end
	  End
	Else
		print N'Lớp '+ @MaLop + N' không tồn tại trong CSDL nên không thể thêm học viên vào lớp này!'
go
----goi thuc hien thu tuc ThemHocVien-------
set dateformat dmy
go
exec ThemHocVien 'A07501',N'Lê Văn', N'Minh', '10/06/1988',N'Nam', 'A075'
exec ThemHocVien 'A07502',N'Nguyễn Thị', N'Mai', '20/04/1988',N'Nữ', 'A075'
exec ThemHocVien 'A07503',N'Lê Ngọc', N'Tuấn', '10/06/1984',N'Nam', 'A075'
exec ThemHocVien 'E11401',N'Vương Tuấn', N'Vũ', '25/03/1979',N'Nam', 'E114'
exec ThemHocVien 'E11402',N'Lý Ngọc', N'Hân', '01/12/1985',N'Nữ', 'E114'
exec ThemHocVien 'E11403',N'Trần Mai', N'Linh', '04/06/1980',N'Nữ', 'E114'
exec ThemHocVien 'W12301',N'Nguyễn Ngọc', N'Tuyết', '12/05/1986',N'Nữ', 'W123'
--Xem bảng HocVien
Select * from HocVien

--Thu tuc them du lieu vao bang Hoc Phi
create PROC ThemHocPhi
@SoBL char(4),
@MSHV char(6),
@NgayThu Datetime,
@SoTien	int,
@NoiDung nvarchar(50),
@NguoiThu nvarchar(30)
As
	If exists(select * from HocVien where MSHV = @MSHV) --kiểm tra có RBTV khóa ngoại
	Begin
		if exists(select * from HocPhi where SoBL = @SoBL) --kiểm tra có trùng khóa(SoBL) 
			print N'Đã có số biên lai học phí này trong CSDL!'
		else
		begin
			insert into HocPhi values(@SoBL,@MSHV,@NgayThu, @SoTien, @NoiDung,@NguoiThu)
			print N'Thêm biên lai học phí thành công.'
		 end
	  End
	Else
		print N'Học viên '+ @MSHV + N' không tồn tại trong CSDL nên không thể thêm biên lai học phí của học viên này!'
go
----goi thuc hien thu tuc usp_ThemHocPhi-------
set dateformat dmy
go
exec ThemHocPhi '0001','E11401','02/01/2008',120000,'HP Access 3-5-7', N'Vân'
exec ThemHocPhi '0002','E11402','02/01/2008',120000,'HP Access 3-5-7', N'Vân'
exec ThemHocPhi '0003','E11403','02/01/2008',80000,'HP Access 3-5-7', N'Vân'
exec ThemHocPhi '0004','W12301','18/02/2008',100000,'HP Word 2-4-6', N'Lan'
exec ThemHocPhi '0005','A07501','16/12/2008',150000,'HP Access 2-4-6', N'Lan'
exec ThemHocPhi '0006','A07502','16/12/2008',100000,'HP Access 2-4-6', N'Lan'
exec ThemHocPhi '0007','A07503','18/12/2008',150000,'HP Access 2-4-6', N'Vân'
exec ThemHocPhi '0008','A07502','15/01/2009',50000,'HP Access 2-4-6', N'Vân'
--xem bảng HocPhi
Select * from HocPhi

------------------RANG BUOC TOAN VEN---------------------
--a. Gio ket thuc cua  mot ca hoc khong duoc truoc gio bat dau ca hoc do
create trigger GioKT_KhongTruoc_GioBD
on CaHoc 
for insert, update 
as 
	if update (GioBatDau) or update (GioKetThuc)
		if exists (select * from inserted i where i.GioKetThuc < i.GioBatDau)
		begin
			raiserror (N'Giờ kết thúc của ca học không được trước giờ bắt đầu ca học đó!',15,1)
			rollback tran
		end
go
--kiem tra RBTV a
insert into CaHoc values (4,'16:30','12:00')

--b. Si so(SoHV) cua mot lop hoc khong qua 30 hoc vien va dung bang so hoc vien thuoc lop do
create trigger CheckSiSo_Nhap_Sua
on Lop
for insert, update
as
	IF UPDATE(MaLop) OR UPDATE(SoHV)
	begin
		if exists(select * from inserted where SoHV >30)
		begin
			raiserror (N'Số học viên của một lớp không được vượt quá 30 ',15,1)
			rollback transaction
			return
		end
		if exists (	select * 
					from inserted A
					where SoHV <>(select count(MSHV)
								  from HocVien B
								  where A.MaLop = B.MaLop))
		begin
			raiserror (N'Sĩ số lớp này không bằng số học viên thuộc lớp này',15,1)
			rollback transaction
		end
	end
go

--c. Tong so tien thu cua mot hoc vien khong vuot qua muc hoc phi cua lop ma hoc vien do dang ki hoc
create trigger CheckHocPhi_Nhap_Sua
on HocPhi
for insert, update
as
	if update (MSHV) or update (SoTien)
	begin
		if exists(select * from inserted i where (select sum(SoTien)
												  from HocPhi
												  where MSHV = i.MSHV) 
														    >(select HocPhi
															from Lop A, HocVien B
															where A.MaLop = B.MaLop and B.MSHV = i.MSHV))
		begin
            raiserror (N'Tổng học phí của học viên không được vượt quá học phí của lớp mà học viên đăng ký', 15, 1);
            rollback tran
        end
	end
go
--Kiem tra
INSERT INTO HocPhi VALUES ('0010','E11403','02/01/2008',10000000,'HP Access 3-5-7', N'Vân')

-------------------------------------------THU TUC------------------------------
--b. Cap nhat thong tin cua mot hoc vien cho truoc
CREATE PROCEDURE  CapNhatThongTinHocVien
@MSHV char(6),
@Ho nvarchar(20),
@Ten nvarchar(10),
@NgaySinh Datetime,
@Phai nvarchar(4),
@MaLop char(4)             
AS

    -- Kiểm tra xem học viên có tồn tại không
    IF NOT EXISTS (SELECT * FROM HocVien WHERE MSHV = @MSHV)
    BEGIN
        PRINT N'Lỗi: Không tìm thấy học viên với mã số ' + @MSHV;      
    END
	else
	begin
		UPDATE HocVien
		SET Ho = @Ho,
			Ten = @Ten,
			NgaySinh = @NgaySinh,
			Phai = @Phai,
			MaLop = @MaLop
		WHERE MSHV = @MSHV;
		PRINT N'Cập nhật thông tin học viên thành công!';
	end
go

exec CapNhatThongTinHocVien 'A07501',N'Lê Văn', N'Minh', '10/06/1998',N'Nam', 'A075'
select * from HocVien

--c. Xoa mot hoc ven cho truoc
CREATE PROCEDURE Xoa_HocVien
@MSHV char(6)    
AS
    DECLARE @MaLop char(4);
    -- Kiểm tra xem học viên có tồn tại không
    IF NOT EXISTS (SELECT* FROM HocVien WHERE MSHV = @MSHV)
    BEGIN
        PRINT N'Lỗi: Không tìm thấy học viên với mã số ' + @MSHV;
        RETURN;  -- Dừng thủ tục nếu học viên không tồn tại
    END
    
    -- Lấy mã lớp của học viên
    SELECT @MaLop = MaLop FROM HocVien WHERE MSHV = @MSHV
	delete from HocPhi where MSHV = @MSHV
    DELETE FROM HocVien WHERE MSHV = @MSHV
    -- Cập nhật số học viên trong lớp (Giảm số học viên của lớp đi 1)
    UPDATE Lop
    SET SoHV = SoHV - 1
    WHERE MaLop = @MaLop;

    -- Xóa học viên khỏi bảng HocVien

    PRINT N'Xóa học viên thành công và cập nhật số học viên trong lớp!';
GO

exec Xoa_HocVien'E11402'
select *from HocVien

--5d) Cập nhật thông tin của một lớp học cho trước
create proc usp_CapNhatLop
	@MaLop char(4), @TenLop nvarchar(30), @NgayKG datetime, @HocPhi int, @Ca char(2), @SoTiet tinyint, @SoHV tinyint, @MSGV char(4)
as
	if exists (select * from Lop where MaLop = @MaLop)
		begin
			if exists (select * from CaHoc where Ca = @Ca)
				begin
					if exists (select * from GiaoVien where MSGV = @MSGV)
						begin
							update Lop
							set	TenLop = @TenLop,
								NgayKG = @NgayKG,
								HocPhi = @HocPhi,
								Ca = @Ca,
								SoTiet = @SoTiet,
								SoHV = @SoHV,
								MSGV = @MSGV
							where	MaLop = @MaLop
						end
					else
						print N'Không tồn tại giáo viên có mã số '+ @MSGV +N' trong cơ sở dữ liệu'
				end
			else
				print N'Không tồn tại ca có mã số '+ @Ca +N' trong cơ sở dữ liệu'
		end
	else
		print N'Không tồn tại lớp có mã số '+ @MaLop +N' trong cơ sở dữ liệu'
go
--Gọi thực hiện thủ tục
exec usp_CapNhatLop 'A075', 'Power Point 2-6', '01/01/2008', '130000', '1', '45', '3', 'G003'
select * from Lop

--5e) Xóa một lớp học cho trước nếu lớp học này không có học viên
create proc usp_XoaLopNeuKhongCoHV @Malop char(4)
as
	if exists (select * from Lop where MaLop = @Malop)
		begin
			if not exists (select * from HocVien where MaLop = @Malop)
				begin
					delete from Lop
					where	MaLop = @Malop
				end
			else
				print N'Lớp có học viên, không thể xóa'
		end
	else
		print N'Không có lớp trong cơ sở dữu liệu'
go
--Gọi thực hiện thủ tục 
exec usp_XoaLopNeuKhongCoHV 'W124'
select * from Lop

--5f: lap danh sach hoc vien cua mot lop cho truoc
CREATE PROCEDURE LayDanhSachHocVien
@MaLop char(4)  -- Mã lớp làm tham số đầu vào
AS

    -- Kiểm tra xem lớp có tồn tại không
    IF NOT EXISTS (SELECT * FROM Lop WHERE MaLop = @MaLop)
    BEGIN
        PRINT N'Lỗi: Không tìm thấy lớp với mã số ' + @MaLop;
        RETURN;
    END

    -- Lấy danh sách học viên của lớp theo MaLop
    SELECT
        H.MSHV AS MaHocVien,
        H.Ho AS Ho,
        H.Ten AS Ten,
        H.NgaySinh AS NgaySinh,
        H.Phai AS GioiTinh
    FROM
        HocVien H
    WHERE
        H.MaLop = @MaLop;

    PRINT N'Danh sách học viên của lớp ' + @MaLop + N' đã được lấy thành công!';
GO
--Hoi thuc hien thu tuc
exec LayDanhSachHocVien 'E114'

--g: lap danh sach hoc vien chua dong hp cua mot lop cho truoc
CREATE PROCEDURE LayDanhSachHocVienChuaDongHP
@MaLop char(4)  -- Mã lớp làm tham số đầu vào
AS
    -- Kiểm tra xem lớp có tồn tại không
    IF NOT EXISTS (SELECT * FROM Lop WHERE MaLop = @MaLop)
    BEGIN
        PRINT N'Lỗi: Không tìm thấy lớp với mã số ' + @MaLop;
        RETURN;
    END
    -- Lấy danh sách học viên chưa đóng học phí của lớp theo MaLop
    SELECT
        H.MSHV AS MaHocVien,
        H.Ho AS Ho,
        H.Ten AS Ten,
        H.NgaySinh AS NgaySinh,
        H.Phai AS GioiTinh
    FROM
        HocVien H
    WHERE
        H.MaLop = @MaLop
        AND NOT EXISTS (
            SELECT 1
            FROM HocPhi HP
            WHERE HP.MSHV = H.MSHV
        )
    PRINT N'Danh sách học viên chưa đóng học phí của lớp ' + @MaLop + N' đã được lấy thành công!';
GO
--Kiem tra thu tuc
exec LayDanhSachHocVienChuaDongHP 'E114'

------------------------------------------HAM---------------------
--6a) Hàm tính tổng số học phí đã thu được của một lớp khi biết mã lớp. 
create function fn_TongHocPhi1Lop(@malop char(4)) returns int
As
Begin
	declare @TongTien int
	if exists (select * from Lop where MaLop = @MaLop) ---Nếu tồn tại lớp @malop trong CSDL
		Begin
		--Tính tổng số học phí thu được trên 1 lớp
		select @TongTien = sum(SoTien)
		from	HocPhi A, HocVien B	
		where	A.MSHV = B.MSHV and B.Malop = @malop
		End	
	 	
return @TongTien
End
---Kiem tra ham
print dbo.fn_TongHocPhi1Lop('A075')

--6b) Hàm tính tổng số học phí thu được trong một khoảng thời gian cho trước. 
create function fn_TongHocPhi(@bd datetime,@kt datetime) returns int
As
Begin
	declare @TongTien int
	--Tính tổng số học phí thu được trong khoảng thời gian từ bắt đầu đến kết thúc
	select @TongTien = sum(SoTien)
	from	HocPhi 	
	where	NgayThu between @bd and @kt
return @TongTien
End
--- thu nghiem ham-------
set dateformat dmy
print dbo.fn_TongHocPhi('1/1/2008','15/1/2008')

--6c) Cho biết một học viên cho trước đã nộp đủ học phí hay chưa. 
create function fn_KiemTraNopHocPhi (@mshv char(6)) returns bit
As
Begin
	declare @KetQua bit 
	if exists ( select  l.MaLop
				from Lop l, HocVien hv
				where l.MaLop = hv.MaLop and MSHV = @mshv
				group by l.MaLop, l.HocPhi
				having HocPhi = (select sum(SoTien)
								 from HocPhi hp
								 where MSHV = @mshv
								 group by MSHV))
		set @KetQua = 1 
	else 
		set @KetQua = 0
	return @KetQua
End
---Kiem tra ham
print dbo.fn_KiemTraNopHocPhi ('E11403')

