--Tek satırlık yorum ifadeleri cift tire ile baslar...Ancak enter'a bastıgınızda baska bir satıra gecildigi icin sona erer..

/*
Coklu yarım satırını destekleyen yorum sembolleridir...



			T-SQL(Transacted Structured Query Language)

			   T-SQL => Bir veritabanı sorgulama dilidir...Veritabanınız icerisindeki verileri manipule etmek ile ilgilenir...Biz bu ekleme,silme, güncelleme ve okuma/raporlama işlemlerine CRUD(create,read,update,delete)...CRUD işlemlerini SSMS'de T-SQL ile de yapabilirsiniz

			   Aynı zamanda T-SQL bunun dısında veritabanı kullanıcıları ve yetkilerini yönetmek ve aynı zamanda veritabanı nesnelerini yaratmak veya degiştirmek icin de kullanılabilir...

			   T-SQL'in bütün bu işlemleri yapabilen 3 tane bransı vardır...

			   DDL(Data Definition Language) , DML (Data Manipulation Language), DCL (Data Control Language)

			   Aciklamalar => 

			   DDL => Veritabanı nesnelerini yaratmak, yok etmek veya degiştirmek icin kullanılan T-SQL bransıdır...Veri ile asla direkt bir yoldan ilgilenmez...

			   create : yaratmak
			   drop : yok etmek
			   alter: degiştirmek

			   ----------------------
			   DML => Var olan verileri yönetmek veya yeni veri eklemek icin kullanılan T-SQL bransıdır...Bir veriyi silmek, güncellemek okumak veya eklemek icin kullanılır(CRUD)

			   select: okumak(raporlamak)
			   insert : veri eklemek
			   update: veri güncellemek
			   delete : veri silmek

			   -----------

			   DCL => Kullanıcı yetiklendirme, yetki kısıtlama ve olusturma ile ilgilenen T-SQL bransıdır...

			   grant : yetki vermek
			   deny : yetki kısıtlamak
			   revoke : son yapılan yetkilendirme işlemini geri almaktır



			   -----------------------------------------------------------------------------------

			   T-SQL DDL

			   T-SQL'de yazdıgınız kodlar senkron calısır(aynı anda calısır) yani kimin önce tamamlanacagını bilemezler...




			   Syntax (Yazım Kuralları)

			   Önce bir veritabanı yaratmak icin yaratma keyword'umuz olan create yazılır..Sonra database yazarsınız.Sonra yaratmak istediginiz veritabanının ismi yazılır...Ama burada dikkat edin yaratacagınız veritabanı zaten sizde var olan bir isimle cakısmasın...Aynı zamanda clean code icin üstteki veritabanı gösterim sekmesindeki yapıyı master'a cekmelisiniz...


			   Result penceresi ctrl+r tus kombinasyonu ile acılıp kapanabilir...


			   T-SQL'de kod yazarken önce formülü tamamlamalısınız...





*/

create database AkademikScriptDb --AkademikScriptDb isimli bir Database yarat
go --kendinden önceki tamamanlamasını bekle
use AkademikScriptDb --AkademikScriptDb'nin icerisine gir





create table Yazarlar
(
  Id int primary key identity(1,1),
  KullaniciAdi nvarchar(50) not null,
  Sifre nvarchar(50) not null

)

create table YazarProfilleri
(
  Id int foreign key references Yazarlar(Id),
  Isim nvarchar(60) not null,
  SoyIsim nvarchar(50) not null
 
)

create table Editorler
(
 Id int primary key identity(1,1),
 Isim nvarchar(50) not null,
 SoyIsim nvarchar(50) not null
)

--İlişkilerde önce bagımlı tabloyu yazmaya özen gösterin yoksa hata alırsınız

create table Konular
(
 Id int primary key identity(1,1),
 Baslik nvarchar(50) not null
)

create table Makaleler
(
  Id int primary key identity(1,1),
  Icerik nvarchar(MAX) not null,
  YazarId int foreign key references Yazarlar(Id),
  EditorId int foreign key references Editorler(Id),
  KonuId int foreign key references Konular(Id)

)

create table Yorumlar
(
 Id int primary key identity(1,1),
 Icerik nvarchar(1000) not null,
 MakaleId int foreign key references Makaleler(Id)
)

create table Etiketler
( 
 Id int  identity(1,1),
 Adi nvarchar(50) not null,
 primary key(Id)
)

create table MakaleEtiketleri
(
 MakaleId int foreign key references Makaleler(Id),
 EtiketId int foreign key references Etiketler(Id),
 primary key(MakaleId,EtiketId)
)

