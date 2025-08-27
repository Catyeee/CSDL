/*	Học phần: Cơ sở dữ liệu
	Lab04:	Quản lý đặt báo
	SV thực hiện:	Nguyễn Thị Trường Nga
	Mã SV:			2312697
	Lớp:			CTK47A
	Thời gian:		18/02/2025 - 29/03/2025
*/
----------------TAO CAU TRUC CO SO DU LIEU---------------
Create database Lab04_QLDB
go
use Lab04_QLDB
go
------------------TAO BANG BAO TCHI--------------
create table Bao_TChi
(MaBaoTC char(4) primary key,
Ten nvarchar(20) not null,
DinhKy nvarchar(20) not null,
SoLuong int,
GiaBan int)
go
---------------TAO BANG KHACH HANG----------------
create table KhachHang
(MaKH char(4) primary key,
TenKH nvarchar(6) not null,
DiaChi nvarchar(10) not null)
go
---------------TAO BANG PHAT HANH--------------
create table PhatHanh
(MaBaoTC char(4)references Bao_TChi(MaBaoTC),
SoBaoTC int,
NgayPH datetime,
Primary key(MaBaoTC,SoBaoTC))
go
----------------TAO BANG DAT BAO--------------
create table DatBao
(MaKH char(4) references KhachHang(MaKH),
MaBaoTC char(4) references Bao_TChi(MaBaoTC),
SLMua int,
NgayDM datetime,
primary key(MaKH, MaBaoTC))
go 
-----------------XEM CAC BANG-----------------
select*from Bao_TChi
select*from KhachHang
select*from PhatHanh
select*from DatBao

---------------------THU TUC THEM DU LIEU VAO CAC BANG----------------
--Thu tuc Them du lieu vao bang Bao_TChi
create proc Them_BaoTChi
@MaBaoTC char(4),
@Ten nvarchar(30),
@DinhKy nvarchar(20),
@SoLuong int,
@GiaBan int
as
	if exists(select * from Bao_TChi where MaBaoTC = @MaBaoTC)
		print N'Lỗi: Đã có mã '+@MaBaoTC +' trong CSDL!'
	else 
		begin
			insert into Bao_TChi values(@MaBaoTC,@Ten,@DinhKy,@SoLuong,@GiaBan)
			print N'Thêm dữ liệu thành công!'
		end
go
--Goi thuc hien thu tuc them du lieu vao bang Bao_Tchi
exec Them_BaoTChi 'TT01',N'Tuổi trẻ',N'Nhật báo','1000','1500'
exec Them_BaoTChi 'KT01',N'Kiến thức ngày nay',N'Bán nguyệt san','3000','6000'
exec Them_BaoTChi 'TN01',N'Thanh niên',N'Nhật báo','1000','2000'
exec Them_BaoTChi 'PN01',N'Phụ nữ',N'Tuần báo','2000','4000'
exec Them_BaoTChi 'PN02',N'Phụ nữ',N'Nhật báo','1000','2000'
--Xem bang Bao_Tchi
Select*from Bao_TChi

--Thu tuc them du lieu vao bang Khach Hang
create proc Them_KhachHang
@MaKH char(4),
@TenKH nvarchar(10),
@DiaChi nvarchar(20)
as
	if exists(select* from KhachHang where MaKH = @MaKH)
		print N'Lỗi: Đã có mã khách hàng'+@MaKH+' trong CSDL!'
	else
		begin
			insert into KhachHang values(@MaKH,@TenKH,@DiaChi)
			print N'Thêm dữ liệu thành công!'
		end
go
--Goi thuc hien thu tuc them du lieu vao bang KhachHang
--Gọi thực hiện thủ tục usp_ThemKHACHHANG---
exec Them_KhachHang 'KH01',N'LAN',N'2 NCT'
exec Them_KhachHang 'KH02',N'NAM',N'32 THĐ'
exec Them_KhachHang 'KH03',N'NGỌC',N'16 LHP'
--Xem bang KhachHang
select *from KhachHang

--Thu tuc them du lieu vao bang PhatHang
create proc Them_PhatHang
@MaBaoTC char(4),
@SoBaoTC int,
@NgayPH datetime
as
	if exists(select * from Bao_TChi where MaBaoTC = @MaBaoTC)--kiem tra RBTV khoa ngoai
	--Thoa RBTV
	begin
		if exists(select * from PhatHanh where MaBaoTC =@MaBaoTC and SoBaoTC =@SoBaoTC)
			print N'Lỗi: Đã có báo/ tạp chí có mã '+@MaBaoTC+' trong CSDL!'
		else
			begin
				insert into PhatHanh values(@MaBaoTC,@SoBaoTC,@NgayPH)
				print N'Thêm dữ liệu thành công!'
			end
	end
	--Vi phạm RBTV khoa ngoai
	else 
		print N'Lỗi: Không có mã Bao_TChi: '+@MaBaoTC+ 'trong CSDL nên không thể thêm phát hành!'
