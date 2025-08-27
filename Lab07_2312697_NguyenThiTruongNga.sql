﻿/*	Học phần: Cơ sở dữ liệu
	Lab07: Quản Lý Sinh Viên
	SV thực hiện:	Nguyễn Thị Trường Nga
	Mã SV:			2312697
	Lớp:			CTK47A
	Thời gian:		14/03/2025 - 30/03/1015
*/
----------------LỆNH TẠO CẤU TRÚC CƠ SỞ DỮ LIỆU---------------
create database Lab07_QLSV
go
use Lab07_QLSV
go

------------------TAO BANG KHOA---------------
create table Khoa
(MSKhoa char(2) primary key,
TenKhoa nvarchar(30) not null,
TenTat varchar(10) not null)
go

----------------TAO BANG LOP-----------------
create table Lop
(MSLop char(4) primary key,
TenLop nvarchar(30) not null,
MSKhoa char(2) references Khoa(MSKhoa),
NienKhoa datetime)
go

----------------TAO BANG TINH---------------
create table Tinh
(MSTinh char(2) primary key,
TenTinh nvarchar(20) not null)
go

------------TAO BANG SINH VIEN-----------
create table SinhVien
(MSSV char(7) primary key,
Ho varchar(25) not null,
Ten varchar(10)not null,
NgaySinh datetime,
MSTinh char(2) references Tinh(MSTinh),
NgayNhapHoc datetime,
MSLop char(4) references Lop(MSLop),
Phai char(3) not null,
DiaChi varchar(40) not null,
DienThoai varchar(10))
go

-----------------TAO BANG MON HOC--------------
create table MonHoc
(MSMH char(4) primary key,
TenMH varchar(25) not null,
HeSo tinyint)
go

--------------TAO BANG BANG DIEM-------------
create table BangDiem
(MSSV char(7) references SinhVien(MSSV),
MSMH char(4) references MonHoc(MSMH),
LanThi tinyint,
Diem float)
go

----------------XEM CAC BANG-------------
select*from Khoa
select*from Lop
select*from Tinh
select*from SinhVien
select*from MonHoc
select*from BangDiem

----------Nhap du lieu cho cac bang-------
------------Nhap bang Khoa------------
insert into Khoa values('01',N'Công nghệ thông tin','CNTT')
insert into Khoa values('02',N'Điện tử viễn thông','DTVT')
insert into Khoa values('03',N'Quản trị kinh doanh','QTKD')
insert into Khoa values('04',N'Công nghệ sinh học','CNSH')
------------Xem bang Khoa---------------
select*from Khoa
go

-----------Nhap bang Lop--------------------
set dateformat dmy
insert into Lop values('98TH','Tin hoc khoa 1998','01',1998)
insert into Lop values('98VT','Vien thong khoa 1998','02',1998)
insert into Lop values('99TH','Tin hoc khoa 1999','01',1999)
insert into Lop values('99VT','Vien thong khoa 1999','02',1999)
insert into Lop values('99QT','Quan tri khoa 1999','03',1999)
-------------Xem bang Lop------------------
select*from Lop
go

--------------Nhap bang Tinh--------------
insert into Tinh values ('01','An Giang')
insert into Tinh values ('02','TPHCM')
insert into Tinh values ('03','Dong Nai')
insert into Tinh values ('04','Long An')
insert into Tinh values ('05','Hue')
insert into Tinh values ('06','Ca Mau')
------------Xem bang Tinh--------------
select*from Tinh
go

