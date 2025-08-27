﻿﻿/*	Học phần: Cơ sở dữ liệu
	Lab02: Quản Lý Sản Xuất
	SV thực hiện:	Nguyễn Thị Trường Nga
	Mã SV:			2312697
	Lớp:			CTK47A
	Thời gian:		18/2/2025 - 26/03/2025
*/
----------------LỆNH TẠO CẤU TRÚC CƠ SỞ DỮ LIỆU---------------
Create database Lab02_QLSX
go
use Lab02_QLSX
go

-----------------------TAO CAC BANG------------------------
---------Tao bang To San Xuat------------
create table ToSanXuat
(MaTSX char(4) primary key,
TenTSX nvarchar(5) not null)
go

---------Tao bang cong nhan-------------
create table CongNhan
(MaCN char(5) primary key,
Ho nvarchar(30) not null,
Ten nvarchar(10) not null,
Phai nvarchar(3) not null ,
NgaySinh DateTime,
MaTSX char(4) references ToSanXuat(MaTSX))
go

---------Tao bang san pham--------------
create table SanPham
(MaSP char(5) primary key,
TenSP nvarchar(30) not null ,
DVT nvarchar(3) not null,
TienCong float)
go

---------Tao bang thanh pham---------------
create table ThanhPham
(MaCN char(5) references CongNhan(MaCN),
MaSP char(5) references SanPham(MaSP),
Ngay DateTime not null,
SoLuong int,
Primary key(MaCN,MaSP,Ngay))
go

--------------Xem cac bang-----------
Select*from ToSanXuat
Select*from CongNhan
Select*from SanPham
Select*from ThanhPham

---------------- CAI DAT RANG BUOC TOAN VEN-------------------
--r1: Ten to san xuat phai phan biet
alter table ToSanXuat 
add constraint PhanBiet_TenTSX unique(TenTSX)
go

-- kiem tra RBTV
-- insert ToSanXuat values('TS03',N'Tổ 1')
--r2: Ten san pham phai phan biet
alter table SanPham
add constraint PhanBiet_TenSP unique(TenSP)
go

--r3: Tien cong > 0
alter table SanPham
add constraint KiemTra_TienCong check(TienCong >0)
go

--r4: So luong phai nguyen duong
alter table ThanhPham
add constraint KiemTra_SoLuong check(SoLuong >0)
go

--------------------NHAP DU LIEU CHO CAC BANG-----------------
----------Nhap bang To san xuat----------
insert into ToSanXuat values('TS01',N'Tổ 1')
insert into ToSanXuat values('TS02',N'Tổ 2')
----------Xem bang TSX----------
Select * from ToSanXuat
go

---------Nhap bang Cong Nhan--------------
Set Dateformat dmy
insert into CongNhan values('CN001',N'Nguyễn Trường',N'An',N'Nam','12/05/1981','TS01')
insert into CongNhan values('CN002',N'Lê Thị Hồng',N'Gấm',N'Nữ','04/06/1980','TS01')
insert into CongNhan values('CN003',N'Nguyễn Công',N'Thành',N'Nam','04/05/1981','TS02')
insert into CongNhan values('CN004',N'Võ Hữu',N'Hạnh',N'Nam','15/02/1981','TS02')
insert into CongNhan values('CN005',N'Lý Thanh',N'Hân',N'Nữ','03/12/1981','TS01')
------------Xem bang CongNhan-------------
select*from CongNhan
go

-------------Nhap bang san pham---------------
insert into SanPham values('SP001',N'Nồi đất',N'cái',10000)
insert into SanPham values('SP002',N'Chén',N'cái',2000)
insert into SanPham values('SP003',N'Bình gốm nhỏ',N'cái',20000)
insert into SanPham values('SP004',N'Bình gốm lớn',N'cái',25000)
-----------------Xem bang SanPham--------------
select *from SanPham
go