go
--Goi thuc hien thu tuc them du lieu vao bang Phat Hanh
set dateformat dmy
exec Them_PhatHang 'TT01','123','15/12/2005'
exec Them_PhatHang 'KT01','70','15/12/2005'
exec Them_PhatHang 'TT01','124','16/12/2005'
exec Them_PhatHang 'TN01','256','17/12/2005'
exec Them_PhatHang 'PN01','45','23/12/2005'
exec Them_PhatHang 'PN02','111','18/12/2005'
exec Them_PhatHang 'PN02','112','19/12/2005'
exec Them_PhatHang 'TT01','125','17/12/2005'
exec Them_PhatHang 'PN01','46','30/12/2005'
--Xem bang PhatHang
select * from PhatHanh

--thu tuc them du lieu vao bang DatBao
create proc Them_DatBao
@MaKH char(4),
@MaBaoTC char(4),
@SLMua int,
@NgayDM datetime
as
	if exists (select *from Bao_TChi where MaBaoTC = @MaBaoTC) --kiem tra RBTV
	and exists (select * from KhachHang where MaKH =@MaKH)
		begin
			if exists(select * from DatBao where MaKH = @MaKH and MaBaoTC =@MaBaoTC and SLMua =@SLMua and NgayDM =@NgayDM)
				print N'Lỗi: Dữ liệu đang nhập vào bị trùng với dữ liệu trong bảng!'
			else
			begin
				insert into DatBao  values(@MaKH,@MaBaoTC,@SLMua,@NgayDM)
				print N'Thêm dữ liệu thành công!'
			end
		end
	else
		if not exists (select *from Bao_TChi where MaBaoTC = @MaBaoTC)
			print N'Lỗi: Không có mã báo/ tạp chí ' +@MaBaoTC+' trong CSDL nên không thể đặt!'
		if not exists (select * from KhachHang where MaKH =@MaKH)
			print N'Lỗi: Không có khách hàng ' +@MaKH+' trong CSDL nên không thể đặt!'
go
--goi thuc hien thu tuc them du lieu vao bang DatBao
set dateformat dmy
exec Them_DatBao 'KH01', 'TT01', 100, '12/01/2000'
exec Them_DatBao 'KH02', 'TN01', 150, '01/05/2001'
exec Them_DatBao 'KH01', 'PN01', 200, '25/06/2001'
exec Them_DatBao 'KH03', 'KT01', 50, '17/03/2002'
exec Them_DatBao 'KH03', 'PN02', 200, '26/08/2003'
exec Them_DatBao 'KH02', 'TT01', 250, '15/01/2004'
exec Them_DatBao 'KH01', 'KT01', 300, '14/10/2004'
--Xem bang DatBao
select * from DatBao

------------------------------TRUY VAN DU LIEU------------------------
--q1: Cho biet cac to bao, tap chi co dinh ky phat hanh hang tuan
select *
from Bao_TChi
where DinhKy = N'Tuần báo'

--q2: Cho biet thong tin các to bao thuoc loai bao phu nu
select *
from Bao_TChi
where MaBaoTC like '%PN%'

--q3: Cho biet ten KH co dat mua bao phu nu( ma baotc bat dau bang PN, khong lke trung)
select A.TenKH
from KhachHang A,DatBao B
where a.MaKH=b.MaKH and b.MaBaoTC like '%PN%'

--q4: Cho biet ten KH co dat mua tat ca cac bao phu nu
select A.TenKH, B.MaBaoTC
from KhachHang A, DatBao B
where A.MaKH = B.MaKH and B.MaBaoTC like '%PN%'
group by A.TenKH, B.MaBaoTC
having count(distinct B.MaBaoTC) = ( select count(E.MaBaoTC)
							from Bao_TChi E
							where E.MaBaoTC like '%PN%')

--q5: Cho biet cac KH khong dat mua bao thanh nien
select distinct A.MaKH, A.TenKH
from KhachHang A, DatBao B
where A.MaKH=B.MaKH and A.MaKH not in(select C.MaKH
									  from DatBao C
									  where C.MaBaoTC like '%TN%')

--q6: Cho biet so to bao ma moi KH dat mua
select A.TenKH, sum(B.SLMua)as SoToBao
from KhachHang A, DatBao B
where A.MaKH=B.MaKH 
group by A.TenKH

--q7: Cho biet so khach hang dat mua bao trong nam 2024
select count(distinct A.MaKH) as SoKHDatMua2004
from KhachHang A, DatBao B 
where A.MaKH =B.MaKH and year(B.NgayDM)=2004

--q8: Cho biet thong tin dat mua bao cua KH(TenKH, Ten, DinhKy, SLMua, SoTien)
select A.TenKH, B.Ten, B.DinhKy, C.SLMua, (B.GiaBan *C.SLMua) as SoTien
from KhachHang A, Bao_TChi B, DatBao C
where A.MaKH =C.MaKH and B.MaBaoTC = C.MaBaoTC