---------------Nhap bang Sinh Vien------------------
set dateformat dmy
go
insert into SinhVien values ('98TH001','Nguyen Van','An','06/08/80','01','03/09/98','98TH','Yes','12 Tran Hung Dao, Q.1','8234512')
insert into SinhVien values ('98TH002','Le Thi','An','17/10/79','01','03/09/98','98TH','No','23 CMT8, Q.Tan Binh','0303234342')
insert into SinhVien values ('98VT001','Nguyen Duc','Binh','25/11/81','02','03/09/98','98VT','Yes','245 Lac Long Quan,Q.11','8654323')
insert into SinhVien values ('98VT002','Tran Ngoc','Anh','19/08/80','02','03/09/98','98VT','No','242 Tran Hung Dao,Q.1',' ')
insert into SinhVien values ('99TH001','Ly Van Hung','Dung','27/09/81','03','05/10/99','99TH','Yes','178 CMT8, Q.Tan Binh','7563213')
insert into SinhVien values ('99TH002','Van Minh','Hoang','01/01/81','04','05/10/99','99TH','Yes','272 Ly Thuong Kiet, Q.10','8341234')
insert into SinhVien values ('99TH003','Nguyen','Tuan','12/01/80','03','05/10/99','99TH','Yes','162 Tran Hung Dao, Q.5',' ')
insert into SinhVien values ('99TH004','Tran Van','Minh','25/06/81','04','05/10/99','99TH','Yes','147 Dien Bien Phu, Q.3','7236754')
insert into SinhVien values ('99TH005','Nguyen Thai','Minh','01/01/80','04','05/10/99','99TH','Yes','345 Le Dai Hanh, Q.11',' ')
insert into SinhVien values ('99VT001','Le Ngoc','Mai','21/06/82','01','05/10/99','99VT','No','129 Tran Hung Dao, Q.1','0903124534')
insert into SinhVien values ('99QT001','Nguyen Thi','Oanh','19/08/73','04','05/10/99','99QT','No','76 Hung Vuong, Q.5','0901656324')
insert into SinhVien values ('99QT002','Le My','Hanh','20/05/76','04','05/10/99','99QT','No','12 Pham Ngoc Thach, Q.3',' ')
------------------Xem bang Sinh Vien------------------
select*from SinhVien
go

-----------------Nhap bang Mon hoc------------------
insert into MonHoc values ('TA01','Nhap mon tin hoc',2)
insert into MonHoc values ('TA02','Lap trinh co ban',3)
insert into MonHoc values ('TB01','Cau truc du lieu',2)
insert into MonHoc values ('TB02','Co so du lieu',2)
insert into MonHoc values ('QA01','Kinh te vi mo',2)
insert into MonHoc values ('QA02','Quan tri chat luong',3)
insert into MonHoc values ('VA01','Dien tu co ban',2)
insert into MonHoc values ('VA02','Mach so',3)
insert into MonHoc values ('VB01','Truyen so lieu',3)
insert into MonHoc values ('XA01','Vat ly dai cuong',2)
-------------------Xem bang Mon Hoc------------------
select*from MonHoc
go

---------------Nhap bang Bang Diem-----------------
insert into BangDiem values ('98TH001','TA01',1,8.5)
insert into BangDiem values ('98TH001','TA02',1,8)
insert into BangDiem values ('98TH002','TA01',1,4)
insert into BangDiem values ('98TH002','TA01',2,5.5)
insert into BangDiem values ('98TH001','TB01',1,7.5)
insert into BangDiem values ('98TH002','TB01',1,8)
insert into BangDiem values ('98VT001','VA01',1,4)
insert into BangDiem values ('98VT001','VA01',2,5)
insert into BangDiem values ('98VT002','VA02',1,7.5)
insert into BangDiem values ('99TH001','TA01',1,4)
insert into BangDiem values ('99TH001','TA01',2,6)
insert into BangDiem values ('99TH001','TB01',1,6.5)
insert into BangDiem values ('99TH002','TB01',1,10)
insert into BangDiem values ('99TH002','TB02',1,9)
insert into BangDiem values ('99TH003','TA02',1,7.5)
insert into BangDiem values ('99TH003','TB01',1,3)
insert into BangDiem values ('99TH003','TB01',2,6)
insert into BangDiem values ('99TH003','TB02',1,8)
insert into BangDiem values ('99TH004','TB02',1,2)
insert into BangDiem values ('99TH004','TB02',2,4)
insert into BangDiem values ('99TH004','TB02',3,3)
insert into BangDiem values ('99QT001','QA01',1,7)
insert into BangDiem values ('99QT001','QA02',1,6.5)
insert into BangDiem values ('99QT002','QA01',1,8.5)
insert into BangDiem values ('99QT002','QA02',1,9)
-----------------Xem bang Bang Diem-----------------
select*from BangDiem
go