----------------Nhap bang thanh pham------------
Set Dateformat dmy
insert into ThanhPham values('CN001','SP001','01/02/2007',10)
insert into ThanhPham values('CN002','SP001','01/02/2007',5)
insert into ThanhPham values('CN003','SP002','10/01/2007',50)
insert into ThanhPham values('CN004','SP003','12/01/2007',10)
insert into ThanhPham values('CN005','SP002','12/01/2007',100)
insert into ThanhPham values('CN002','SP004','13/02/2007',10)
insert into ThanhPham values('CN001','SP003','14/02/2007',15)
insert into ThanhPham values('CN003','SP001','15/01/2007',20)
insert into ThanhPham values('CN003','SP004','14/02/2007',15)
insert into ThanhPham values('CN004','SP002','30/01/2007',100)
insert into ThanhPham values('CN005','SP003','01/02/2007',50)
insert into ThanhPham values('CN001','SP001','20/02/2007',30)
-----------------Xem bang thanh pham---------------------
select *from ThanhPham
go

-----------------------------TRUY VAN DU LIEU----------------------------------
--q1: Liet ke cac cong nhan theo TSX gom cac thong tin: TenTSX, HoTen, NgaySinh, Phai( xep theo thu tu tang dan cua TenTSX, Ten)
select A.TenTSX, Ho+' '+Ten as Hoten, convert(char(10),NgaySinh,103) as NSinh, Phai
from ToSanXuat A, CongNhan B
where A.MaTSX=B.MaTSX
order by A.TenTSX, B.Ten

--q2: Liet ke cac thanh pham ma cong nhan'Nguyen Tuong An' da lam duoc gom cac thong tin: TenSP, Ngay, SoLuong, Thanh Tien(xep theo thu tu tang dan cua ngay)
select B.TenSP, convert(char(10),Ngay,103) as NgayLamViec, C.SoLuong, (b.TienCong *c.SoLuong) as ThanhTien
from CongNhan A, SanPham B, ThanhPham C
where a.MaCN=c.MaCN and b.MaSP=c.MaSP and Ho+' '+Ten =N'Nguyễn Trường An'
order by Ngay

--q3: Liet ke cac nhan vien khong san xuat binh gom lon
select *
from CongNhan
where MaCN not in(select c. MaCN
				from SanPham B, ThanhPham C
				where B.MaSP=C.MaSP and B.TenSP=N'Bình gốm lớn')

--q4: Liet ke thong tin cac cong nhan san xuat ca 'Noi dat' va 'Binh gom nho'
select distinct a.MaCN, Ho+' '+Ten as Hoten, Phai, convert(char(10),NgaySinh,103) as NSinh
from CongNhan a, ThanhPham b, SanPham c
where a.MaCN=b.MaCN and b.MaSP=c.MaSP and TenSP=N'Nồi đất' 
				and a.MaCN in 
				( select e.MaCN
				from ThanhPham e, SanPham f
				where e.MaSP=f.MaSP and TenSP=N'Bình gốm nhỏ')

--q5: Thong ke so luong cong nhan theo tung to san xuat
select MaTSX, count(MaCN) as SoCN
from CongNhan
group by MaTSX

--q6: Tong so luong thanh pham theo tung loai ma moi cong nhan lam dc( Ho, Ten, TenSP, TongSLThanhPham, TongThanhTien)
select A.Ho,A.Ten, B.TenSP, sum(C.SoLuong) as TongSLThanhPham, sum(B.TienCong *C.SoLuong) as TongThanhTien
from CongNhan A, SanPham B, ThanhPham C
where A.MaCN=C.MaCN and B.MaSP=C.MaSP
group by A.MaCN ,A.Ho, A.Ten, B.TenSP
order by A.Ho, A.Ten, B.TenSP

--q7: Tong so tien cong da tra cho cong nhan trong thang 1 năm 2007
select A.MaCN, Ho+' '+Ten as HoTen, sum(B.TienCong*C.SoLuong) as TienCong
from CongNhan A, SanPham B, ThanhPham C
where A.MaCN=C.MaCN and B.MaSP=C.MaSP and month(Ngay)=1 and year(Ngay) = 2007
group by A.MaCN, A.Ho, A.Ten

