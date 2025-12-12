CREATE DATABASE BookStoreDB;
GO

USE BookStoreDB;
GO

-- =============== PUBLISHER ===============
CREATE TABLE Publisher
(
    PublisherId INT IDENTITY PRIMARY KEY,
    PublisherName NVARCHAR(200),
    Phone VARCHAR(30),
    Address NVARCHAR(200)
);
GO

-- =============== CATEGORY ===============
CREATE TABLE Category
(
    CategoryId INT IDENTITY PRIMARY KEY,
    CategoryName NVARCHAR(100)
);
GO

-- =============== BOOK ===============
CREATE TABLE Book
(
    BookId VARCHAR(10) PRIMARY KEY,
    Title NVARCHAR(200) NOT NULL,
    Author NVARCHAR(100),
    Release INT,
    Price FLOAT,
    Description NTEXT,
    Picture NVARCHAR(100),
    PublisherId INT FOREIGN KEY REFERENCES Publisher(PublisherId),
    CategoryId INT FOREIGN KEY REFERENCES Category(CategoryId)
);
GO

-- =============== ACCOUNT ===============
CREATE TABLE Account
(
    AccountId VARCHAR(36) PRIMARY KEY,
    Username VARCHAR(64) NOT NULL,
    Password VARCHAR(256),
    FullName NVARCHAR(100),
    Picture VARCHAR(512),
    Email VARCHAR(64),
    Address NVARCHAR(512),
    Phone VARCHAR(64),
    IsAdmin BIT,
    Active BIT
);
GO

-- =============== ORDERBOOK ===============
CREATE TABLE OrderBook
(
    OrderId VARCHAR(16) PRIMARY KEY,
    OrderDate DATETIME,
    AccountId VARCHAR(36) FOREIGN KEY REFERENCES Account(AccountId),
    ReceiveAddress NVARCHAR(512),
    ReceivePhone VARCHAR(64),
    OrderReceive DATETIME,
    Note NVARCHAR(512),
    Status VARCHAR(16)
);
GO

-- =============== ORDERDETAIL ===============
CREATE TABLE OrderDetail
(
    OrderDetailId INT IDENTITY PRIMARY KEY,
    OrderId VARCHAR(16) FOREIGN KEY REFERENCES OrderBook(OrderId),
    BookId VARCHAR(10) FOREIGN KEY REFERENCES Book(BookId),
    Quantity INT,
    Price INT,
    TotalMoney AS Quantity * Price
);
GO


-- =============== INSERT DATA PUBLISHER ===============
INSERT INTO Publisher VALUES (N'Nhà xuất bản trẻ','098746533',N'Hà Nội');
INSERT INTO Publisher VALUES (N'Nhà xuất bản kim đồng','096833435',N'Hà Nội');
INSERT INTO Publisher VALUES (N'Nhà xuất bản tri thức','097987653',N'Hà Nội');
INSERT INTO Publisher VALUES (N'Nhà xuất bản giáo dục','091956464',N'Hà Nội');
INSERT INTO Publisher VALUES (N'Nhà xuất bản lao động','091956464',N'Hà Nội');

-- =============== INSERT DATA CATEGORY ===============
INSERT INTO Category VALUES (N'Sách kinh tế');
INSERT INTO Category VALUES (N'Sách tin học');
INSERT INTO Category VALUES (N'Sách thiếu nhi');
INSERT INTO Category VALUES (N'Sách nấu ăn');
INSERT INTO Category VALUES (N'Sách văn học');