--q9: Cho biet cac to bao, tap chi (Ten, DinhKy) va tong sl dat mua cua cac KH doi voi cac to bao tap chi
select A.Ten, A.DinhKy, sum(B.SLMua) as TongSLDatMua
from Bao_TChi A, DatBao B
where A.MaBaoTC = B.MaBaoTC
group by A.Ten, A.DinhKy

--q10: Cho biet ten cac to bao danh cho hoc sinh, sinh vien( ma báo bat dau bang HS)
select * 
from Bao_TChi
where MaBaoTC like N'%HS%'

--q11: Cho biet nhung to bao khong co nguoi dat mua
select *
from Bao_TChi 
where MaBaoTC not in(select MaBaoTC
					 from DatBao
					 group by MaBaoTC)	

--q12:Cho biet ten, dinh ky cua nhung to bao co nhieu nguoi mua nhat
select A.Ten, A.DinhKy
from Bao_TChi A, DatBao B
where A.MaBaoTC = B.MaBaoTC
group by A.Ten, A.DinhKy
having count(B.MaKH) >= all(select count(MaKH)
							from DatBao 
							group by MaBaoTC)

--q13: Cho biet KH dat mua nhieu bao tap chi nhat
select A.MaKH, A.TenKH, A.DiaChi
from KhachHang A, DatBao B
where A.MaKH = B.MaKH
group by A.MaKH, TenKH, DiaChi
having sum(B.SLMua) >=all(select sum(SLMua)
						 from DatBao
						 group by MaKH)

--q14: Cho biet cac to bao phat hanh dinh ky mot thang hai lan
select *
from Bao_TChi
where DinhKy like N'Bán nguyệt san'

--q15: Cho biet cac to bao, tap chi có tu 3 khach dat mua tro len
select A.MaBaoTC, A.Ten, A.DinhKy, count(B.MaKH) as SLKhachDatMua
from Bao_TChi A, DatBao B
where A.MaBaoTC =B.MaBaoTC
group by A.MaBaoTC, A.Ten, A.DinhKy
having count(B.MaKH) >= 3

---------------------------HAM VA THU TUC------------------
---------------------------HAM--------------------
--a. Tinh tong so tien mua bao tap chi cua mot KH cho truoc
create function fn_TongTien_Mua_TheoKH (@MaKH char(4))
returns int
as
begin
	declare @TongTien int
	if exists(select * from KhachHang where MaKH =@MaKH) 
		begin
			select @TongTien = Sum(A.GiaBan * B.SLMua)
			from Bao_TChi A, DatBao B
			where A.MaBaoTC = B.MaBaoTC and B.MaKH =@MaKH
		end
return @TongTien
end
--chay thu ham
print dbo.fn_TongTien_Mua_TheoKH('KH01')
print dbo.fn_TongTien_Mua_TheoKH('KH07')--khong co nen khong hien gi ca


--a. Tinh tong so tien thu duoc cua mot to bao tap chi cho truoc
create function fn_SoTien_ThuDuoc_BaoTChi (@MaBaoTC char(4))
returns int
as
begin
	declare @SoTienThuDuoc int
	if exists(select * from Bao_TChi where MaBaoTC =@MaBaoTC) 
		begin
			select @SoTienThuDuoc = Sum(A.GiaBan * B.SLMua)
			from Bao_TChi A, DatBao B
			where A.MaBaoTC = B.MaBaoTC and B.MaBaoTC =@MaBaoTC
		end
return @SoTienThuDuoc
end
--chay thu ham
print dbo.fn_SoTien_ThuDuoc_BaoTChi('TT01')

--------------------------------------THU TUC---------------------
--a. In danh muc bao, tap chi phai giao cho mot Khach Hang cho truoc
create proc In_GiaoHang_KH
@MaKH char(4)
as
	if not exists (select*from KhachHang where MaKH =@MaKH)
		print N'Không có khách hàng có mã '+@MaKH+ ' trong CSDL!'
	else
		begin
			select A.MaBaoTC, A.Ten,A.DinhKy
			from Bao_TChi A, DatBao B
			where A.MaBaoTC =B.MaBaoTC and B.MaKH = @MaKH
		end
go
--Goi thuc hien thu tuc
exec In_GiaoHang_KH 'KH01'
exec In_GiaoHang_KH 'KH05'

--b. In danh sach khach hang dat mua bao tap chi cho truoc
create proc In_KhachHang_DatBaoTC
@MaBaoTC char(4)
as
	if not exists (select*from Bao_TChi where MaBaoTC =@MaBaoTC)
		print N'Không có báo/ tạp chí có mã '+@MaBaoTC+ ' trong CSDL!'
	else
		begin
			select A.MaKH, A.TenKH, A.DiaChi
			from KhachHang A, DatBao B
			where A.MaKH =B.MaKH and B.MaBaoTC =@MaBaoTC
		end
go
--Goi thuc hien thu tuc
exec In_KhachHang_DatBaoTC 'PN01'
exec In_KhachHang_DatBaoTC 'Bao1'