--q8: Cho biet san pham san xuat duoc nhieu nhat trong thang 2/2007
select A.MaSP, A.TenSP,A.DVT, Sum(B.SoLuong) as SLSanXuatTrongThang2Nam2007
from SanPham A, ThanhPham B
where A.MaSP=B.MaSP and month(Ngay)=2 and year(Ngay)=2007
group by A.MaSP, A.TenSP, A.DVT
having sum(B.SoLuong)>=all(select sum(E.SoLuong)
						from ThanhPham E
						where month(Ngay)=2 and year(Ngay)=2007
						group by E.MaSP)

--q9: Cho biet cong nhan san xuat dc nhieu 'Chen' nhat
select A.MaCN, Ho+' '+Ten as HoTen, Sum(C.SoLuong) as SLChenSX
from CongNhan A, SanPham B, ThanhPham C
where A.MaCN=C.MaCN and B.MaSP=C.MaSP and TenSP=N'Chén'
group by A.MaCN, A.Ho, A.Ten
Having sum(C.SoLuong) >= all(select sum(F.SoLuong)
							from SanPham E, ThanhPham F
							where E.MaSP = F.MaSP and TenSP = N'Chén'
							group by F.MaCN)

--q10: Tien cong thang 2/2007 cua cong nha co ma so CN002
select A.MaCN, Ho+' '+Ten as HoTen, sum(B.TienCong*C.SoLuong) as TongTienCong
from CongNhan A, SanPham B, ThanhPham C
where A.MaCN=C.MaCN and B.MaSP=C.MaSP and A.MaCN='CN002' and month(Ngay)=2 and year(Ngay)=2007
group by A.MaCN, A.Ho, A.Ten

--q11: Liet ke cac cong nhan co san xuat tu 3 loai san pham tro len 
select A.MaCN, Ho+' '+Ten as HoTen,A.MaTSX, count(distinct B.MaSP) as SoLoaiSP
from CongNhan A, ThanhPham B
where A.MaCN = B.MaCN 
group by A.MaCN, A.Ho, A.Ten, A.MaTSX
Having count(distinct B.MaSP) >=  3

--q12: Cap nhat gia tien cong cua cac loai binh gom them 1000
Update SanPham
Set TienCong = TienCong + 1000
where TenSP like N'%gốm%'
-- xem ket qua cap nhat
select * from SanPham

--q13: Thêm bộ<'CN006','Lê Thị','Lan','Nữ','TS02'> vào bảng CongNhan
insert into CongNhan values ('CN006', N'Lê Thị', N'Lan', N'Nữ', null,'TS02')
Select * from CongNhan
go

-------------------------------THU TUC VA HAM------------------------------
---------------------------------HAM---------------------------
--a. tinh tong so cong nhan cua mot to san xuat cho truoc
create function fn_TinhTongCN(@MaTSX char(4)) 
returns int
as
Begin
		declare @TongCN int
		if exists (select * from CongNhan where MaTSX = @MaTSX)
		--Neu ton tai trong csdl mot MaTSX giong MaTSX cho truoc
		-- Tinh Tong
			begin
			select @TongCN = count(MaCN)
			from CongNhan A
			where A.MaTSX = @MaTSX
			End
return @TongCN
end
--kiem tra ham
print dbo.fn_TinhTongCN('TS01')-- in ra 3
print dbo.fn_TinhTongCN('TS03')--khong co MaTSX trong CSDL nen khong in ra

--b. Tinh tong san luong san xuat trong mot thang cua mot loai san pham cho truoc
create function fn_TongSanLuong_MotThang_SanPham(@MaSP char(5), @Thang int, @Nam int)
returns int
as
begin
		declare @TongSanLuong int
		if exists(select*from ThanhPham where MaSP =@MaSP)
			begin
			select @TongSanLuong=sum(SoLuong)
			from ThanhPham A
			where A.MaSP = @MaSP and Month(A.Ngay)=@Thang and year(A.Ngay) = @Nam
			end
		else
			return 0
