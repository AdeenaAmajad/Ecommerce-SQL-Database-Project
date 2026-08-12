CREATE DATAbase ecommerce;
USE ecommerce;
CREATE table  Customers (
customer_id int AUTO_INCREMENT PRIMARY KEY,
Customer_name VARCHAR(100) NOT NULL,
customer_email VARCHAR(100) UNIQUE NOT NULL,
customer_address VARCHAR(50),
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
 );
 CREATE table Categories (
categort_id INT AUTO_INCREMENT PRIMARY KEY,
category_name VARCHAR(100) UNIQUE NOT NULL
);
CREATE table Suppliers (
supplier_id INT AUTO_INCREMENT PRIMARY KEY,
supplier_name VARCHAR(100) UNIQUE,
supplier_email VARCHAR(50)
);
CREATE TABLE Products (
product_id INT AUTO_INCREMENT PRIMARY KEY,
product_name VARCHAR(100) UNIQUE NOT NULL,
category_id INT NOT NULL,
supplier_id INT NOT NULL,
price DECIMAL(10,2) NOT NULL,
FOREIGN KEY(category_id ) REFERENCEs Catogeries(category_id),
FOREIGN KEY(supplier_id) REFERENCES Suppliers(supplier_id)
);
CREATE table orders(
order_id int auto_increment primary key,
customer_id int not null,
order_date DATE NOT NULL,
total_amount DECIMAL(10,2),
order_STATUS VARCHAR(10) DEFAULT 'Pending',
FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);
CREATE table order_item(
order_item_id INT AUTO_INCREMENT PRIMARY KEY,
order_id int NOT NULL,
product_id int NOT NULL,
quantity int NOT NULL,
FOREIGN KEY (order_id) REFERENCES orders(order_id),
FOREIGN KEY (product_id) REFERENCES Products(product_id)
);
CREATE TABLE Payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(20) NOT NULL,
    payment_status VARCHAR(20) DEFAULT 'Pending',
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);
CREATE table Shipments(
shipment_id int auto_increment primary key,
order_id int not null,
shipment_status varchar(20) DEFAULT 'NOT DELIVERD',
foreign key(order_id) REFERENCES Orders(order_id)
);
create table REVIEWS(
review_id int auto_increment primary key,
customer_id int not null,
product_id INT NOT NULL,
rating int NOT NULL,
reviews VARCHAR(250) NOT NULL,
foreign key(customer_id) references Customers(customer_id),
foreign key(product_id) references Products(product_id)
); 
CREATE table Inventory(
inventory_id int auto_increment primary key,
product_id int not null,
stock_quantity int not null,
stock_status varchar(10) default 'out of stock',
foreign key(product_id) references Products(product_id)
);

 
 



 