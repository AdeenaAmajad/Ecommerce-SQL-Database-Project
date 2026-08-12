USE ecommerce;
INSERT INTO Categories (category_name)
VALUES
('Electronics'),
('Fashion'),
('Home & Kitchen'),
('Beauty & Personal Care'),
('Sports & Fitness'),
('Books'),
('Toys & Games'),
('Groceries'),
('Health & Wellness'),
('Automotive');
INSERT INTO Suppliers
(supplier_name, supplier_email, supplier_phone, supplier_address)
VALUES
('Tech World', 'contact@techworld.com', '03001234567', 'Karachi'),
('Fashion Hub', 'info@fashionhub.com', '03011234568', 'Lahore'),
('Home Essentials', 'support@homeessentials.com', '03021234569', 'Islamabad'),
('Beauty Care', 'sales@beautycare.com', '03031234570', 'Karachi'),
('Sports Zone', 'info@sportszone.com', '03041234571', 'Lahore'),
('Book Planet', 'contact@bookplanet.com', '03051234572', 'Islamabad'),
('Toy World', 'support@toyworld.com', '03061234573', 'Faisalabad'),
('Fresh Mart', 'sales@freshmart.com', '03071234574', 'Multan'),
('Health Plus', 'info@healthplus.com', '03081234575', 'Peshawar'),
('Auto Parts Ltd', 'contact@autoparts.com', '03091234576', 'Karachi');
 INSERT INTO Customers
(Customer_name, customer_email, customer_address)
VALUES
('Ali Khan', 'ali.khan@gmail.com', 'House 12, Block 5, Gulshan-e-Iqbal, Karachi'),
('Ayesha Ahmed', 'ayesha.ahmed@gmail.com', 'House 45, Johar Town, Lahore'),
('Ahmed Raza', 'ahmed.raza@gmail.com', 'Street 10, G-11, Islamabad'),
('Fatima Noor', 'fatima.noor@gmail.com', 'Flat 8, Clifton Block 2, Karachi'),
('Usman Ali', 'usman.ali@gmail.com', 'House 90, Peoples Colony, Faisalabad'),
('Hira Khan', 'hira.khan@gmail.com', 'Street 5, Cantt, Multan'),
('Bilal Ahmed', 'bilal.ahmed@gmail.com', 'House 18, University Town, Peshawar'),
('Zain Malik', 'zain.malik@gmail.com', 'House 33, Satellite Town, Rawalpindi'),
('Mariam Asif', 'mariam.asif@gmail.com', 'House 15, DHA Phase 6, Lahore'),
('Hamza Sheikh', 'hamza.sheikh@gmail.com', 'Flat 12, North Nazimabad, Karachi'),
('Sara Iqbal', 'sara.iqbal@gmail.com', 'House 27, F-10, Islamabad'),
('Talha Javed', 'talha.javed@gmail.com', 'House 61, Gulgasht Colony, Multan'),
('Areeba Hassan', 'areeba.hassan@gmail.com', 'House 88, Model Town, Lahore'),
('Danish Raza', 'danish.raza@gmail.com', 'House 22, DHA Phase 2, Karachi'),
('Noor Fatima', 'noor.fatima@gmail.com', 'Street 9, Hayatabad, Peshawar'),
('Saad Khan', 'saad.khan@gmail.com', 'House 41, Madina Town, Faisalabad'),
('Iqra Ahmed', 'iqra.ahmed@gmail.com', 'House 55, Bahria Town, Rawalpindi'),
('Abdullah Tariq', 'abdullah.tariq@gmail.com', 'House 14, G-13, Islamabad'),
('Mehwish Ali', 'mehwish.ali@gmail.com', 'Flat 5, PECHS Block 6, Karachi'),
('Hassan Rauf', 'hassan.rauf@gmail.com', 'House 72, Wapda Town, Lahore');
INSERT INTO Products
(product_name, category_id, supplier_id, price)
VALUES
('iPhone 15', 1, 1, 289999.00),
('Samsung Galaxy S24', 1, 1, 259999.00),
('Dell Inspiron 15 Laptop', 1, 1, 185000.00),
('Wireless Bluetooth Earbuds', 1, 1, 7999.00),
('Smart Watch', 1, 1, 14999.00),

('Men''s Denim Jacket', 2, 2, 4999.00),
('Women''s Leather Handbag', 2, 2, 3499.00),
('Running Shoes', 2, 5, 6999.00),

