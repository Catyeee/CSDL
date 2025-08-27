﻿﻿/* Học phần: Cơ sở dữ liệu
Lab03: Quản Lý Nhập Xuất Hàng Hóa
SV thực hiện: Nguyễn Thị Trường Nga
Mã SV: 2312697
Lớp: CTK47A
Thời gian: 18/2/2025 - 28/03/2025
*/
----------------------TAO CAU TRUC DU LIEU--------------
create database Lab03_QLNXHH
go
use Lab03_QLNXHH
go

-------------------TAO CAC BANG DU LIEU----------------
--------------- TAO BANG HANG HOA--------------
create table HangHoa
(MaHH varchar(5) primary key,
TenHH varchar(30) not null,
DVT nchar(3) not null,
SoLuongTon tinyint)
go

----------------TAO BANG DOITAC---------------
create table DoiTac
(MaDT char(5) primary key,
TenDT nvarchar(50) not null,
DiaChi nvarchar(50) not null,
DienThoai varchar(10))
go

-------------TAO BANG KHA NANG CUNG CAP--------
create table KhaNangCC
(MaDT char(5) references DoiTac(MaDT),
MaHH varchar(5) references HangHoa(MaHH),
Primary key(MaDT,MaHH))
go

------------TAO BANG HOA DON--------------
create table HoaDon
(SoHD char(5) primary key,
NgayLapHD datetime not null,
MaDT char(5) references DoiTac(MaDT),
TongTG int)
go

------------TAO BANG CT_HOADON------------
create table CT_HoaDon
(SoHD char(5) references HoaDon(SoHD),
MaHH varchar(5) references HangHoa(MaHH),
DonGia int,
SoLuong int,
Primary key(SoHD,MaHH))
go

---------------XEM CAC BANG-----------------
select*from HangHoa
select* from DoiTac
select*from KhaNangCC
select*from HoaDon
select*from CT_HoaDon

--------------------------NHAP DU LIEU CHO BANG----------------
-------------NHAP BANG HANG HOA-------------
insert into HangHoa values('CPU01','CPU INTEL,CELERON 600 BOX',N'CÁI',5)
insert into HangHoa values('CPU02','CPU INTEL,PIII 700',N'CÁI',10)
insert into HangHoa values('CPU03','CPU AMD K7 ATHL,ON 600',N'CÁI',8)
insert into HangHoa values('HDD01','HDD 10.2 GB QUANTUM',N'CÁI',10)
insert into HangHoa values('HDD02','HDD 13.6 GB SEAGATE',N'CÁI',15)
insert into HangHoa values('HDD03','HDD 20 GB QUANTUM',N'CÁI',6)
insert into HangHoa values('KB01','KB GENIUS',N'CÁI',12)
insert into HangHoa values('KB02','KB MITSUMIMI',N'CÁI',5)
insert into HangHoa values('MB01','GIGABYTE CHIPSET INTEL',N'CÁI',10)
insert into HangHoa values('MB02','ACOPR BX CHIPSET VIA',N'CÁI',10)
insert into HangHoa values('MB03','INTEL PHI CHIPSET INTEL',N'CÁI',10)
insert into HangHoa values('MB04','ECS CHIPSET SIS',N'CÁI',10)
insert into HangHoa values('MB05','ECS CHIPSET VIA',N'CÁI',10)
insert into HangHoa values('MNT01','SAMSUNG 14" SYNCMASTER',N'CÁI',5)
insert into HangHoa values('MNT02','LG 14"',N'CÁI',5)
insert into HangHoa values('MNT03','ACER 14"',N'CÁI',8)
insert into HangHoa values('MNT04','PHILIPS 14"',N'CÁI',6)
insert into HangHoa values('MNT05','VIEWSONIC 14"',N'CÁI',7)
-------------XEM BANG HANG HOA------------------
Select*from HangHoa
go

------------NHAP BANG DOI TAC------------------
insert into DoiTac values('CC001',N'Cty TNC',N'176 BTX Q1 - TPHCM','08.8250259')
insert into DoiTac values('CC002',N'Cty Hoàng Long',N'15A TTT Q1 - TP.HCM','08.8250898')
insert into DoiTac values('CC003',N'Cty Hợp Nhất',N'152 BTX Q1 - TP.HCM','08.8252376')
insert into DoiTac values('K0001',N'Nguyễn Minh Hải',N'91 Nguyễn Văn Trỗi Tp.Đà Lạt','063.831129')
insert into DoiTac values('K0002',N'Như Quỳnh',N'21 Điện Biên Phủ. N.Trang','058590270')
insert into DoiTac values('K0003',N'Trần nhật Duật',N'Lê Lợi TP. Huế','054.848376')
insert into DoiTac values('K0004',N'Phan Nguyễn Phùng Anh',N'11 Nam Kỳ Khởi Nghĩa - TP.Đà lạt','063.823409')
-----------XEM BANG DOI TAC----------------------
select *from DoiTac
go

