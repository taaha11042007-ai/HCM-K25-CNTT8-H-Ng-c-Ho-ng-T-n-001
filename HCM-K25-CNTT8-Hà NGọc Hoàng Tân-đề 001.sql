
CREATE DATABASE baicuoiki;
USE baicuoiki;

CREATE TABLE Shippers(
drivers_id INT AUTO_INCREMENT PRIMARY KEY,
full_name VARCHAR(255) NOT NULL,
phone_number VARCHAR(100) UNIQUE,
license_type VARCHAR(10) NOT NULL,
rating INT CHECK (rating BETWEEN 0 and 5) DEFAULT 5
);

CREATE TABLE Vehicle_detials(
vehicle_id INT AUTO_INCREMENT PRIMARY KEY,
driver_id  VARCHAR(255) NOT NULL,
license_plate  VARCHAR(100) UNIQUE,
vehicle_type ENUM('Truck','Motorbike','Container') NOT NULL,
max_payload INT CHECK(max_payload >0) NOT NULL,
drivers_id INT NOT NULL,
CONSTRAINT FOREIGN KEY (drivers_id) REFERENCES Shippers(drivers_id)
);
DROP TABLE IF EXISTS Shipment;
CREATE TABLE Shipment(
vehicle_id INT AUTO_INCREMENT PRIMARY KEY,
product_name  VARCHAR(255) NOT NULL,
actual_weight  decimal(12,2)  CHECK(actual_weight >0) NOT NULL,
shipment_value DECIMAL(12,2) DEFAULT 0.00 NOT NULL,
shipment_status  ENUM('In transit','Delivered','Returned') NOT NULL
);
CREATE TABLE Delivery_Orders(
Order_id INT AUTO_INCREMENT PRIMARY KEY,
shipment_id VARCHAR(255) NOT NULL,
assign_time DATETIME DEFAULT CURRENT_TIMESTAMP,
shipping_fee DECIMAL(12,2) ,
order_status  ENUM('Pending','Processing','Finished', 'Cancelled') NOT NULL,
drivers_id INT NOT NULL,
vehicle_id INT NOT NULL,
CONSTRAINT FOREIGN KEY (drivers_id) REFERENCES Shippers(drivers_id),
CONSTRAINT FOREIGN KEY (vehicle_id) REFERENCES  Vehicle_detials(drivers_id)
);
CREATE TABLE Delivery_log(
log_id INT AUTO_INCREMENT PRIMARY KEY,
current_location VARCHAR(255) NOT NULL,
log_time DATETIME ,
note TEXT,
Order_id INT NOT NULL,
vehicle_id INT NOT NULL,
CONSTRAINT FOREIGN KEY (Order_id) REFERENCES Delivery_Orders(Order_id)
);


INSERT INTO Shippers
VALUES(1,'Nguyen Van An','0901234567','C',4.8),
(2,'Tran Van Binh','0912345678','A2',5.0),
(3,'Le Hoang Nam','0983456789','FC',4.2),
(4,'Pham Minh Duc','034567890','B2',4.9),
(5,'Hoang quoc Viet','0775678901','C',4.7);
INSERT INTO Vehicle_detail(vehicle_id,driver_id ,license_plate,vehicle_type,max_payload)
VALUES(101,1,'29C-123.45','Truck',3500),
      (102,2,'59A-888.88','Motorbike',500),
      (103,3,'15R-999.99','Container',32000),
      (104,4,'3DF-111.22','Truck',1500),
      (105,5,'29C-123.45','Truck',5000);
INSERT INTO Shipment(vehicle_id,driver_id ,license_plate,vehicle_type,max_payload)
VALUES(5001,'Smart TV Samsung 55 inch',25.5,15000000.00,'In Transit'),
       (5002,'Laptop Dell XPS',2.0,35000000.00,'Delivered'),
       (5003,'Máy nén khí công nghiệp',450.0,12000000.00,'In Transit'),
         (5004,'Trái cây thùng nhập khẩu',115.0,2500000.00,'Returned'),
       (5005,'Máy giặt LG inverter',70.5,9500000.00,'In Transit');
   INSERT INTO Delivery_Orders(Order_id ,shipment_id,assign_time,shipping_fee,order_status,drivers_id ,vehicle_id)
   VALUES(9001,5001,'2024-05-20 08:00:00', 2000000.00,'Processing',5001,1),
          (9001,5001,'2024-05-20 08:00:00', 2000000.00,'Processing',5002,2),
		  (9001,5001,'2024-05-20 08:00:00', 2000000.00,'Processing'5003,3),
          (9001,5001,'2024-05-20 08:00:00', 2000000.00,'Processing',5004,4),
          (9001,5001,'2024-05-20 08:00:00', 2000000.00,'Processing',5005,5),
          INSERT INTO Delivery_log
   SELECT  license_plate,vehicle_type,max_payload
   FROM  Vehicle_detail
   WHERE max_payload > 5000 OR vehicle_type ='Container';
   select full_name, phone_number
   from Shippers
   WHERE (rating BETWEEN 4.5 AND 5.0 ) AND phone_number like '090%';
	SELECT *
    FROM Shipment
    ORDER BY shipment_value DESC
    LIMIT 2 OFFSET 2;
    CREATE INDEX idx_shipment_status_value 
    on Shipment(shipment_status,shipment_value)