('Non-Stick Frying Pan', 3, 3, 2999.00),
('Electric Kettle', 3, 3, 4500.00);
INSERT INTO Inventory
(product_id, stock_quantity, stock_status)
VALUES
(1, 50, 'In Stock'),
(2, 30, 'In Stock'),
(3, 20, 'In Stock'),
(4, 100, 'In Stock'),
(5, 40, 'In Stock'),
(6, 60, 'In Stock'),
(7, 25, 'Low Stock'),
(8, 15, 'Low Stock'),
(9, 35, 'In Stock'),
(10, 10, 'Out Stock');
INSERT INTO orders (customer_id, order_date, total_amount, order_STATUS)
VALUES
(1, '2026-08-01', 289999.00, 'Completed'),
(2, '2026-08-01', 267998.00, 'Completed'),
(3, '2026-08-02', 185000.00, 'Pending'),
(4, '2026-08-02', 14999.00,  'Shipped'),
(5, '2026-08-03', 4999.00,   'Completed'),
(6, '2026-08-03', 6999.00,   'Cancelled'),
(7, '2026-08-04', 7499.00,   'Completed'),
(8, '2026-08-04', 3499.00,   'Shipped'),
(9, '2026-08-05', 2999.00,   'Pending'),
(10, '2026-08-05', 4500.00,  'Completed'); 
INSERT INTO order_item (order_id, product_id, quantity)
VALUES
(1, 1, 1), -- Order 1 mein iPhone 15 (1 qty)
(2, 2, 1), -- Order 2 mein Samsung Galaxy S24 (1 qty)
(2, 4, 2), -- Order 2 mein Bluetooth Earbuds (2 qty)
(3, 3, 1), -- Order 3 mein Dell Laptop (1 qty)
(4, 5, 1), -- Order 4 mein Smart Watch (1 qty)
(5, 6, 2), -- Order 5 mein Men's Denim Jacket (2 qty)
(6, 8, 1), -- Order 6 mein Running Shoes (1 qty)
(7, 7, 1), -- Order 7 mein Women's Leather Handbag (1 qty)
(7, 6, 1), -- Order 7 mein Men's Denim Jacket (1 qty)
(8, 7, 1), -- Order 8 mein Women's Leather Handbag (1 qty)
(9, 9, 2), -- Order 9 mein Non-Stick Frying Pan (2 qty)
(10, 10, 1); -- Order 10 mein Electric Kettle (1 qty)
INSERT INTO Payments (order_id, amount, payment_method, payment_status)
VALUES
(1, 289999.00, 'Credit Card', 'Paid'),
(2, 267998.00, 'Debit Card',  'Paid'),
(3, 185000.00, 'Bank Transfer', 'Pending'),
(4, 14999.00,  'EasyPaisa',   'Paid'),
(5, 4999.00,   'Cash on Delivery', 'Paid'),
(6, 6999.00,   'Credit Card', 'Failed'),
(7, 7499.00,   'JazzCash',    'Paid'),
(8, 3499.00,   'Cash on Delivery', 'Paid'),
(9, 2999.00,   'Debit Card',  'Pending'),
(10, 4500.00,  'EasyPaisa',   'Paid');
INSERT INTO Reviews (customer_id, product_id, rating, reviews)
VALUES
(1, 1, 5, 'Awesome phone! Display and camera are amazing.'),
(2, 2, 5, 'Great flagship experience from Samsung.'),
(3, 3, 4, 'Laptop performance is fast, but battery life is average.'),
(4, 4, 3, 'Sound quality is good, but battery drain is quick.'),
(4, 5, 4, 'Nice smartwatch with useful health features.'),
(5, 6, 5, 'Jacket quality is top-notch. Perfect fit!'),
(8, 7, 4, 'Handbag color matches the photo, genuine leather.'),
(6, 8, 2, 'Shoes size was a bit tight, requested return.'),
(9, 9, 5, 'Very good non-stick coating. Easy to clean.'),
(10, 10, 4, 'Heats up water quickly. Value for money.');
INSERT INTO Shipments (order_id, shipment_status)
VALUES
(1, 'Delivered'),
(2, 'Delivered'),
(3, 'In Transit'),
(4, 'Delivered'),
(5, 'Delivered'),
(6, 'Cancelled'),
(7, 'Delivered'),
(8, 'In Transit'),
(9, 'Pending'),
(10, 'Delivered');
select*from Categories;
select*from Suppliers;
select*from Customers;
select*from Products;
select*from Inventory;
select*from orders;
select*from order_item;
select*from Payments;
select*from Reviews;
select*from Shipments ;

 