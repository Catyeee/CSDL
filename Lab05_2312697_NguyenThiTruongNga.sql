/*	Học phần: Cơ sở dữ liệu
	Lab05: Quản Lý Tour Du Lịch
	SV thực hiện:	Nguyễn Thị Trường Nga
	Mã SV:			2312697
	Lớp:			CTK47A
	Thời gian:		18/03/2025 - 30/03/2025
*/
---------------TAO CAU TRUC CO SO DU LIEU----------
Create database Lab05_QLTDL
go
use Lab05_QLTDL
go
---------------TAO BANG TOUR--------------------
Create table Tour
(MaTour char(4) primary key,
TongSoNgay tinyint not null)
go
----------------TAO BANG THANH PHO-------------
Create table ThanhPho
(MaTP char(2) primary key,
TenTP nvarchar(20) not null)
go
---------------TAO BANG LICH_TOURDL------------
create table Lich_TourDL
(MaTour char(4) references Tour(MaTour),
NgayKH DateTime not null,
TenHDV nvarchar(10) not null, 
SoNguoi tinyint not null,
TenKH nvarchar(30) not null,
primary key(MaTour,NgayKH))
go
-----------------TAO BANG TOUR_TP-----------------
create table Tour_TP
(MaTour char(4) references Tour(MaTour),
MaTP char(2) references ThanhPho(MaTP),
SoNgay tinyint,
primary key(MaTour, MaTP))
go
------------------XEM CAC BANG------------------
select* from Tour
select* from ThanhPho
select* from Lich_TourDL
select* from Tour_TP

------------------THU TUC THEM DU LIEU VAO CAC BANG------------
--Thu tuc them du lieu vao bang Tour
create proc Them_Tour
@MaTour char(4),
@TongSoNgay tinyint
as
	if exists (select * from Tour where MaTour = @MaTour)
		print N' Lỗi: Đã có tour '+@MaTour+' trong CSDL!'
	else
		begin
			insert into Tour values(@MaTour,@TongSoNgay)
			print N'Thêm dữ liệu thành công'
		end
go
--Goi thu tuc them du lieu vao bang 
exec Them_Tour 'T001',3
exec Them_Tour 'T002',4
exec Them_Tour 'T003',5
exec Them_Tour 'T004',7
--Xem bang Tour
select * from Tour

--Thu tuc them du lieu vao bang ThanhPho
create proc Them_ThanhPho
@MaTP char(2),
@TenTP nvarchar(30)
as
	if exists(select * from ThanhPho where MaTP =@MaTP)
		print N'Lỗi: Đã có mã thành phố '+@MaTP+' trong CSDL!'
	else
		begin
			insert into ThanhPho values(@MaTP,@TenTP)
			print N'Thêm dữ liệu thành công!'
		end
go
--Goi thu tuc them du lieu
exec Them_ThanhPho '01',N'Đà Lạt'
exec Them_ThanhPho '02',N'Nha Trang'
exec Them_ThanhPho '03',N'Phan Thiết'
exec Them_ThanhPho '04',N'Huế'
exec Them_ThanhPho '05',N'Đà Nẵng'
--Xem bang ThanhPho
select * from ThanhPho

--Thu tuc them du lieu vao bang Tour_TP
create proc Them_TourTP
@MaTour char(4),
@MaTP char(2),
@SoNgay int
as
	if exists(select * from Tour where MaTour =@MaTour) and exists (select * from ThanhPho where MaTP =@MaTP)
	begin
		if exists (select * from Tour_TP where MaTour = @MaTour and MaTP = @MaTour)
			print N'Lỗi: Đã có tour du lịch mã số '+@MaTour+' đi qua thành phố mã số '+@MaTP
		else
			begin
				insert into Tour_TP values(@MaTour,@MaTP,@SoNgay)
				print N'Thêm dữ liệu thành công!'
			end
	end
	else
		if not exists (select * from Tour where MaTour =@MaTour)
			print N'Lỗi: Không tìm thấy mã tour '+@MaTour+ ' trong CSDL!'
		if not exists (select * from ThanhPho where MaTP =@MaTP)
			print N'Lỗi: Không tìm thấy mã thành phố '+@MaTP+ ' trong CSDL!'
go
--Goi thuc hien thu tuc them du lieu
exec Them_TourTP 'T001','01',2
exec Them_TourTP 'T001','03',1
exec Them_TourTP 'T002','01',2
exec Them_TourTP 'T002','02',2
exec Them_TourTP 'T003','02',2
exec Them_TourTP 'T003','01',1
exec Them_TourTP 'T003','04',2
exec Them_TourTP 'T004','01',1
exec Them_TourTP 'T004','02',2
exec Them_TourTP 'T004','05',2
exec Them_TourTP 'T004','04',2
--Xem bang Tour_TP
select * from Tour_TP 

