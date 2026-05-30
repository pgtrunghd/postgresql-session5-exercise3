CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(100) NOT NULL
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE NOT NULL,
    total_price DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

INSERT INTO
    customers (customer_id, customer_name, city)
VALUES
    (1, 'Nguyễn Văn A', 'Hà Nội'),
    (2, 'Trần Thị B', 'Đà Nẵng'),
    (3, 'Lê Văn C', 'Hồ Chí Minh'),
    (4, 'Phạm Thị D', 'Hà Nội');

INSERT INTO
    orders (order_id, customer_id, order_date, total_price)
VALUES
    (101, 1, '2024-12-20', 3000),
    (102, 2, '2025-01-05', 1500),
    (103, 1, '2025-02-10', 2500),
    (104, 3, '2025-02-15', 4000),
    (105, 4, '2025-03-01', 800);

INSERT INTO
    order_items (item_id, order_id, product_id, quantity, price)
VALUES
    (1, 101, 1, 2, 1500),
    (2, 102, 2, 1, 1500),
    (3, 103, 3, 5, 500),
    (4, 104, 2, 4, 1000);

SELECT
    c.customer_name,
    SUM(o.total_price) as total_revenue,
    SUM(oi.quantity) as order_count
FROM
    order_items oi
    JOIN orders o ON oi.order_id = o.order_id
    JOIN customers c ON o.customer_id = c.customer_id
GROUP BY
    c.customer_name
HAVING
    SUM(o.total_price) > 2000;

SELECT
    c.customer_name,
    SUM(o.total_price) as total_revenue
FROM
    orders o
    JOIN customers c ON o.customer_id = c.customer_id
GROUP BY
    c.customer_name
HAVING
    SUM(o.total_price) > (
        SELECT
            AVG(customer_revenue)
        FROM
            (
                SELECT
                    SUM(total_price) as customer_revenue
                FROM
                    orders
                GROUP BY
                    customer_id
            )
    );

SELECT
    c.city,
    SUM(o.total_price) as total_revenue
FROM
    customers c
    INNER JOIN orders o ON c.customer_id = o.customer_id
GROUP BY
    c.city
ORDER BY
    total_revenue DESC
LIMIT
    1;

SELECT
    c.customer_name,
    c.city,
    SUM(oi.quantity) as total_quantity,
    SUM(o.total_price) as total_revenue
FROM
    customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY
    c.customer_name,
    c.city