--------------NHAP BANG KHA NANG CC----------------
insert into KhaNangCC values('CC001','CPU01')
insert into KhaNangCC values('CC001','HDD03')
insert into KhaNangCC values('CC001','KB01')
insert into KhaNangCC values('CC001','MB02')
insert into KhaNangCC values('CC001','MB04')
insert into KhaNangCC values('CC001','MNT01')
insert into KhaNangCC values('CC002','CPU01')
insert into KhaNangCC values('CC002','CPU02')
insert into KhaNangCC values('CC002','CPU03')
insert into KhaNangCC values('CC002','KB02')
insert into KhaNangCC values('CC002','MB01')
insert into KhaNangCC values('CC002','MB05')
insert into KhaNangCC values('CC002','MNT03')
insert into KhaNangCC values('CC003','HDD01')
insert into KhaNangCC values('CC003','HDD02')
insert into KhaNangCC values('CC003','HDD03')
insert into KhaNangCC values('CC003','MB03')
--------------XEM BANG KHA NANG CC----------------
select *from KhaNangCC
go

---------------NHAP BANG HOA DON------------------
set dateformat dmy
insert into HoaDon values ('N0001','25/01/2006','CC001','')
insert into HoaDon values ('N0002','01/05/2006','CC002','')
insert into HoaDon values ('X0001','12/05/2006','K0001','')
insert into HoaDon values ('X0002','16/06/2006','K0002','')
insert into HoaDon values ('X0003','20/04/2006','K0001','')
--------------XEM BANG HOA DON----------------------
select*from HoaDon
go

----------------NHAP BANG CT HOA DON----------------
insert into CT_HoaDon values('N0001','CPU01',63,10)
insert into CT_HoaDon values('N0001','HDD03',97,7)
insert into CT_HoaDon values('N0001','KB01',3,5)
insert into CT_HoaDon values('N0001','MB02',57,5)
insert into CT_HoaDon values('N0001','MNT01',112,3)
insert into CT_HoaDon values('N0002','CPU02',115,3)
insert into CT_HoaDon values('N0002','KB02',5,7)
insert into CT_HoaDon values('N0002','MNT03',111,5)
insert into CT_HoaDon values('X0001','CPU01',67,2)
insert into CT_HoaDon values('X0001','HDD03',100,2)
insert into CT_HoaDon values('X0001','KB01',5,2)
insert into CT_HoaDon values('X0001','MB02',62,1)
insert into CT_HoaDon values('X0002','CPU01',67,1)
insert into CT_HoaDon values('X0002','KB02',7,3)
insert into CT_HoaDon values('X0002','MNT01',115,2)
insert into CT_HoaDon values('X0003','CPU01',67,1)
insert into CT_HoaDon values('X0003','MNT03',115,2)
----------------XEM BANG CT HOA DON---------------
select*from CT_HoaDon
go

--------------------------TRUY VAN DU LIEU----------------------
--q1: Liet ke cac mat hang thuoc loai dia cung
select *
from HangHoa
where TenHH like '%HDD%'

--q2: Liet ke cac mat hang co so luong ton tren 10
select *
from HangHoa 
where SoLuongTon >= 10

--q3: Cho biet thong tin ve cac NCC o thanh pho Ho Chi Minh
select * 
from DoiTac
where MaDT like '%CC%' and DiaChi like '%HCM%'

--q4: Liet ke cac hoa don nhap hang trong thang 5/2006, thong tin hien thi gom: sohd, ngaylaphd, ten, diachi, dien thoai cua NCC, so mat hang
select A.SoHD, convert(char(10),NgayLapHD,103) as NgayLapHoaDon, B.TenDT,B.DiaChi,B.DienThoai, count(C.MaHH) as SoMatHang
from HoaDon A, DoiTac B, CT_HoaDon C
where A.MaDT=B.MaDT and A.SoHD=C.SoHD and A.SoHD like '%N%' 
group by A.SoHD, NgayLapHD, B.TenDT,B.DiaChi, B.DienThoai
Having month(NgayLapHD) = 5 and year(NgayLapHD) =2006

--q5: Cho biet ten cac NCC co cung cap dia cung 
select distinct A.TenDT
from DoiTac A, KhaNangCC B
where A.MaDT =B.MaDT  and B.MaHH like'%HDD%' 

