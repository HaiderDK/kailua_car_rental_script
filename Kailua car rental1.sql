USE car_rental;

-- used to edit tables (updating everything)
/*
SET FOREIGN_KEY_CHECKS = 0;

drop table if exists customer;
drop table if exists car_category;
drop table if exists car;
drop table if exists rental_contract;

SET FOREIGN_KEY_CHECKS = 1;
*/

CREATE TABLE customer (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    address VARCHAR(255) NOT NULL,
    zip INT(10) NOT NULL,
    city VARCHAR(255) NOT NULL,
    mobile_phone VARCHAR(255) NOT NULL,
    phone VARCHAR(255) NULL,
    email VARCHAR(255) NULL,
    driver_licence_number VARCHAR(255) NOT NULL UNIQUE ,
    driver_since_date DATE NOT NULL
);

INSERT INTO customer (first_name, last_name, address, zip, city, mobile_phone, phone, email, driver_licence_number,
                      driver_since_date)
VALUES
       ('Anna', 'Jensen', 'Main Street 12', 2100, 'Copenhagen', '45112233', NULL, 'anna.jensen@example.com', 'DK-A1111',
        '2015-06-10'),

       ('Bo', 'Hansen', 'Bakkevej 8', 8000, 'Aarhus', '40405050', '86501234', 'bo.hansen@example.com', 'DK-B2222',
        '2012-09-15'),

       ('Clara', 'Nielsen', 'Parkvej 22', 5000, 'Odense', '22334455', NULL, 'clara.nielsen@example.com', 'DK-C3333',
        '2018-01-05');



CREATE TABLE car_category (
    car_category_id INT AUTO_INCREMENT PRIMARY KEY,
    car_type VARCHAR(255) NOT NULL,
    description VARCHAR(255) NOT NULL
);

INSERT INTO car_category (car_type, description)
VALUES
       ('Luxury', '(>3000 ccm, automatic gear, air condition, cruise control, leather seats)'),
       ('Family', '(manual gear, air condition, some with cruise control, 7 seats or more)'),
       ('Sport', '(manual gear, >200 hp)');



CREATE TABLE car (
    car_id INT AUTO_INCREMENT PRIMARY KEY,
    brand VARCHAR(255) NOT NULL,
    model VARCHAR(255) NOT NULL,
    fuel_type VARCHAR(255) NOT NULL,
    registration_number VARCHAR(255) NOT NULL UNIQUE,
    first_registration_year YEAR NOT NULL,
    first_registration_month TINYINT UNSIGNED NOT NULL,
    odometer int(10) NOT NULL ,
    car_category_id INT NOT NULL,
    CONSTRAINT fk_car_category
                 FOREIGN KEY (car_category_id)
                 REFERENCES car_category (car_category_id)
                 ON DELETE RESTRICT ON UPDATE CASCADE,
    CHECK ( first_registration_month BETWEEN 1 AND  12),
    CHECK (odometer >= 0)
);

INSERT INTO car (brand, model, fuel_type, registration_number, first_registration_year, first_registration_month,
                 odometer, car_category_id)
VALUES

-- Luxury cars

       ('BMW', '740i', 'Petrol', 'LU11111', 2022, 5, 35000, 1),
       ('Mercedes-Benz', 'S500', 'Petrol', 'LU22222', 2021, 7, 28000, 1),
       ('Audi', 'A8L', 'Diesel', 'LU33333', 2020, 3, 60000, 1),

-- Family cars

       ('Volkswagen', 'Sharan', 'Diesel', 'FA11111', 2019, 4, 120000, 2),
       ('Toyota', 'Highlander', 'Hybrid', 'FA22222', 2021, 9, 45000, 2),
       ('Ford', 'Galaxy', 'Diesel', 'FA33333', 2020, 6, 95000, 2),

-- Sport cars

       ('Ford', 'Mustang GT', 'Petrol', 'SP11111', 2022, 8, 15000, 3),
       ('Porsche', '911 Carrera', 'Petrol', 'SP22222', 2021, 11, 22000, 3),
       ('Chevrolet', 'Camaro SS', 'Petrol', 'SP33333', 2020, 2, 30000, 3);


CREATE TABLE rental_contract (
    rental_id INT AUTO_INCREMENT PRIMARY KEY,
    from_date_time DATETIME NOT NULL,
    to_date_time DATETIME NOT NULL,
    max_km_allowed INT(10) NOT NULL,
    start_odometer_km INT(10) NOT NULL,
    end_odometer_km INT(10) NULL,
    customer_id INT NOT NULL,
    car_id INT NOT NULL,
    CONSTRAINT fk_rental_customer
                             FOREIGN KEY (customer_id)
                             REFERENCES customer (customer_id)
                             ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_rental_car
                             FOREIGN KEY (car_id)
                             REFERENCES car (car_id)
                             ON DELETE RESTRICT ON UPDATE CASCADE,
    CHECK ( to_date_time > from_date_time ),
    CHECK ( end_odometer_km IS NULL OR end_odometer_km >= start_odometer_km)
);

INSERT INTO rental_contract (from_date_time, to_date_time, max_km_allowed, start_odometer_km, end_odometer_km,
                             customer_id, car_id)
VALUES
       ('2025-09-01 09:00:00', '2025-09-05 10:00:00', 800, 45000, 45820, 1, 1),
       ('2025-09-10 08:30:00', '2025-09-12 18:00:00', 500, 120000, 120380, 2, 4),
       ('2025-09-15 14:00:00', '2025-09-20 12:00:00', 600, 15000, NULL, 3,
        7);