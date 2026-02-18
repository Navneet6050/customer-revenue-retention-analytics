USE ecommerce_analytics;

INSERT INTO customers (name, city, signup_date) VALUES
('Amit Sharma', 'Delhi', '2023-01-15'),
('Priya Verma', 'Mumbai', '2023-02-10'),
('Rahul Mehta', 'Bangalore', '2023-03-05'),
('Sneha Kapoor', 'Chennai', '2023-04-12'),
('Arjun Singh', 'Hyderabad', '2023-05-20');

INSERT INTO products (product_name, category, price) VALUES
('Laptop', 'Electronics', 60000),
('Headphones', 'Electronics', 3000),
('Smartphone', 'Electronics', 25000),
('Office Chair', 'Furniture', 7000),
('Running Shoes', 'Fashion', 4000);

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2023-06-01', 63000),
(2, '2023-06-10', 25000),
(1, '2023-07-05', 3000),
(3, '2023-07-15', 7000),
(4, '2023-08-01', 4000),
(5, '2023-08-12', 60000);

INSERT INTO order_items (order_id, product_id, quantity, subtotal) VALUES
(1, 1, 1, 60000),
(1, 2, 1, 3000),
(2, 3, 1, 25000),
(3, 2, 1, 3000),
(4, 4, 1, 7000),
(5, 5, 1, 4000),
(6, 1, 1, 60000);
