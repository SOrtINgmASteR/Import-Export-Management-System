CREATE DATABASE EI_database_system;
USE EI_database_system;

CREATE TABLE Customers(
	customer_id int not null,
    customer_organization varchar(50),
    contact_person varchar(20),
    email varchar(20),
    phone_number varchar(15),
    PRIMARY KEY (customer_id)
);

CREATE TABLE Suppliers(
	supplier_id int not null,
    supplier_organization varchar(50),
    contact_person varchar(20),
    email varchar(20),
    phone_number varchar(15),
    PRIMARY KEY (supplier_id)
);

CREATE TABLE Packaging(
	packaging_id int not null,
    packaging_type varchar(20),
    weight_capacity double(5, 2),
    unit_capacity int,
    PRIMARY KEY(packaging_id)
);

CREATE TABLE Countries(
	country_id int not null,
    country_name varchar(20),
    import_tax double(5, 2),
    export_tax double(5, 2),
    PRIMARY KEY (country_id)
);

CREATE TABLE Administration(
	administration_id int not null,
    administration_name varchar(50),
    administration_work varchar(50),
    PRIMARY KEY (administration_id)
);

CREATE Table Duties (
	duty_id int not null,
    work VARCHAR(50),
    PRIMARY KEY(duty_id)
);

CREATE TABLE Products(
	product_id int not null,
    product_name varchar(50),
    unit_price double(9, 2),
    packaging int,
    supplier_id int,
    PRIMARY KEY (product_id),
    FOREIGN KEY (packaging) REFERENCES Packaging(packaging_id),
    FOREIGN KEY (supplier_id) REFERENCES Suppliers(supplier_id)
);

CREATE TABLE Orders(
	order_id int not null,
    order_date date,
    customer_id int,
    product_id int,
    untis int,
    PRIMARY KEY (order_id),
    FOREIGN KEY (customer_id) REFERENCES Customers (customer_id),
    FOREIGN KEY (product_id) REFERENCES Products (product_id)
);

CREATE TABLE Shipments(
	order_id int not null,
    product_id int,
    shipment_date date, 
    country_id int,
    PRIMARY KEY (order_id),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id),
    FOREIGN KEY (country_id) REFERENCES Countries(country_id)
);

CREATE TABLE Warehouse (
	warehouse_id int not null,
	warehouse_name varchar(50),
    location varchar(20),
    capacity int,
    authority_id int,
    PRIMARY KEY (warehouse_id),
    FOREIGN KEY (authority_id) REFERENCES Administration(administration_id)
);

CREATE TABLE Payments (
	payment_id int not null,
    amount double(9, 2),
    payment_date date,
    method varchar(20),
    customer_id int,
    country_id int,
    PRIMARY KEY (payment_id),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (country_id) REFERENCES Countries(country_id)
);

CREATE TABLE ProductReview (
	customer_id int not null,
    order_id int not null,
    review_date date,
    review_statement varchar(50),
    stars int,
    PRIMARY KEY (customer_id, order_id),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

CREATE TABLE ImportDucuments (
	document_id int not null,
    document_type varchar(30),
    authority_id int,
    validity_period date,
    PRIMARY KEY (document_id),
    FOREIGN KEY (authority_id) REFERENCES Administration(administration_id)
);

CREATE TABLE ExportDucuments (
	document_id int not null,
    document_type varchar(30),
    authority_id int,
    validity_period date,
    PRIMARY KEY (document_id),
    FOREIGN KEY (authority_id) REFERENCES Administration(administration_id)
);

CREATE TABLE Supervisors (
	supervisor_id int not null,
    first_name varchar(20),
    last_name varchar(20),
    gender varchar(10) CHECK (gender IN ("Male", "Female")),
    administration_id int,
    salary decimal(8, 2),
    joining_date date,
    email varchar(15),
    phone_number varchar(15),
    PRIMARY KEY (supervisor_id),
    FOREIGN KEY (administration_id) REFERENCES Administration(administration_id)
);

CREATE TABLE Employees (
	employee_id int not null,
    first_name varchar(20),
    last_name varchar(20),
    gender varchar(10) CHECK (gender IN ("Male", "Female")),
    administration_id int,
    salary decimal(8, 2),
    joining_date date,
    email varchar(15),
    phone_number varchar(15),
    supervisor_id int,
    PRIMARY KEY (employee_id),
    FOREIGN KEY (administration_id) REFERENCES Administration(administration_id),
    FOREIGN KEY (supervisor_id) REFERENCES Supervisors(supervisor_id)
);

CREATE TABLE Jobs(
	duty_id int,
    employee_id int,
    PRIMARY KEY(employee_id, duty_id),
    FOREIGN KEY (duty_id) REFERENCES Duties(duty_id),
    FOREIGN KEY (employee_id) REFERENCES Employees(employee_id)
);