return @TongSanLuong
end
--kiem tra ham
print dbo.fn_TongSanLuong_MotThang_SanPham('SP001',01,2007)
print dbo.fn_TongSanLuong_MotThang_SanPham('SP005',01,2007)

--c. Tinh tong tien cong thang cua mot cong nhan cho truoc
create function fn_TongTienCong_CongNhan(@MaCN char(5),@Thang int,@Nam int)
returns int
as
begin	
		declare @TongTienCong float
		if exists (select * from ThanhPham where MaCN =@MaCN)
			begin 
			select @TongTienCong = SUM(A.TienCong * B.SoLuong)
			from  SanPham A, ThanhPham B
			where A.MaSP = B.MaSP and B.MaCN = @MaCN and Month(B.Ngay)=@Thang and year(B.Ngay) = @Nam
			end
return @TongTienCong
end
--kiem tra ham
print dbo.fn_TongTienCong_CongNhan('CN001',2,2007)

--d. Tinh tong thu nhap trong nam cua mot TSX cho truoc 
create function fn_TongThuNhapNamTSX(@MaTSX char(4), @Nam int)
returns int
as
begin
		declare @TongThuNhapTSX int
		if exists (select * from CongNhan where MaTSX = @MaTSX)
			begin 
			select @TongThuNhapTSX = sum(B.TienCong * C.SoLuong)
			from CongNhan A, SanPham B, ThanhPham C
			where A.MaCN = C.MaCN  and B.MaSP = C.MaSP and A.MaTSX = @MaTSX and year(C.Ngay) =@Nam
			end
return @TongThuNhapTSX
end
--kiem tra ham
print dbo.fn_TongThuNhapNamTSX('TS01',2007)

--e. tinh tong san luong san xuat cua mot loai san pham trongg mot khoang thoi gian cho truoc
create function fn_TongSL_SanPham_KhoangTG(@MaSP char(5), @ngaybd datetime, @ngaykt datetime)
returns int
as
begin 
		declare @TongSanLuong int 
		if exists (select * from ThanhPham where MaSP =@MaSP)
			begin 
			select @TongSanLuong = sum(SoLuong)
			from ThanhPham
			where MaSP = @MaSP and Ngay between @ngaybd and @ngaykt
			end
return @TongSanLuong
end
--kiem tra ham
set dateformat dmy
print dbo.fn_TongSL_SanPham_KhoangTG('SP001','01/02/2007','15/02/2007')

---------------------------------THU TUC--------------------------
--a. In danh sach cac cong nhan cua mot to san xuat cho truoc
create proc InDanhSachCN_TSX @MaTSX char(4)
as
	if exists (select *from ToSanXuat where MaTSX = @MaTSX)
		select * from CongNhan 
		where MaTSX = @MaTSX
	else
		print N' Không có tổ '+@MaTSX+' trong CSDL'
go
--goi thuc hien thu tuc
exec InDanhSachCN_TSX 'TS01'

--b. In bang cham cong san xuat trong thang cua mot CN cho truoc(TenSP, DVT, SL san xuat trong thang, don gia, thanh tien)
create proc InBangChamCongCN_Thang
@MaCN char(5),
@Thang int
as
	if exists(select *from CongNhan where MaCN =@MaCN)
		select A.TenSP, A.DVT, Sum(B.SoLuong) as SLSanXuat_TrongThang, (A.TienCong * b.SoLuong) as ThanhTien
		from SanPham A, ThanhPham B
		where A.MaSP =b.MaSP and B.MaCN = @MaCN and month(B.Ngay) = @Thang
		group by A.TenSP, A.DVT,B.SoLuong, A.TienCong
	else 
		print N'Không có công nhân mã số: '+@MaCN+' trong CSDL'
go
--goi thuc hien thu tuc
exec InBangChamCongCN_Thang 'CN001',2