--Thu tuc them du lieu vao bang Lich_TourDL
create proc Them_Lich_TourDL
@MaTour char(4),
@NgayKH datetime,
@TenHDV nvarchar(10),
@SoNguoi tinyint,
@TenKH nvarchar(30)
as
	if exists(select * from Tour where MaTour =@MaTour)
	begin
		if exists(select * from Lich_TourDL where MaTour =@MaTour and NgayKH =@NgayKH and TenHDV =@TenHDV)
			print N'Lỗi: Đã có tour du lịch '+@MaTour+' ngày khởi hành '+@NgayKH+' với hướng dẫn viên '+@TenHDV+' trong CSDL!'
		else
			begin
				insert into Lich_TourDL values(@MaTour,@NgayKH,@TenHDV,@SoNguoi,@TenKH)
				print N'Thêm dữ liệu thành công!'
			end
	end
	else
		if not exists(select * from Tour where MaTour =@MaTour)
			print N'Lỗi: Không tìm thấy mã tour '+@MaTour+' trong CSDL!'
go
--goi thu tuc de them du lieu vao bang
set dateformat dmy
exec Them_Lich_TourDL 'T001','14/02/2017',N'Vân',20,N'Nguyễn Hoàng'
exec Them_Lich_TourDL 'T002','14/02/2017',N'Nam',30,N'Lê Ngọc'
exec Them_Lich_TourDL 'T002','06/03/2017',N'Hùng',20,N'Lý Dũng'
exec Them_Lich_TourDL 'T003','18/02/2017',N'Dũng',20,N'Lý Dũng'
exec Them_Lich_TourDL 'T004','18/02/2017',N'Hùng',30,N'Dũng Nam'
exec Them_Lich_TourDL 'T003','10/03/2017',N'Nam',45,N'Nguyễn An'
exec Them_Lich_TourDL 'T002','28/04/2017',N'Vân',25,N'Ngọc Dung'
exec Them_Lich_TourDL 'T004','29/04/2017',N'Dũng',35,N'Lê Ngọc'
exec Them_Lich_TourDL 'T001','30/04/2017',N'Nam',25,N'Trần Nam'
exec Them_Lich_TourDL 'T003','15/06/2017',N'Vân',20,N'Trịnh Bá'
--xem bang Lich_TourDL
select * from Lich_TourDL

-------------------------TRUY VAN DU LIEU--------------------------
--a. Cho biet cac tour du lich co tong so ngay cua tour tu 3 den 5 ngay
select *
from Tour
where TongSoNgay >= 3 and TongSoNgay <= 5 

--b. Cho biet thong tin cac tour duoc to chuc trong thang 2 nam 2017 
select * 
from Lich_TourDL
where MONTH(NgayKH) =2 and year(NgayKH) = 2017

--c. Cho biet cac tour khong di qua thanh pho Nha Trang
select distinct A.MaTour
from Tour_TP A
where A.MaTour not in(select MaTour
					  from Tour_TP E, ThanhPho F
					  where E.MaTP = F.MaTP and F.TenTP =N'Nha Trang')

--d. Cho biet so luong thanh pho ma moi tour du lich di qua
select MaTour, count(MaTP) as SoThanhPhoDiQua
from Tour_TP
group by MaTour

--e. Cho biet so luong tour du lich moi HDV huong dan
select TenHDV, count(MaTour) as SoTourHuongDan
from Lich_TourDL
group by TenHDV

--f.Cho biet ten thanh pho co  nhieu tour du lich di qua nhat
select A.TenTP , count(B.MaTour) as SoLanTourDLDiQua
from ThanhPho A, Tour_TP B
where A.MaTP = B.MaTP 
group by A.TenTP
having count(B.MaTour) >=all(select count(MaTour)
							from Tour_TP
							group by MaTP)

--g. Cho biet thong tin cua tour du lich di qua tat ca cac thanh pho
select B.MaTour,B.NgayKH,B.TenHDV,B.SoNguoi,B.TenKH
from Tour_TP A, Lich_TourDL B
where A.MaTour = B.MaTour
group by B.MaTour,B.NgayKH,B.TenHDV,B.SoNguoi,B.TenKH
having count(distinct A.MaTP) = (select count(MaTP) as SoTP
								 from ThanhPho)

--h. Lap danh sach cac tour di qua thanh pho Da Lat bao gom MaTour, SoNgay
select A.MaTour, A.SoNgay
from Tour_TP A, ThanhPho B
where A.MaTP = B.MaTP and B.TenTP like N'Đà Lạt'
group by MaTour , SoNgay

--i. Cho biet thong tin cua tour du lich co tong so luong khach tham gia nhieu nhat
select A.MaTour,A.TongSoNgay, Sum(B.SoNguoi) as SoLuongKhach
from Tour A, Lich_TourDL B
where A.MaTour = B.MaTour
group by A.MaTour,A.TongSoNgay
having sum(SoNguoi) >= all(select sum(A.SoNguoi)
							from Lich_TourDL A
							group by A.MaTour)

--j. Cho biet ten thanh pho ma tat ca cac tour du lich deu di qua
select A.TenTP
from ThanhPho A, Tour_TP B
where A.MaTP = B.MaTP
group by A.TenTP
having count(B.MaTour) >=all(select	count(MaTour)
							from Tour)
							