----------------------------TRUY VAN DU LIEU---------------------
--q1: Liet ke mssv, ho, ten, dia chi cua tat ca sinh vien
select MSSV, Ho, Ten, DiaChi
from SinhVien

--q2: Liet ke mssv, ho, ten, ms tinh cua tat ca sinh vien. Sap xep theo MS Tinh, trong cung tinh sap xep theo ho ten cúa sinh vien
select MSSV, Ho,Ten , MSTinh
from SinhVien
order by MSTinh , Ten

--q3: Liet ke cac sinh vien nu cua tinh Long An
select MSSV, Ho, Ten, NgaySinh
from SinhVien A , Tinh B
where A.MSTinh = B.MSTinh and Phai = 'No' and TenTinh =N'Long An'
order by MSSV

--q4: Liet ke cac sinh vien co sinh nhat trong thang gieng
select *
from SinhVien
where month(NgaySinh) =1

--q5: Liet ke cac sinh vien co sinh vien co sinh nhat nham ngay 1/1
select *
from SinhVien
where day(NgaySinh) = 1 and month(NgaySinh) = 1

--q6: Liet ke cac sinh viet co so dien thoai
select *
from SinhVien
where DienThoai is not null and DienThoai <> ' '

--q7:Liet ke cac sinh vien co so  dien thoai di dong
select *
from SinhVien
where DienThoai like '0%'

--q8: Liet ke cac sinh vien ten Minh hoc lop 99TH
select*
from SinhVien
where Ten =N'Minh' and MSLop ='99TH'

--q9: Liet ke cac sinh vien co dia chi o duong Tran Hung Dao
select *
from SinhVien
where DiaChi like '%Tran Hung Dao%'

--q10: liet ke cac sinh vienm có ten lot chu 'Van'(không liet ke nguoi ho 'Van')
select *
from SinhVien
where Ho like '%Van%' and Ho not like 'Van%'

--q11: Liet ke MSSV, Ho Ten, Tuoi cua sinh vien o tinh Long An
select MSSV, Ho+' '+Ten as HoTen , datediff(yy,NgaySinh,NgayNhapHoc) as Tuoi
from SinhVien A , Tinh B
where A.MSTinh = B.MSTinh and TenTinh =N'Long An'
order by MSSV

--q12: Liet ke cac sinh vien nam tu 23 den 28 tuoi
select MSSV, Ho+' '+Ten as HoTen, datediff(yy,NgaySinh,getdate()) as Tuoi
from SinhVien 
where Phai ='Yes' and datediff(yy,NgaySinh,getdate()) between 23 and 28
order by MSSV

--q13: Liet ke cac sinh vien nam tu 32 tuoi tro len va cac sinh vien nu tu 27 tuoi tro len
select  MSSV, Ho, Ten,MSLop,DiaChi,datediff(yy,NgaySinh,getdate()) as Tuoi	
from SinhVien
where (Phai = 'Yes' and datediff(yy,NgaySinh,getdate()) >=32)
	  or (Phai = 'No' and datediff(yy,NgaySinh,getdate()) >=27)

--q14: Liet ke cac sinh vien khi nhap hoc con duoi 18 tuoi hoac da tren 25 tuoi
select MSSV, Ho, Ten,MSLop,DiaChi,datediff(yy,NgaySinh,NgayNhapHoc) as Tuoi
from SinhVien
where DATEDIFF(yy,NgaySinh,NgayNhapHoc) <=18 or DATEDIFF(yy,NgaySinh,NgayNhapHoc) >= 18

