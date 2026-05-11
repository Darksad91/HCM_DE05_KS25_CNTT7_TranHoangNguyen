CREATE DATABASE hackathon_db;
USE hackathon_db;

-- 1. Bảng Customers
CREATE TABLE customers(
    customer_id VARCHAR(5) PRIMARY KEY NOT NULL,
    customer_name VARCHAR(100) NOT NULL,
    customer_email VARCHAR(100) UNIQUE NOT NULL,
    customer_phone VARCHAR(15) UNIQUE NOT NULL,
    customer_address VARCHAR(255) NOT NULL
);

-- 2. Bảng Products
CREATE TABLE products(
    product_id VARCHAR(5) PRIMARY KEY NOT NULL,
    product_name VARCHAR(50) NOT NULL,
    product_price DECIMAL(10,2) NOT NULL,
    category VARCHAR(20) NOT NULL,
    stock_quantity INT NOT NULL
);

-- 3. Bảng Orders
CREATE TABLE orders(
    order_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    customer_id VARCHAR(5) NOT NULL,
    product_id VARCHAR(5) NOT NULL,
    order_date DATE NOT NULL,
    order_quantity INT NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,

    FOREIGN KEY(customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY(product_id) REFERENCES products(product_id)
);

-- 4. Bảng Payments
CREATE TABLE payments(
    payment_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    order_id INT NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    payment_date DATE NOT NULL,
    payment_status VARCHAR(50) NOT NULL,

    FOREIGN KEY(order_id) REFERENCES orders(order_id)
);

-- INSERT Dữ liệu Customers
INSERT INTO customers VALUES
('C001','Nguyen Anh Tu','tu.nguyen@example.com', '0987654321', 'Hanoi'),
('C002','Tran Thi Mai','mai.tran@example.com', '0987654322', 'Ho Chi Minh'),
('C003','Le Minh Hoang','hoang.le@example.com', '0987654323', 'Danang'),
('C004','Pham Hoang Nam','nam.pham@example.com', '0987654324', 'Hue'),
('C005','Vu Minh Thu','thu.vu@example.com', '0987654325', 'Hai Phong');

-- INSERT Dữ liệu Products
INSERT INTO products VALUES
('P001','Laptop Dell', 15000.00, 'Electronics', 10),
('P002','iPhone 15', 20000.00, 'Electronics', 5),
('P003','T-Shirt', 200.00, 'Clothing', 50),
('P004','Running shoes', 1500.00, 'Footwear', 20),
('P005','Table Lamp', 500.00, 'Furniture', 15);

-- INSERT Dữ liệu Orders
INSERT INTO orders(order_id, customer_id, product_id, order_date, order_quantity, total_amount) VALUES
(1,'C001','P001', '2025-06-01', 1, 15000.00),
(2,'C002','P003', '2025-06-02', 2, 400.00),
(3,'C003','P002', '2025-06-03', 1, 20000.00),
(4,'C001','P004', '2025-06-03', 1, 1500.00),
(5,'C005','P001', '2025-06-04', 2, 30000.00);

-- INSERT Dữ liệu Payment
INSERT INTO payments(payment_id, order_id, payment_date, payment_method, payment_status) VALUES
(1,1, '2025-06-01','Banking', 'Paid'),
(2,2, '2025-06-02', 'Cash', 'Paid'),
(3,3, '2025-06-03', 'Credit Card', 'Paid'),
(4,4, '2025-06-04', 'Banking', 'Pending'),
(5,5, '2025-06-05', 'Credit Card', 'Paid');

-- Câu truy vấn xem dữ liệu
SELECT *
FROM customers;

SELECT *
FROM products;

SELECT *
FROM orders;

SELECT *
FROM payments;

-- PHAN 2: TRUY VẤN DỮ LIỆU CƠ BẢN
-- Câu 3: Cập nhật thông tin khách hàng.
UPDATE customers
SET customer_phone = '0999888777'
WHERE customer_id = 'C001';

-- Câu 4: Thay đổi kho hàng
UPDATE products
SET stock_quantity = (stock_quantity + 50) AND product_price * 0.1;

-- Câu 5: Xoá bản ghi trong payments
DELETE FROM payments
WHERE payment_status = 'Pending';

-- Câu 6: liệt kê danh sách sản phẩm.
SELECT product_id, product_name, product_price
FROM products
WHERE category = 'Electronics' AND product_price > 10000;

-- Câu 7: Lấy thông tin của những khách hàng có họ Nguyen
SELECT customer_name, customer_email, customer_address
FROM customers
WHERE customer_name LIKE 'NGUYEN%';

-- Câu 8: Hiển thị danh sách tất cả các đơn hàng. Kết quả sắp xếp theo total_amount
SELECT order_id, order_date, total_amount
FROM orders
ORDER BY total_amount DESC;

-- Câu 9: Lấy thông tin 3 bản ghi thanh toán mới nhất theo payment_date trong bản Payment
SELECT *
FROM payments
ORDER BY payment_date DESC
LIMIT 3;

-- Câu 10: Hiển thị thông tin sản phẩm, bỏ qua 2 bản ghi đầu và lấy 3 bản tiếp
SELECT product_id, product_name
FROM products
LIMIT 3
OFFSET 2;

-- PHẦN 3: TRUY VẤN DỮ LIỆU NÂNG CAO
-- Câu 11: Hiển thị danh sách đơn hàng,. Chỉ lấy những đơn hàng có total_amount > 1000
SELECT order_id, customer_name, product_name, total_amount
FROM orders
JOIN customers
ON orders.customer_id = customers.customer_id
JOIN products
ON orders.product_id = products.product_id
WHERE total_amount > 1000;

-- Câu 12: Liệt kê sản phẩm. Kết quả phải bao gồm những sản phẩm chưa được đặt hàng

-- Câu 13: Tính tổng doanh thu của từng loại sản phẩm 

-- Câu 14: Thống kê số lượng đơn hàng và hiển thị đã đặt từ 2 đơn trở lên

-- Câu 15: Lấy thông tin chi tiết các đơn hàng có giá trị đơn hàng cao hơn AVG()
SELECT order_id, customers.customer_name, product_name, total_amount
FROM orders
JOIN customers
ON orders.customer_id = customers.customer_id
JOIN products
ON orders.product_id = products.product_id
WHERE products.product_price > (SELECT AVG(product_price)
											FROM products);
-- (7,440)

-- Câu 16: Hiển thị thông tin những khách hàng đã từng mua sản phẩm có danh mục 'ELECTRONICS'

-- Câu 17: Hiển thị tổng hợp thông tin
SELECT orders.order_id, customer_name, product_name, payment_method, payment_status
FROM orders
JOIN customers
ON orders.customer_id = customers.customer_id
JOIN products
ON orders.product_id = products.product_id
JOIN payments
ON orders.order_id = payments.payment_id;