--q6: Cho biet ten cac NCC co cung cap tat ca cac loai dia cung
--dem sl cac loai dia cung khac nhau trong HH, va tim xem NCC nao cung cap nao cung cap bang so luong 
select B.MaDT, B.TenDT
from HangHoa A, DoiTac B, KhaNangCC C
where A.MaHH = C.MaHH and B.MaDT=C.MaDT and A.MaHH like '%HDD%'
group by B.MaDT, B.TenDT
having count(distinct A.MaHH) =	(select count(distinct E.MaHH)
								from HangHoa E
								where E.MaHH like '%HDD%')			

--q7: Cho biet ten NCC khong cung cap dia cung
select * 
from DoiTac A
where A.MaDT like '%CC%'and A.MaDT not in  (select B.MaDT
											from KhaNangCC B
											where B.MaHH like '%HDD%')
								
--q8: Cho biet thong tin cua mat hang chua ban duoc
select *
from HangHoa A
where A.MaHH not in(select B.MaHH
					from CT_HoaDon B
					where SoHD like '%X%')

--q9: Cho biet ten va tong sl ban cua mat hang ban chay nhat
select A.TenHH, sum(B.SoLuong) as TongSoLuong
from HangHoa A, CT_HoaDon B
where A.MaHH = B.MaHH and SoHD like '%X%'
group by A.TenHH
having sum(B.SoLuong) >= all(select count(SoLuong)
							from CT_HoaDon
							group by MaHH)
							
--q10: Cho biet ten va tong so luong cua mat hang nhap ve it nhat
select A.TenHH, sum(B.SoLuong) as TongSoLuongNhap
from HangHoa A, CT_HoaDon B
where A.MaHH = B.MaHH and SoHD like '%N%'
group by A.TenHH
having sum(B.SoLuong) <= all(select sum(SoLuong)
							from CT_HoaDon
							group by MaHH)	

--q11: Cho biet hoa don nhap nhieu mat hang nhat
select SoHD
from CT_HoaDon
where SoHD like '%N%'
group by SoHD
having count(MaHH) >= all(select count(MaHH)
						  from CT_HoaDon
						  group by MaHH)

--q12: Cho biet cac mat hang khong duoc nhap trong T1/2006
select A.MaHH, A.TenHH
from HangHoa A
group by A.MaHH, A.TenHH
having A.MaHH not in(select MaHH
					from CT_HoaDon E, HoaDon F
					where E.SoHD =F.SoHD and E.SoHD like '%N%' and month(F.NgayLapHD) = 01 and year(F.NgayLapHD) =2006)

--q13: Cho biet ten cac mat hang khong ban duoc trong T6/2006
select A.MaHH, A.TenHH
from HangHoa A
group by A.MaHH, A.TenHH
having A.MaHH not in(select MaHH
					from CT_HoaDon E, HoaDon F
					where E.SoHD =F.SoHD and E.SoHD like '%X%' and month(F.NgayLapHD) = 06)

--q14: Cho biet cua hang ban bao nhieu mat hang
select count(MaHH) as SoMatHang
from HangHoa

--q15: Cho biet so mat hang ma tung NCC co kha nang cung cap
select A.MaDT,A.TenDT, count(MaHH) as SoMatHang
from DoiTac A, KhaNangCC B
where A.MaDT = B.MaDT
group by A.MaDT, A.TenDT

--q16: Cho biet thong tin KH co giao dich voi cua hang nhieu nhat
select A. MaDT, A.TenDT, A.DiaChi, A.DienThoai, count(B.SoHD) as SoLanGD
from DoiTac A, HoaDon B
where A.MaDT = B.MaDT and A.MaDT like '%K%' 
group by A.MaDT, A.TenDT, A.DiaChi, A.DienThoai
having count(B.SoHD) >= all (select count(E.SoHD) as SoLanGD
						from HoaDon E, DoiTac F
						where E.MaDT = F.MaDT
						group by E.MaDT)


--q17: Tinh tong doanh thu nam 2006 
select sum(B.DonGia *b.SoLuong) as TongDoanhThu2006
from HoaDon A, CT_HoaDon B
where A.SoHD = B.SoHD and B.SoHD like '%X%' and year(A.NgayLapHD) =2006

--q18: Cho biet loai mat hang ban chay nhat
select A.MaHH, A.TenHH
from HangHoa A, CT_HoaDon B
where A.MaHH = B.MaHH and B.SoHD like '%X%'
group by A.MaHH, A.TenHH
having Sum(B.SoLuong) >=all (select sum(SoLuong) as SoLuongBan
							from CT_HoaDon 
							where SoHD like '%X%'
							group by MaHH)

