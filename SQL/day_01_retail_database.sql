/*
Project: Retail Relational Database Design
Day: 01
Focus: SQL Fundamentals and Database Table Creation
Database: PostgreSQL

Description:
Designs a relational database for a fictional retail
business, including stores, employees, customers,
products, inventory, orders, order items, and payments.
*/

DROP TABLE IF EXISTS
    payments,
    order_items,
    orders,
    store_inventory,
    products,
    employees,
    customers,
    stores;

CREATE TABLE stores (
	store_id INT PRIMARY KEY,
	store_name VARCHAR(150) NOT NULL,
	address TEXT NOT NULL,
	city VARCHAR(100) NOT NULL,
	state VARCHAR(50) NOT NULL,
	phone VARCHAR (25),
	manager_id INT,
	open_date DATE NOT NULL
);

CREATE TABLE customers(
	customer_id INT PRIMARY KEY,
	first_name VARCHAR(30) NOT NULL,
	last_name VARCHAR(30) NOT NULL,
	email VARCHAR(100) UNIQUE,
	phone VARCHAR(25),
	address TEXT,
	city VARCHAR(100),
	date_of_birth DATE,
	loyalty_points INT CHECK (loyalty_points >= 0),
	created_at DATE NOT NULL
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    store_id INT NOT NULL REFERENCES stores(store_id)
);

-- Connect store managers to employees
ALTER TABLE stores
ADD CONSTRAINT fk_store_manager
FOREIGN KEY (manager_id)
REFERENCES employees(employee_id);

CREATE TABLE products (
	product_id INT PRIMARY KEY,
	product_name VARCHAR(150) NOT NULL,
	category VARCHAR(50) NOT NULL,
	brand VARCHAR(50),
	price DECIMAL(10,2) NOT NULL
    	CHECK (price >= 0),
	cost_price DECIMAL(10,2) NOT NULL
    	CHECK (cost_price >= 0),
	barcode VARCHAR(50) UNIQUE
);

CREATE TABLE store_inventory (
    store_id INT NOT NULL REFERENCES stores(store_id),
    product_id INT NOT NULL REFERENCES products(product_id),
    stock_quantity INT NOT NULL CHECK (stock_quantity >= 0),
    PRIMARY KEY (store_id, product_id)
);

CREATE TABLE orders (
	order_id INT PRIMARY KEY,
	customer_id INT REFERENCES customers(customer_id),
	store_id INT NOT NULL REFERENCES stores(store_id),
	order_date DATE NOT NULL,
	order_status VARCHAR(30) NOT NULL
    	CHECK (
        	order_status IN (
            	'pending',
            	'processing',
            	'shipped',
            	'delivered',
            	'cancelled',
            	'returned'
        	)
    	)
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,

    order_id INT NOT NULL
        REFERENCES orders(order_id),

    product_id INT NOT NULL
        REFERENCES products(product_id),

    quantity INT NOT NULL
        CHECK (quantity > 0),

    unit_price DECIMAL(10,2) NOT NULL
        CHECK (unit_price >= 0),

    discount_amount DECIMAL(10,2) NOT NULL
        DEFAULT 0
        CHECK (discount_amount >= 0),

    subtotal DECIMAL(12,2)
        GENERATED ALWAYS AS (
            (quantity * unit_price) - discount_amount
        ) STORED,

    CHECK (discount_amount <= quantity * unit_price)
);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY,

    order_id INT NOT NULL
        REFERENCES orders(order_id),

    payment_date DATE NOT NULL,

    payment_amount DECIMAL(12,2) NOT NULL
        CHECK (payment_amount > 0),

    payment_method VARCHAR(30) NOT NULL
        CHECK (
            payment_method IN (
                'cash',
                'card',
                'bank_transfer',
                'ussd',
                'mobile_money'
            )
        ),

    payment_status VARCHAR(20) NOT NULL
        CHECK (
            payment_status IN (
                'pending',
                'successful',
                'failed',
                'cancelled'
            )
        )
);