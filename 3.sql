DROP DATABASE ss8;
CREATE DATABASE ss8;
USE ss8;

CREATE TABLE User(
  user_id int AUTO_INCREMENT PRIMARY KEY,
  name varchar(200) not null,
  email varchar(200) not null unique,
  password varchar(200) not null,
  created_at timestamp default CURRENT_TIMESTAMP
  );
CREATE TABLE Category (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
);
CREATE TABLE Product(
	product_id varchar(10) PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE,
    price Int NOT NULL CHECK (price > 0),
    stock INT DEFAULT 0,
    category_id INT,
    foreign key(category_id)references Category(category_id)
); 
CREATE TABLE `Order` (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(12, 2), 
	user_id INT,
    FOREIGN KEY (user_id) REFERENCES User(user_id)
);
CREATE TABLE Order_Detail (
	order_id INT,
    product_id varchar(10),
    FOREIGN KEY(order_id) references `Order`(order_id),
    FOREIGN KEY(product_id) references Product(product_id),
    quality int not null check (quality > 0),
	price_at_time DECIMAL(10, 2) NOT NULL
);
insert into Category (name, description)
values ('Điện tử', 'Thiết bị công nghệ'),
('Thời trang', 'Quần áo, phụ kiện'),
('Gia dụng', 'Đồ dùng gia đình'),
('Thể thao', 'Thiết bị thể thao'),
('Sách', 'Sách học, kỹ năng, kỹ thuật');

INSERT INTO User (name, email, password) VALUES
('Nguyễn Văn An', 'annv@gmail.com', '123456'),
('Trần Thị Bình', 'binhtt@rikkeisoft.com', '123456'),
('Lê Văn Chiến', 'chienlv@rikkei.academy.com', '123456'),
('Nguyễn Hà Quyên', 'quyennh@rikkei.education.com', '123456'),
('Võ Văn Hải', 'haivv@rikkei.education.com', '123456');
INSERT INTO `Order` (user_id, total_amount) VALUES
(1, 20250000),
(2, 1200000),
(3, 500000),
(4, 30000000),
(5, 800000),
(1, 20000000),
(2, 30000000),
(3, 400000),
(4, 500000),
(5, 800000);

INSERT INTO Order_Detail (order_id, product_id, quality, price_at_time) VALUES
(1, 'P001', 1, 20000000),
(1, 'P003', 1, 250000),
(2, 'P004', 1, 400000),
(2, 'P005', 1, 800000),
(3, 'P003', 2, 250000),
(4, 'P002', 1, 30000000),
(5, 'P005', 1, 800000),
(6, 'P001', 1, 20000000),
(7, 'P002', 1, 30000000),
(8, 'P004', 1, 400000),
(9, 'P003', 2, 250000),
(10, 'P005', 1, 800000);

INSERT INTO Product (product_id, name, price, stock, category_id) VALUES
('P001', 'Iphone 14', 20000000, 10, 1),
('P002', 'Laptop Dell XPS', 30000000, 5, 1),
('P003', 'Áo thun nam', 250000, 50, 2),
('P004', 'Quần jeans nữ', 400000, 40, 2),
('P005', 'Nồi cơm điện Sharp', 800000, 20, 3);

--- 2.1. Truy vấn cơ bản

--- Liệt kê tất cả người dùng trong hệ thống.
select * from user;
--- Liệt kê tên và giá của tất cả sản phẩm.
SELECT name, price FROM Product;
--- Liệt kê tên danh mục và mô tả.
SELECT name, description FROM Category;
--- Liệt kê mã sản phẩm, tên và số lượng tồn kho.
SELECT product_id, name, stock_quantity FROM Product;
--- Liệt kê đơn hàng gồm order_id, user_id, total_amount.
SELECT order_id, user_id, total_amount FROM `Order`;
--- Liệt kê các bản ghi trong bảng Order_Detail.
SELECT * FROM Order_Detail;


--- 2.2 Truy vấn có điều kiện

--- Liệt kê người dùng có email kết thúc bằng “@gmail.com”.
select * from user where email like '%@gmail.com';
--- Liệt kê sản phẩm có giá trên 1 triệu đồng.
select * from product where price > 1000000; 
--- Liệt kê đơn hàng có tổng tiền lớn hơn 5 triệu.
select* from `oder` where total_amount > 5000000;
--- Liệt kê sản phẩm còn hàng (stock > 0).
SELECT * FROM Product WHERE stock_quantity > 0;
--- Liệt kê đơn hàng được tạo sau ngày 2024-06-05.
SELECT * FROM `Order` WHERE created_at > '2024-06-05';
--- Liệt kê danh mục có tên là “Sách”.
SELECT * FROM Category WHERE name = 'Sách';

--- 2.3. Truy vấn có nhóm dữ liệu

--- Đếm số lượng sản phẩm thuộc mỗi danh mục.
select category_id, count(product_id)as product_count from Product group by categoru_id;   
--- Tính tổng số lượng tồn kho theo từng danh mục sản phẩm.
select category.name, sum(product.stock)as total_stock from product as p join categoty as c on p.category_id = c.category_id  group by c.name;
--- Tính tổng tiền mỗi người đã đặt hàng (theo user_id)
select user_id, sum(total_amount) as total_price from `order` group by user_id;
--- Tính số lượng đơn hàng của mỗi người dùng.
select user_id, count(oder_id) as countOrder from `order` group by user_id;
--- Tính số lượng sản phẩm khác nhau trong từng đơn hàng.
select order_id, count(distinct product_id) as count_distinct from order_detail group by order_id;
--- Liệt kê các người dùng có tổng số tiền đơn hàng > 10 triệu.
select user_id, sum(total_amount) as total from `order` group by user_id having total > 10000000;
--- Liệt kê danh mục có tổng số sản phẩm tồn kho > 100.
select category.name, sum(product.stock)as sum_stock from category join product group by category.name having sum_stock > 100; 
--- Liệt kê đơn hàng có nhiều hơn 2 loại sản phẩm.
select order_id from order_detail group by order_id having count(product_id)> 2;
--- Liệt kê người dùng có hơn 1 đơn hàng.
select user_id, count(order_id)as count_order from `order` group by user_id having count_order > 1;