--q15: Liet ke danh sach cac sinh vien cua khoa 99(mssv co 2 ky tu la 99)
select *
from SinhVien
where MSSV like '99%'

--q16: Liet ke mssv, diem thi lan 1 mon 'Co so du lieu' cua lop '99TH'
select A.MSSV, B.Diem 
from SinhVien A, BangDiem B, MonHoc C
where A.MSSV = B.MSSV and B.MSMH = C.MSMH and C.TenMH ='Co so du lieu' and A.MSLop = '99TH' and LanThi = 1

--q17: Liet ke MSSV, Ho ten cua sinh vien lop 99TH thi khong dat lan 1 mon Co So Du Lieu
select distinct A.MSSV, Ho+ ' '+Ten as HoTen
from SinhVien A, BangDiem B, MonHoc C
where A.MSSV = B.MSSV and B.MSMH = C.MSMH and C.TenMH ='Co so du lieu' and A.MSLop = '99TH' and LanThi >1

--q18: Liet ke tat ca cac diem thi cua sinh vien co ma so '99TH001' theo: MSMH, TenMH, LanThi, Diem
select C.MSMH, C.TenMH, B.LanThi , B.Diem
from SinhVien A, BangDiem B, MonHoc C
where A.MSSV = B.MSSV and B.MSMH = C.MSMH  and A.MSSV ='99TH001' 

--q19: Liet ke MSSV, Ho Ten, MSLop cua cac sinh vien co diem thi lan 1 mon Co so du lieu tu 8 diem tro len
select  A.MSSV, Ho+ ' '+Ten as HoTen, A.MSLop
from SinhVien A, BangDiem B, MonHoc C
where A.MSSV = B.MSSV and B.MSMH = C.MSMH and C.TenMH ='Co so du lieu' and  LanThi = 1 and Diem >=8

--q20: Liet ke cac tinh khong co sinh vien theo hoc
select * 
from Tinh
where MSTinh not in (select MSTinh
					 from SinhVien
					 group by MSTinh)

--q21: Liet ke cac sinh vien hien chua co diem mon thi nao
select *
from SinhVien
where MSSV not in(select MSSV
				  from BangDiem
				  group by MSSV)

--q22: Thong ke so luong sinh vien o moi lop theo mau: MSLop, TenLop, SLSinhVien
select A.MSLop , A.TenLop, count(MSSV) as SLSinhVien
from Lop A, SinhVien B
where A.MSLop = B.MSLop
group by A.MSLop, A.TenLop

--q23:Thong ke so luong sinh vien o moi tinh theo mau: MSTinh, TenTinh, SoSVNam, SoSvNu, TongCong
select A.MSTinh,
	   A.TenTinh,
	   sum(case  when B.Phai ='Yes' then 1 else 0 end) as SoSVNam, 
	   sum(case  when B.Phai ='No' then 1 else 0 end) as SoSVNu,
	   count(B.MSSV) as TongSoSinhVien
from Tinh A, SinhVien B
where A.MSTinh = B.MSTinh
group by A.MSTinh, A.TenTinh

--q24: Thong ke ket qua thi lan 1 mon 'Co so du lieu' o cac lop theo mau: MSLop, TenLop, SoSVDat, TiLeDat, SoSVKhongDat, TiLeKhongDat
select  A.MSLop, 
		A.TenLop,
		sum(case when B.LanThi = 1 AND D.TenMH = 'Co so du lieu' AND B.Diem >= 5 then 1 else 0 end) as SoSVDat,
		cast(sum(case when B.LanThi = 1 AND D.TenMH = 'Co so du lieu' AND B.Diem >= 5 then 1 else 0 end) * 100.0 / count(C.MSSV) as decimal(5,2)) as TiLeDat,
		sum(case when B.LanThi = 1 AND D.TenMH = 'Co so du lieu' AND B.Diem < 5 then 1 else 0 end) as SoSVKhongDat,
		cast(sum(case when B.LanThi = 1 AND D.TenMH = 'Co so du lieu' AND B.Diem < 5 then 1 else 0 end) * 100.0 / count(C.MSSV) as decimal(5,2)) AS TiLeKhongDat
