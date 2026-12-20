CREATE DATABASE logistics;

USE logistics;



CREATE TABLE city_master (
    city_id INT PRIMARY KEY,
    city_name VARCHAR(50) NOT NULL
);

CREATE TABLE delivery_executives (
    executive_id INT PRIMARY KEY,
    executive_name VARCHAR(100) NOT NULL,
    city_id INT,
    FOREIGN KEY (city_id)
        REFERENCES city_master(city_id)
);

CREATE TABLE orders (
    order_id VARCHAR(20) PRIMARY KEY,
    customer_id INT,
    city_id INT,
    order_date DATE,
    order_amount DECIMAL(12,2),
    FOREIGN KEY (city_id)
        REFERENCES city_master(city_id)
);


CREATE TABLE shipments (
    shipment_id VARCHAR(20) PRIMARY KEY,
    order_id VARCHAR(20),
    expected_date DATE,
    actual_date DATE NULL,
    delivery_status VARCHAR(30),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);


CREATE TABLE delivery_assignments (
    assignment_id INT PRIMARY KEY,
    shipment_id VARCHAR(20),
    executive_id INT,
    FOREIGN KEY (shipment_id) REFERENCES shipments(shipment_id),
    FOREIGN KEY (executive_id) REFERENCES delivery_executives(executive_id)
);

CREATE TABLE transportation_cost (
    cost_id INT PRIMARY KEY,
    shipment_id VARCHAR(20),
    fuel_cost DECIMAL(12,2),
    other_transport_cost DECIMAL(12,2),
    FOREIGN KEY (shipment_id) REFERENCES shipments(shipment_id)
);

SELECT 'city_master' AS table_name, COUNT(*) AS total FROM city_master
UNION ALL
SELECT 'delivery_executives', COUNT(*) FROM delivery_executives
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'shipments', COUNT(*) FROM shipments
UNION ALL
SELECT 'delivery_assignments', COUNT(*) FROM delivery_assignments
UNION ALL
SELECT 'transportation_cost', COUNT(*) FROM transportation_cost;

# shipments that have not been delivered
SELECT
    shipment_id,
    order_id,
    delivery_status
FROM shipments
WHERE delivery_status IN ('In Transit', 'Returned')
limit 10;

# Order Details with City Name and Delivery Status
SELECT
    o.order_id,
    c.city_name,
    s.delivery_status
FROM orders o
JOIN city_master c
    ON c.city_id = o.city_id
JOIN shipments s
    ON s.order_id = o.order_id
LIMIT 10;


# delay days for completed shipments
SELECT
    shipment_id,
    expected_date,
    actual_date,
    GREATEST(
        DATEDIFF(actual_date, expected_date), 0
    ) AS delay_days
FROM shipments
WHERE actual_date IS NOT NULL;

# Delivery executive performance
SELECT
    e.executive_name,
    COUNT(*) AS assigned_shipments,
    SUM(CASE
        WHEN s.delivery_status = 'Delivered' THEN 1
        ELSE 0
    END) AS delivered
FROM delivery_assignments a
JOIN delivery_executives e
    ON e.executive_id = a.executive_id
JOIN shipments s
    ON s.shipment_id = a.shipment_id
GROUP BY e.executive_name
ORDER BY delivered DESC;

# Transportation cost by city
SELECT
    c.city_name,
    ROUND(
        SUM(t.fuel_cost + t.other_transport_cost), 2
    ) AS total_transport_cost
FROM orders o
JOIN city_master c
    ON c.city_id = o.city_id
JOIN shipments s
    ON s.order_id = o.order_id
JOIN transportation_cost t
    ON t.shipment_id = s.shipment_id
GROUP BY c.city_name
ORDER BY total_transport_cost DESC;

# Overall shipment status
SELECT
    delivery_status,
    COUNT(*) AS total_shipments,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM shipments), 2
    ) AS percentage
FROM shipments
GROUP BY delivery_status
ORDER BY total_shipments DESC;

# Overall delivery KPIs
SELECT
    COUNT(*) AS total_shipments,

    SUM(CASE
        WHEN delivery_status = 'Delivered' THEN 1
        ELSE 0
    END) AS delivered_shipments,

    SUM(CASE
        WHEN delivery_status = 'Delayed' THEN 1
        ELSE 0
    END) AS delayed_shipments,

    SUM(CASE
        WHEN delivery_status = 'In Transit' THEN 1
        ELSE 0
    END) AS in_transit,

    SUM(CASE
        WHEN delivery_status = 'Cancelled' THEN 1
        ELSE 0
    END) AS cancelled,

    SUM(CASE
        WHEN delivery_status = 'Returned' THEN 1
        ELSE 0
    END) AS returned,

    ROUND(
        SUM(CASE WHEN delivery_status = 'Delivered'
            THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    ) AS delivered_rate

FROM shipments;

# Monthly order trends
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS order_month,
    COUNT(*) AS total_orders,
    ROUND(SUM(order_amount), 2) AS total_revenue
FROM orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY order_month;