--q19: Liet ke thong tin ban hang cua thang 5: MaHH, TenHH, DVT, TongSL, ThanhTien
select A.MaHH, A.TenHH, A.DVT, sum(C.SoLuong) as TongSl, sum(C.DonGia * C.SoLuong) as ThanhTien
from HangHoa A, HoaDon B, CT_HoaDon C 
where A.MaHH = C.MaHH and B.SoHD =C.SoHD and C.SoHD like'%X%' and month(B.NgayLapHD) = 5
group by A.MaHH, A.TenHH, A.DVT

--q20: Liet ke thong tin cua mat hang co nhieu nguoi mua nhat
select A.MaHH, A.TenHH, A.DVT, A.SoLuongTon
from HangHoa A, CT_HoaDon B
where A.MaHH = B.MaHH 
group by A.MaHH, A.TenHH, A.DVT, A.SoLuongTon
having count(B.SoHD) >= all (select count(SoHD)
							from CT_HoaDon
							where SoHD like '%X%'
							group by SoHD)

--q21: Tinh va cap nhat tong tri gia cua cac hoa don
update HoaDon 
set TongTG = (select sum(SoLuong * DonGia) as TongTG
				from  CT_HoaDon 
				where CT_HoaDon.SoHD = HoaDon.SoHD)
select*from HoaDon

---------------------------THU TUC VA HAM------------------------------------
-----------------------------HAM-----------------------------------
--a. Tinh tong so luong nhap trong mot khoang thoi gian cua mot mat hang cho truoc
create function fn_TongSoLuong_Nhap_KhoangTG(@MaHH varchar(5), @ngaybd datetime, @ngaykt datetime)
returns int
as
begin
		declare @TongSoLuongNhap int
		if exists (select * from HangHoa where MaHH = @MaHH)
			begin
			select @TongSoLuongNhap = sum(B.SoLuong) 
			from HoaDon A, CT_HoaDon B
			where A.SoHD = B.SoHD and B.MaHH = @MaHH and B.SoHD like '%N%'
				  and A.NgayLapHD between @ngaybd and @ngaykt
			end
return @TongSoLuongNhap
end
--kiem tra ham
set dateformat dmy
print dbo.fn_TongSoLuong_Nhap_KhoangTG('CPU01','20/01/2006','05/05/2006')

--b. Tinh tong so luong xuat trong mot khoang thoi gian cua mot mat hang cho truoc
create function fn_TongSoLuong_Xuat_KhoangTG(@MaHH varchar(5), @ngaybd datetime, @ngaykt datetime)
returns int
as
begin
		declare @TongSoLuongXuat int
		if exists (select * from HangHoa where MaHH = @MaHH)
			begin
			select @TongSoLuongXuat = sum(B.SoLuong) 
			from HoaDon A, CT_HoaDon B
			where A.SoHD = B.SoHD and B.MaHH = @MaHH and B.SoHD like '%X%'
				  and A.NgayLapHD between @ngaybd and @ngaykt
			end
return @TongSoLuongXuat
end
--kiem tra ham
set dateformat dmy
print dbo.fn_TongSoLuong_Xuat_KhoangTG('CPU01','20/04/2006','13/05/2006')
set dateformat dmy
print dbo.fn_TongSoLuong_Xuat_KhoangTG('CPU01','13/05/2006','15/06/2006')--trong khoang thgian nay khong co xuat

--c.Tinh tong doanh thu trong mot thang cho truoc
create function fn_TongDoanhThu_Thang(@thang int, @nam int)
returns int
as
begin
		declare @TongDoanhThu int
		select @TongDoanhThu = sum(B.DonGia * B.SoLuong)
		from HoaDon A, CT_HoaDon B
		where A.SoHD = B.SoHD and Month(A.NgayLapHD) = @thang and year(A.NgayLapHD) = @nam and B.SoHD like '%X%'
return @TongDoanhThu
end
--kiem tra ham
print dbo.fn_TongDoanhThu_Thang(5,2006)

--d. Tinh tong doanh thu cua mot mat hang trong mot khoang thoi gian cho truoc
create function fn_TongDoanhThu_MotMatHang_KhoangTG(@MaHH varchar(5), @ngaybd datetime, @ngaykt datetime)
returns int
as
begin
		declare @TongDoanhThu int
		if exists (select * from HangHoa where MaHH = @MaHH)
			begin
			select @TongDoanhThu = sum(A.DonGia * A.SoLuong) 
			from CT_HoaDon A, HoaDon B
			where A.SoHD = B.SoHD and A.MaHH = @MaHH and A.SoHD like '%X%' 
			and B.NgayLapHD between @ngaybd and @ngaykt
			end