from Lop A, BangDiem B, SinhVien C, MonHoc D
where C.MSLop = A.MSLop AND C.MSSV = B.MSSV AND D.MSMH = B.MSMH and D.TenMH = 'Co so du lieu'
group by A.MSLop, A.TenLop

--q25: Lọc ra điểm cao nhất trong các lần thi cho các sinh viên theo mẫu sau (điểm in ra của mỗi môn là điểm cao nhất trong các lần thi của môn đó): MSSV, MSMH, Tên MH, Hệ số, Điểm x hệ số
Select  sv.MSSV, bd.MSMH, mh.TenMH, mh.HeSo, max(bd.Diem) * mh.HeSo as Diemxheso
From	SinhVien sv, BangDiem bd, MonHoc mh
Where	sv.MSSV = bd.MSSV and bd.MSMH = mh.MSMH
Group by sv.MSSV, bd.MSMH, mh.TenMH, mh.HeSo

--26) Lập bảng tổng kết theo mẫu sau: MSSV | Họ | Tên | ĐTB. Trong đó: Điểm trungbình (ĐTB) = Tổng (điểm x hệ số) / Tổng hệ số
Select		sv.MSSV, Ho, Ten, cast(sum(Diem * HeSo)/sum(HeSo) as decimal(5,2)) as DTB
From		SinhVien sv, BangDiem bd, MonHoc mh
Where		sv.MSSV = bd.MSSV and mh.MSMH = bd.MSMH
Group by	sv.MSSV, Ho, Ten

--27) Thống kê số lượng sinh viên tỉnh 'Long An' đang theo học ở ở các khoa, theo mẫu sau:Năm học | MSKhoa | TenKhoa | Số lượng SV
Select		year(NgayNhapHoc) as NamHoc, k.MSKhoa, TenKhoa, count(sv.MSLop) as SoLuongSV
From		Tinh t, SinhVien sv, Lop l, Khoa k
Where		t.MSTinh = sv.MSTinh and sv.MSLop = l.MSLop and l.MSKhoa = k.MSKhoa and TenTinh = 'Long An'
Group by	k.MSKhoa, TenKhoa, NgayNhapHoc

---------------------------------HAM VA THU TUC-------------------------
--28: Nhap vao MSSV, in ra bang diem cua sinh vien do theo mau(diem in ra lay diem cao nhat trong cac lan thi): MSMH, Ten MH, He So, Diem
create proc InBangDiem_TheoMSSV
@MSSV char(7)
as 
	if not exists (select * from SinhVien where MSSV = @MSSV)
		print N'Lỗi: Không tìm thấy sinh viên có mã số '+@MSSV
	else
		begin
			select A.MSMH, A.TenMH, A.HeSo, max(B.Diem) as Diem
			from MonHoc A, BangDiem B, SinhVien C
			where A.MSMH = B.MSMH and B.MSSV = C.MSSV and C.MSSV = @MSSV
			group by A.MSMH, A.TenMH, A.HeSo
			print N'In danh sach thành công!'
		end
go
--goi thu tuc de in ra bang diem
exec InBangDiem_TheoMSSV '99TH004'
exec InBangDiem_TheoMSSV '99QT002'
exec InBangDiem_TheoMSSV 'SV00012'

--29: Nhap vao MS Lop, in ra bang tong ket cua lop do theo mau: MSSV, Ho, Ten, DTB, XepLoai
--Viet ham lay diem cao nhat tung mon cua moi sinh vien
create function fn_getmaxdiem (@MSSV char(7), @MSMH char(4))
returns decimal(5,2)
as
begin
    declare @MaxDiem decimal(5,2)
    select @MaxDiem = max(Diem)
    from BangDiem
    where MSSV = @MSSV and MSMH = @MSMH;
return @MaxDiem
end

