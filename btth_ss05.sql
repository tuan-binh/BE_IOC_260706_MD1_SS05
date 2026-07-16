create database db_btth_ss05;

-- 1. Tạo bảng Danh mục sản phẩm (Categories)
CREATE TABLE Categories
(
    CategoryID   INT PRIMARY KEY,
    CategoryName VARCHAR(100) NOT NULL
);

-- 2. Tạo bảng Sản phẩm (Products)
CREATE TABLE Products
(
    ProductID   INT PRIMARY KEY,
    ProductName VARCHAR(150)   NOT NULL,
    Price       DECIMAL(15, 2) NOT NULL,
    CategoryID  INT,
    FOREIGN KEY (CategoryID) REFERENCES Categories (CategoryID)
);

-- 3. Tạo bảng Hóa đơn bán hàng (Sales)
CREATE TABLE Sales
(
    SaleID    INT PRIMARY KEY,
    ProductID INT,
    Quantity  INT            NOT NULL,
    Amount    DECIMAL(15, 2) NOT NULL,
    SaleDate  DATE           NOT NULL,
    FOREIGN KEY (ProductID) REFERENCES Products (ProductID)
);

-- Chèn dữ liệu vào bảng Categories (Danh mục)
INSERT INTO Categories (CategoryID, CategoryName)
VALUES (1, 'Điện thoại'),
       (2, 'Laptop'),
       (3, 'Phụ kiện'),
       (4, 'Tủ lạnh'),
       (5, 'Thiết bị gia dụng chưa có sản phẩm');
-- Danh mục trống để test LEFT JOIN

-- Chèn dữ liệu vào bảng Products (Sản phẩm)
INSERT INTO Products (ProductID, ProductName, Price, CategoryID)
VALUES (101, 'iPhone 15 Pro Max', 34000000.00, 1),
       (102, 'Samsung Galaxy S24 Ultra', 30000000.00, 1),
       (103, 'MacBook Pro M3', 45000000.00, 2),
       (104, 'Dell XPS 13', 35000000.00, 2),
       (105, 'Tai nghe AirPods Pro', 5500000.00, 3),
       (106, 'Cáp sạc nhanh 20W', 500000.00, 3),
       (107, 'Tủ lạnh Samsung Inverter 400L', 12000000.00, 4),
       (108, 'Sản phẩm ế (Không ai mua)', 1500000.00, 3);
-- Sản phẩm không có doanh số để test lọc

-- Chèn dữ liệu vào bảng Sales (Lịch sử bán hàng)
-- Lưu ý: Cột Amount = Quantity * Price (hoặc có thể áp dụng giảm giá tùy hóa đơn)
INSERT INTO Sales (SaleID, ProductID, Quantity, Amount, SaleDate)
VALUES (1, 101, 1, 34000000.00, '2026-07-01'), -- Bán 1 iPhone
       (2, 101, 2, 68000000.00, '2026-07-05'), -- Bán thêm 2 iPhone
       (3, 102, 1, 30000000.00, '2026-07-02'), -- Bán 1 Samsung
       (4, 103, 1, 45000000.00, '2026-07-03'), -- Bán 1 MacBook
       (5, 105, 3, 16500000.00, '2026-07-04'), -- Bán 3 AirPods
       (6, 106, 10, 5000000.00, '2026-07-04'), -- Bán 10 Cáp sạc (Doanh số thấp < 10tr)
       (7, 106, 5, 2500000.00, '2026-07-06'),  -- Bán thêm 5 Cáp sạc
       (8, 107, 1, 12000000.00, '2026-07-07');
-- Bán 1 Tủ lạnh


-- câu 1:  Lấy ra danh sách toàn bộ sản phẩm bao gồm: Mã sản phẩm, Tên sản phẩm và Tên danh mục của sản phẩm đó;
select p.ProductID, p.ProductName, c.CategoryName
from products p
         join categories c on p.CategoryID = c.CategoryID;

-- câu 2:
select c.*, count(p.ProductID)
from categories c
         join products p on c.CategoryID = p.CategoryID
group by c.CategoryID;

-- câu 3:
select p.ProductID, p.ProductName, sum(s.Quantity), SUM(s.Amount)
from sales s
         join products p on s.ProductID = p.ProductID
group by p.ProductID;

-- câu 4:
select p.ProductID, p.ProductName, sum(s.Quantity), SUM(s.Amount)
from sales s
         join products p on s.ProductID = p.ProductID
group by p.ProductID
having sum(s.Amount) >= 10000000;

-- câu 5:
-- 1. tìm ra danh sách id sản phẩm mà có danh mục là điện thoại
select p.ProductID
from products p
         join categories c on p.CategoryID = c.CategoryID
where c.CategoryName = 'Điện thoại';
-- 2. tìm ra sale mà nằm trong danh sách sản phẩm thuộc điện thoại
select * from sales where ProductID IN (select p.ProductID
                                        from products p
                                                 join categories c on p.CategoryID = c.CategoryID
                                        where c.CategoryName = 'Điện thoại');