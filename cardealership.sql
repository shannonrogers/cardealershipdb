
-- CREATE TABLE customers(
--     ID INTEGER PRIMARY KEY, 
--     first_name VARCHAR NOT NULL,
--     last_name VARCHAR NOT NULL,
--     email VARCHAR UNIQUE NOT NULL CHECK (email LIKE '%@%'),
--     phone VARCHAR NOT NULL,
--     address VARCHAR NOT NULL
--     );

-- CREATE TABLE inventory(
--     VIN TEXT PRIMARY KEY NOT NULL, 
--     sold BOOLEAN NOT NULL, 
--     base_price FLOAT NOT NULL,
--     make TEXT NOT NULL,
--     model TEXT NOT NULL,
--     year INTEGER NOT NULL,
--     mileage INTEGER NOT NULL
--     );

-- CREATE TABLE sales_staff(
--     ID INTEGER PRIMARY KEY, 
--     first_name VARCHAR NOT NULL,
--     last_name VARCHAR NOT NULL,
--     email VARCHAR NOT NULL UNIQUE CHECK (email LIKE '%@%'),
--     phone VARCHAR NOT NULL,
--     address VARCHAR NOT NULL,
--     salary FLOAT NOT NULL,
--     commission_rate FLOAT NOT NULL,
--     hire_date TEXT NOT NULL -- 'YYYY-MM-DD'
--     );

-- CREATE TABLE sales_invoices(
--     ID INTEGER PRIMARY KEY, 
--     sell_date TEXT NOT NULL, -- 'YYYY-MM-DD'
--     sell_price FLOAT NOT NULL, 
--     salesperson INTEGER NOT NULL REFERENCES sales_staff(id), 
--     customer_ID INTEGER NOT NULL REFERENCES customers(id), 
--     VIN TEXT NOT NULL REFERENCES  inventory(VIN)
--     );
    

-- CREATE TABLE mechanics(
--     ID INTEGER PRIMARY KEY, 
--     first_name VARCHAR NOT NULL,
--     last_name VARCHAR NOT NULL,
--     email VARCHAR NOT NULL UNIQUE CHECK (email LIKE '%@%'),
--     phone VARCHAR NOT NULL,
--     address VARCHAR NOT NULL,
--     salary FLOAT NOT NULL,
--     hire_date TEXT NOT NULL -- 'YYYY-MM-DD'
--     );

-- CREATE TABLE service_tickets(
--     ID INTEGER PRIMARY KEY, 
--     service_date TEXT NOT NULL, -- 'YYYY-MM-DD'
--     service_price FLOAT NOT NULL, 
--     service_description NOT NULL, 
--     customer_ID INTEGER NOT NULL REFERENCES customers(ID), 
--     VIN TEXT NOT NULL
--     );

-- CREATE TABLE service_mechanics(
--     service_id INTEGER NOT NULL REFERENCES service_tickets(ID),
--     mechanic_id NOT NULL REFERENCES mechanics(ID)
--     );

INSERT INTO service_mechanics (service_id, mechanic_id) VALUES
(1, 1),
(1, 3), 
(2, 2),
(2, 5),  
(3, 4),  
(4, 1),
(4, 2),  
(5, 5);  