print dbo.fn_getmaxdiem('98TH001','TA01')
--Thu tuc nhap vao MS Lop, in ra bang tong ket cua lop do theo mau: MSSV, Ho, Ten, DTB, XepLoai
create proc InBangTongKet_Lop
@MSLop char(4)
as 
	
	if not exists (select * from Lop where MSLop = @MSLop)
		print N'Lỗi: không tìm thấy lớp có mã '+@MSLop
	else
		begin			   
			select  sv.MSSV,
					sv.Ho,
					sv.Ten,
					CAST(SUM(dbo.fn_GetMaxDiem(sv.MSSV, mh.MSMH) * mh.HeSo) / SUM(mh.HeSo) AS decimal(5,2)) AS DTB,
					CASE 
						WHEN CAST(SUM(dbo.fn_GetMaxDiem(sv.MSSV, mh.MSMH) * mh.HeSo) / SUM(mh.HeSo) as decimal(5,2)) >= 8.5 THEN N'Giỏi'
						WHEN CAST(SUM(dbo.fn_GetMaxDiem(sv.MSSV, mh.MSMH) * mh.HeSo) / SUM(mh.HeSo) as decimal(5,2)) >= 6.5 THEN N'Khá'
						WHEN CAST(SUM(dbo.fn_GetMaxDiem(sv.MSSV, mh.MSMH) * mh.HeSo) / SUM(mh.HeSo) as decimal(5,2)) >= 5.0 THEN N'Trung Bình'
					ELSE N'Yếu'
					END AS XepLoai
			FROM SinhVien sv, MonHoc mh,BangDiem bd
			WHERE sv.MSLop = @MSLop and bd.MSSV = sv.MSSV and bd.MSMH = mh.MSMH
			GROUP BY sv.MSSV, sv.Ho, sv.Ten
			PRINT N'Xuất bảng tổng kết thành công!'
		end
go

exec InBangTongKet_Lop '99TH'
exec InBangTongKet_Lop '98TH'


--------------------------------------Cap Nhat Du Lieu----------------------------
--30: Tao bang SinhVienTinh trong do chua ho so cac sinh vien (lay tu table Sinhvien) co que quan khong phai o TPHCM. Them thuoc tinh HBong cho table SinhVienTinh
create table SinhVienTinh
(MSSV char(7) primary key,
Ho varchar(25) not null,
Ten varchar(10)not null,
NgaySinh datetime,
MSTinh char(2) references Tinh(MSTinh),
NgayNhapHoc datetime,
MSLop char(4) references Lop(MSLop),
Phai char(3) not null,
DiaChi varchar(40) not null,
DienThoai varchar(10),
HBong int)
go
select *from SinhVienTinh
--Lay du lieu tu bang SinhVien
insert into SinhVienTinh (MSSV, Ho, Ten, NgaySinh, sv.MSTinh, NgayNhapHoc, MSLop, Phai, DiaChi, DienThoai)
select	MSSV, Ho, Ten, NgaySinh, sv.MSTinh, NgayNhapHoc, MSLop, Phai, DiaChi, DienThoai
from	SinhVien sv, Tinh t
where	sv.MSTinh = t.MSTinh and TenTinh <> 'TPHCM'
--Xem bang SinhVienTinh
select *from SinhVienTinh

--31) Cập nhật thuộc tính HBONG trong table SinhVienThanh 10000 cho tất cả các sinh viên.
UPDATE  SinhVienTinh
set		HBong = 10000

select * from SinhVienTinh
--32) Tăng HBONG lên 10% cho các sinh viên nữ.
UPDATE	SinhVienTinh
set	HBong = HBong * 1.1
where	Phai = 'No'

select * from SinhVienTinh
--33) Xóa tất cả các sinh viên có quê quán ở Long An ra khỏi table SinhVienTinh
delete from SinhVienTinh
where		MSSV in (
						Select	sv.MSSV
						From	SinhVienTinh sv, Tinh t
						Where	sv.MSTinh = t.MSTinh and TenTinh = N'Long An'
					)
select * from SinhVienTinh