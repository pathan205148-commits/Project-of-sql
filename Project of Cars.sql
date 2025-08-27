CREATE DATABASE WORKSHOP;


CREATE TABLE Workshop (
    WorkshopID INT PRIMARY KEY,
    Name VARCHAR(100),
    Location VARCHAR(100),
    Phone VARCHAR(20)
);

INSERT INTO Workshop(WorkshopID,Name,Location,Phone)VALUES
(1,'Pak Auto Repair Center','Lahore, Punjab','0300-1234567'),
(2,'Islamabad Motor Works','Islamabad','	0333-4567890'),
(3,'Balochistan Auto Garage','Quetta, Baloch','0345-1122334');

CREATE TABLE Car (
    CarID INT PRIMARY KEY,
	Car_NA VARCHAR(100),
    CustomerName VARCHAR(100),
    Model VARCHAR(50),
    LicensePlate VARCHAR(20) UNIQUE,
    WorkshopID INT,
    FOREIGN KEY (WorkshopID) REFERENCES Workshop(WorkshopID)
);

INSERT INTO Car (CarID, CustomerName, Car_NA, Model, LicensePlate, WorkshopID) VALUES
(22, 'Wahid Ali', 'Ferrari', '488 GTB', 'LHR-HUR-001', 1),
(23, 'Noman Khan', 'Porsche 911 Turbo S', 'Huracán', 'LHR-GTX-001', 2),
(24, 'Zain-ul-Abdien', 'Ford Mustang GT', 'GT-R (R35)', 'LHR-GTR-77', 3);

CREATE TABLE Service (
    ServiceID INT PRIMARY KEY,
    ServiceName VARCHAR(100),
    Cost  DECIMAL(10, 2)
);

INSERT INTO Service(ServiceID,ServiceName,Cost)VALUES(1,'Oil Change',5.000),
(2,'Brake Pad Replacement',12.000),
(3,'Engine Tuning',15.000),
(4,'Tyre Alignment',4.000),(5,'AC Service',6.500);

CREATE TABLE ServiceRecord (
    RecordID INT PRIMARY KEY,
    CarID INT,
    ServiceID INT,
    DatePerformed DATE,
    Remarks TEXT,
    FOREIGN KEY (CarID) REFERENCES Car(CarID),
    FOREIGN KEY (ServiceID) REFERENCES Service(ServiceID)
);
INSERT INTO ServiceRecord(RecordID,CarID,ServiceID,DatePerformed,Remarks)VALUES(1, 22,1 ,'2025-08-01'  ,' Regular oil change  '),
(2,23,2,'2025-08-03','Engine tuning before race'),(3,24,3,'2025-08-05','Full detailing & polish'),(4,22,4,'	2025-08-07','Brake pads worn, replaced');



SELECT*FROM Workshop
SELECT *FROM Car
SELECT *FROM Service
SELECT *FROM ServiceRecord