return @TongDoanhThu
end
--kiem tra ham
set dateformat dmy
print dbo.fn_TongDoanhThu_MotMatHang_KhoangTG('CPU01','20/04/2006','13/05/2006')

--e: Tinh tong so tien nhap hang trong mot khoang thoi gian cho truoc
create function fn_TongSoTien_Nhap_KhoangTG(@ngaybd datetime, @ngaykt datetime)
returns int
as
begin
		declare @TongSoTien int
		select @TongSoTien = sum(B.DonGia * B.SoLuong)
		from HoaDon A, CT_HoaDon B
		where A.SoHD = B.SoHD and A.NgayLapHD between @ngaybd and @ngaykt and B.SoHD like '%N%'
return @TongSoTien
end
--kiem tra ham
set dateformat dmy
print dbo.fn_TongSoTien_Nhap_KhoangTG('17/03/2006','02/05/2006')

--f: tinh tong so tien cua mot hoa don cho truoc
create function fn_TongSoTien_HD(@SoHD char(5))
returns int
as
begin
	declare @TongSoTien int
	if exists (select*from HoaDon where SoHD = @SoHD)
	begin 
		select @TongSoTien = sum(DonGia * SoLuong)
		from CT_HoaDon
		where SoHD =@SoHD 
	end
return @TongSoTien
end
--kiem tra ham
print dbo.fn_TongSoTien_HD('N0001')

----------------------THU TUC---------------------
--a. Cap nhat so luong ton cua mot mat hang khi nhap hang hoac xuat hang
create proc SoLuongTon_MatHang_Nhap_Xuat
@MaHH nvarchar(30),
@SoLuong int,
@LoaiGiaoDich nchar(4) 
as
	if not exists( select * from HangHoa where MaHH = @MaHH)
	begin
		print N'Lỗi: Không tìm thấy mã hàng hoá ' + @MaHH
		return
	end
	if @LoaiGiaoDich =N'Nhập'
	begin 
		update  HangHoa
		set SoLuongTon = SoLuongTon + @SoLuong
		where MaHH = @MaHH
		print N'Nhập hàng thành công!'
		return
	end
	if @LoaiGiaoDich = N'Xuất'
	begin
		if(select SoLuongTon from HangHoa where MaHH = @MaHH) < @SoLuong
		begin
				print N'Lỗi: Không đủ số lượng hàng để xuất!'
				return
		end
		else
				update HangHoa
				set SoLuongTon = SoLuongTon - @SoLuong
				where MaHH = @MaHH
				print N'Xuất hàng thành công!'
				return
	end
go
---Kiem tra thu tuc
exec SoLuongTon_MatHang_Nhap_Xuat 'CPU01',5,N'Nhập'
exec SoLuongTon_MatHang_Nhap_Xuat 'ButDienTu',5,N'Nhập'
exec SoLuongTon_MatHang_Nhap_Xuat 'CPU01',15,N'Xuất'
select * from HangHoa

--b. Cap nhat trong tri gia cua mot hoa don
create proc CapNhat_TriGiaHoaDon
@SoHD char(5)
as
	if not exists(select *from HoaDon where SoHD = @SoHD)
	begin
		print N'Lỗi: Không tìm thấy hoá đơn số' +@SoHD
		return
	end		
	declare @TongTG float
	set @TongTG = (select sum(SoLuong * DonGia)
					  from  CT_HoaDon 
					  where SoHD = @SoHD)
	update HoaDon
	set TongTG = @TongTG
	where SoHD = @SoHD
	print N'Cập nhật trị giá hoá đơn '+@SoHD+ ' thanh cong'
go
--Kiem tra thu tuc
exec CapNhat_TriGiaHoaDon 'N0001'
exec CapNhat_TriGiaHoaDon 'N0002'
exec CapNhat_TriGiaHoaDon 'X0001'
exec CapNhat_TriGiaHoaDon 'X0002'
exec CapNhat_TriGiaHoaDon 'X0003'
select * from HoaDon

--C. in day du thong tin cua mot hoa don
create proc InThongTin_MotHoaDon
@SoHD char(5)
as
	if not exists( select * from HoaDon where SoHD = @SoHD)
	begin
		print N'Lỗi: không tìm thấy số hoá đơn: '+@SoHD
		return
	end
	else
		Select * from HoaDon
		where SoHD = @SoHD
		print N'In hoa don '+@SoHD+' thanh cong!'
go
--kiem tra thu tuc
exec InThongTin_MotHoaDon'N0001'
exec InThongTin_MotHoaDon'HD006'