-- =============== INSERT DATA BOOK ===============
INSERT Book VALUES('P67934',N'Đường Đến Thành Công Của Jack Ma',N'Brad Schepp, Debra Schepp',2015,250000,N'chưa có mô tả','images/books/P67934.jpg',5,1);
INSERT Book VALUES('P68050',N'Đừng Bao Giờ Đi Ăn Một Mình',N'Tahl Raz, Keith Ferrazzi',2016,95000,N'chưa có mô tả','images/books/P68050.jpg',1,1);
INSERT Book VALUES('P68066',N'Vô Thường',N'Nguyễn Bảo Trung',2016,75000,N'chưa có mô tả','images/books/P68066.jpg',5,5);
INSERT Book VALUES('P68009',N'Siêu Mèo Capoo',N'Á Lạp',2016,5800,N'chưa có mô tả','images/books/P68009.jpg',2,3);
INSERT Book VALUES('P67842',N'Shin - Cậu Bé Bút Chì',N'Yoshito Usui ',2016,18000,N'chưa có mô tả','images/books/P67842.jpg',2,3);
INSERT Book VALUES('P67848',N'Chie - Cô Bé Hạt Tiêu',N'Etsumi Haruki',2016,28000,N'chưa có mô tả','images/books/P67848.jpg',2,3);
INSERT Book VALUES('P63952',N'Kung Fu Panda',N'Ngọc Linh',2016,28500,N'chưa có mô tả','images/books/P63952.jpg',2,3);
INSERT Book VALUES('P68102',N'Dạy Con Làm Giàu - Tập 9: Những Bí Mật Về Tiền Bạc Mà Bạn Không Học Ở Nhà Trường!',N'Robert T. Kiyosaki',2015,32000,N'chưa có mô tả','images/books/P68102.jpg',1,1);
INSERT Book VALUES('P68101',N'Dạy Con Làm Giàu - Tập 8: Để Có Những Đồng Tiền Tích Cực',N'Robert T. Kiyosaki',2015,32000,N'chưa có mô tả','images/books/P68101.jpg',1,1);
INSERT Book VALUES('P67957',N'36 Kế Trong Kinh Doanh Hiện Đại',N'Lan Bercu',2016,95000,N'chưa có mô tả','images/books/P67957.jpg',1,1);
INSERT Book VALUES('P67821',N'Mật Mã Champa - Phát Hành Dự Kiến',N'Giản Tư Hải',2016,113000,N'chưa có mô tả','images/books/P67821.jpg',1,5);
INSERT Book VALUES('P67687',N'Vui buồn trong hộp',N'Đoàn Bảo Châu',2015,250000,N'chưa có mô tả','images/books/P67687.jpg',1,5);

-- =============== INSERT DATA ACCOUNT ===============
INSERT INTO Account VALUES (NEWID(),'admin',LOWER(CONVERT(VARCHAR(32),HASHBYTES('md5','admin123456'),2)),N'Lại Đức Chung','images/accounts/chunngld.jpg','chungld.hanam@gmail.com','Hà Nam','0968018161',1,1);
INSERT INTO Account VALUES (NEWID(),'member01',LOWER(CONVERT(VARCHAR(32),HASHBYTES('md5','member01123456'),2)),N'Nguyễn Thị Hòa','images/members/hoant.jpg','baohoa@gmail.com','Hà Nam','0968018162',0,1);

-- =============== INSERT DATA ORDERBOOK ===============
INSERT INTO OrderBook VALUES('20200526102704','2020-05-26','56EDA78A-FBBD-4D29-8115-8D5DC366503F','Hà Nam','0968018162',GETDATE(),N'Giao hàng giờ hành chính','New');

-- =============== INSERT DATA ORDERDETAIL ===============
INSERT INTO OrderDetail (OrderId,BookId,Quantity,Price) VALUES('20200526102704','P68050',2,95000);
INSERT INTO OrderDetail (OrderId,BookId,Quantity,Price) VALUES('20200526102704','P67934',2,250000);
INSERT INTO OrderDetail (OrderId,BookId,Quantity,Price) VALUES('20200526102704','P68102',1,32000);
GO
USE master;
GO

-- Tạo user trong SQL Server (nếu chưa có)
CREATE LOGIN [LAPTOP-BKQ2AD42\hellopc] FROM WINDOWS;
GO

-- Cấp quyền truy cập database BookStoreDB
USE BookStoreDB;
CREATE USER [LAPTOP-BKQ2AD42\hellopc] FOR LOGIN [LAPTOP-BKQ2AD42\hellopc];
ALTER ROLE db_owner ADD MEMBER [LAPTOP-BKQ2AD42\hellopc];
GO
