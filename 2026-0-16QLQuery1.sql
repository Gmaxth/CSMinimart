Create Database CSMinimart

Alter Database CSMinimart Collate Thai_CI_AS;
--สร้าตารางคนขาย
Create TABLE Employees(
	EmployeeID int identity(1,1) Primary Key,
	Title VARCHAR(20),
	FirstName VARCHAR(50) NOT NULL,
	LastName VARCHAR(50),
	Position VARCHAR(50),
	UserName VARCHAR(20) UNIQUE,
	PasswordHash VARCHAR(255) NOT NULL,
	IsActive BIT NOT NULL DEFAULT 1
);

 INSERT INTO Employees
	(Title, FirstName, LastName, Position, UserName,
	PasswordHash)
VALUES
(N'นางสาว',N'กาญจนา',N'พวงแก้ว','Sale Manager','user1','hashed1');

Select * from Employees

 INSERT INTO Employees
	(Title, FirstName, LastName, Position, UserName,
	PasswordHash)
VALUES
(N'นาย',N'วรเมธ',N'ทะวงษา','Manager','user2','admin123');
--สร้าตารางชนิดสินค้า
CREATE TABLE Categories(
	CategoryID INT IDENTITY(1,1) PRIMARY KEY,
	CategoryName VARCHAR(50) NOT NULL UNIQUE,
	Description VARCHAR(200)
);
INSERT INTO Categories
	(CategoryName, Description)
VALUES
('เครื่องดื่มเย็น','น้ำเปล่า น้ำผลไม้ แอลกอฮอล์');

INSERT INTO Categories
	(CategoryName, Description)
VALUES
('เครื่องปรุง','น้ำปลา ซูรส น้ำตาล');

INSERT INTO Categories
	(CategoryName, Description)
VALUES
('อาหารสำเร็จรูป','กระเพรากล่อง มาม่า ข้าวต้ม');

INSERT INTO Categories
	(CategoryName, Description)
VALUES
('เครื่องสำอาง','น้ำหอม ลิปมัน แป้งแต่งหน้า');

INSERT INTO Categories
	(CategoryName, Description)
VALUES
('เวชภัณฑ์','ยาพาราเซตามอล ยาแก้เกร็ง ซัลซิตาบีน');


SELECT * FROM Categories

--สร้าตารางสินค้า
CREATE TABLE Products(
	ProductID VARCHAR(13) PRIMARY KEY,
	ProductName VARCHAR(100) NOT NULL,
	UnitPrice DECIMAL(10,2) NOT NULL DEFAULT 0,
	UnitsINStock INT NOT NULL DEFAULT 0,
	CategoryID INT NOT NULL,
	Discontinued BIT NOT NULL DEFAULT 0,

	CONSTRAINT CK_Products_UnitPrice
		CHECK (UnitPrice >=0 ),
	CONSTRAINT CK_Products_UnitsInStock
		CHECK (UnitsInStock >= 0 ),
	CONSTRAINT FK_Products_Categories
		FOREIGN KEY (CategoryID)
		REFERENCES Categories(CategoryID)
);

INSERT INTO Products
	(ProductID,ProductName,UnitPrice,UnitsINStock,CategoryID)
VALUES
	('8858757001948','โค้ก',15.00,290,1);
INSERT INTO Products
	(ProductID,ProductName,UnitPrice,UnitsINStock,CategoryID)
VALUES
	('88588009999','สินค้าทดสอบ',10.00,20,1);
INSERT INTO Products
	(ProductID,ProductName,UnitPrice,UnitsINStock,CategoryID)
VALUES
	('88519030189','ปากกาน้ำเงินX-TREME',10.00,50,1);
INSERT INTO Products
	(ProductID,ProductName,UnitPrice,UnitsINStock,CategoryID)
VALUES
	('695303884322','สายCAT8 10เมตร',120.00,20,1);
INSERT INTO Products
	(ProductID,ProductName,UnitPrice,UnitsINStock,CategoryID)
VALUES
	('8850354410812','กาว3mแบบใส',30.00,80,1);
INSERT INTO Products
	(ProductID,ProductName,UnitPrice,UnitsINStock,CategoryID)
VALUES
	('885948903652','หน้ากากอนามัย 3D สีดำ',10.00,50,1);

Select * from Products

--สร้าตารางใบเสร็จ
CREATE TABLE Receipts (
    ReceiptID INT IDENTITY(1,1) PRIMARY KEY,
    ReceiptDate DATETIME NOT NULL 
        DEFAULT GETDATE(), 
    EmployeeID INT NOT NULL,
    TotalCash DECIMAL(10,2) NOT NULL DEFAULT 0,

    CONSTRAINT CK_Receipts_TotalCash
        CHECK (TotalCash >= 0), 

    CONSTRAINT FK_Receipts_Employees
        FOREIGN KEY (EmployeeID) 
        REFERENCES Employees(EmployeeID)
);
--select getdate()


INSERT INTO Receipts
    (EmployeeID, TotalCash)
VALUES
    (1, 115.00);

INSERT INTO Receipts
    (EmployeeID, TotalCash)
VALUES
    (1, 100.00);

--ดูข้อมูลในตารางใบเสร็จ
SELECT * FROM Receipts;

--สร้างตารางรายละเอียด
CREATE TABLE Details (
    ReceiptID INT NOT NULL,
    ProductID VARCHAR(13) NOT NULL,
    UnitPrice DECIMAL(10,2) NOT NULL,
    Quantity INT NOT NULL,

    CONSTRAINT PK_Details
        PRIMARY KEY (ReceiptID, ProductID),

    CONSTRAINT CK_Details_UnitPrice
        CHECK (UnitPrice >= 0),

    CONSTRAINT CK_Details_Quantity
        CHECK (Quantity > 0),

    CONSTRAINT FK_Details_Receipts
        FOREIGN KEY (ReceiptID) 
        REFERENCES Receipts(ReceiptID),

    CONSTRAINT FK_Details_Products
        FOREIGN KEY (ProductID) 
        REFERENCES Products(ProductID)
);
--
INSERT INTO Details
	(ReceiptID,ProductID,UnitPrice,Quantity)
VALUES
	(1,'8858757001948',15.00,3)


--ดูข้อมูลตารางทั้งหมด
SELECT * FROM Employees;
SELECT * FROM Categories;
SELECT * FROM Products;
SELECT * FROM Receipts;
SELECT * FROM Details;