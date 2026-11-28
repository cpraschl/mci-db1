CREATE TABLE IF NOT EXISTS Employee(
	SocialId INTEGER PRIMARY KEY,
	FirstName VARCHAR(30) NOT NULL,
	LastName VARCHAR(30) NOT NULL,
	JobTitle VARCHAR(30)
);

CREATE TABLE IF NOT EXISTS Vehicle (
	VehicleId INTEGER PRIMARY KEY,
	LastService Date,
	PurchaseDate Date NOT Null
);

CREATE TABLE IF NOT EXISTS Truck(
	VehicleId INTEGER PRIMARY KEY,
	MaximumLoad INTEGER,
	LicensePlate VARCHAR(8)
);

CREATE TABLE IF NOT EXISTS ForkLift(
	VehicleId INTEGER PRIMARY KEY,
	MaxLiftingWeight INTEGER
);

CREATE TABLE IF NOT EXISTS Building(
	BuildingId INTEGER PRIMARY KEY,
	Size INTEGER
);

CREATE TABLE IF NOT EXISTS Shop(
	BuildingId INTEGER PRIMARY KEY,
	StartHours Time,
	EndHours Time
);

CREATE TABLE IF NOT EXISTS Warehouse(
	BuildingId INTEGER PRIMARY KEY,
	StorageBins INTEGER
);

CREATE TABLE IF NOT EXISTS TransportList(
	ListId INTEGER PRIMARY KEY,
	TimeStamp Timestamp 
);

CREATE TABLE IF NOT EXISTS Producer(
	CompanyId INTEGER PRIMARY KEY,
	Name VARCHAR(30)
);

CREATE TABLE IF NOT EXISTS Product(
	ProductId INTEGER PRIMARY KEY,
	Name VARCHAR(30),
	Price INTEGER,
	ExtraCharge INTEGER,
	SellPrice INTEGER GENERATED ALWAYS AS (Price * ExtraCharge) STORED,
	Weight INTEGER
);

CREATE TABLE IF NOT EXISTS Customer(
	CustomerId INTEGER PRIMARY KEY,
	FIRSTNAME VARCHAR(30),
	LASTNAME VARCHAR(30),
	EMAIL VARCHAR(30)
);

/* ---------------------------------------------------------------- */
/* N:M and ternary Relationships */
/* ---------------------------------------------------------------- */
CREATE TABLE IF NOT EXISTS BOUGHT(
	CustomerId INTEGER,
	ShopId INTEGER,
	ProductId INTEGER,
	TimeStamp TimeStamp,
	Constraint PK_BOUGHT PRIMARY KEY(CustomerId, ShopId, ProductId)
);

CREATE TABLE IF NOT EXISTS PRODUCES(
	ProducerID Integer,
	ProductID Integer,	
	Constraint PK_Produces PRIMARY KEY(ProducerID, ProductID)
);

CREATE TABLE IF NOT EXISTS TransportListContains(
	ProductID INTEGER,
	TransportListID INTEGER,
	Constraint PK_TransportListContains PRIMARY KEY(ProductID, TransportListID)
);

/* --------------------------------------------------------- */
/* Altering Tables and Adding constraitns */
/* --------------------------------------------------------- */

ALTER TABLE BUILDING
	ADD COLUMN ManagerId INTEGER,
	ADD CONSTRAINT FK_Manager FOREIGN KEY (ManagerID) References Employee (SocialId);
	
ALTER TABLE Employee
	ADD COLUMN Workplace INTEGER,
	ADD CONSTRAINT FK_Building FOREIGN KEY (Workplace) REFERENCES Building(BuildingId),
	ADD COLUMN DrivesVehicle INTEGER,
	ADD CONSTRAINT FK_Vehicle FOREIGN KEY (DrivesVehicle) REFERENCES Vehicle(VehicleId);
	
ALTER TABLE TransportList
	ADD COLUMN TruckID INTEGER,
	ADD CONSTRAINT FK_TRUCK FOREIGN KEY (TruckID) REFERENCES Truck(VehicleID),
	ADD COLUMN StartBuilding INTEGER,
	ADD CONSTRAINT FK_START FOREIGN KEY (StartBuilding) REFERENCES Building(BuildingID),
	ADD COLUMN EndBuilding INTEGER,
	ADD CONSTRAINT FK_END FOREIGN KEY (EndBuilding) REFERENCES Building(BuildingID);

ALTER TABLE Forklift
	ADD COLUMN WarehouseID INTEGER,
	ADD CONSTRAINT FK_Warehouse FOREIGN KEY (WarehouseID) REFERENCES Warehouse(BuildingID);
	
ALTER TABLE TransportListContains
	ADD CONSTRAINT FK_Product FOREIGN KEY (ProductID) REFERENCES PRODUCT(ProductID),
	ADD CONSTRAINT FK_TransportList FOREIGN KEY (TransportListId) REFERENCES TransportList(ListId);
	
ALTER TABLE Produces
	ADD CONSTRAINT FK_Producer FOREIGN KEY (ProducerID) References Producer(CompanyId),
	ADD CONSTRAINT FK_Product FOREIGN KEY (ProductID) REFERENCES Product(ProductID);
	
ALTER TABLE Bought
	ADD Constraint FK_CustomerId FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
	ADD CONSTRAINT FK_ProductID FOREIGN KEY (ProductID) REFERENCES Product(ProductID),
	ADD CONSTRAINT FK_ShopID FOREIGN KEY (ShopID) REFERENCES Shop(BuildingId);
	
ALTER TABLE SHOP
	ADD CONSTRAINT FK_BUILDING_ID_SHOP FOREIGN KEY (BuildingID) REFERENCES Building(BuildingID);
	
ALTER TABLE Warehouse
	ADD CONSTRAINT FK_BUILDING_ID_Warehouse FOREIGN KEY (BuildingID) REFERENCES Building(BuildingID);
	
ALTER TABLE ForkLift
	ADD CONSTRAINT FK_VEHCILE_FORKLIFT FOREIGN KEY (VehicleID) REFERENCES Vehicle(VehicleID);
	
ALTER TABLE Truck
	ADD CONSTRAINT FK_VEHCILE_TRUCK FOREIGN KEY (VehicleID) REFERENCES Vehicle(VehicleID);	
	
/* --------------------------------------------------------- */
/* Add views for generalization/specialization */
/* --------------------------------------------------------- */

CREATE OR REPLACE VIEW FORKLIFT_VEHICLE
AS SELECT * FROM ForkLift Natural Join Vehicle;

CREATE OR REPLACE VIEW Truck_VEHICLE
AS SELECT * FROM Truck Natural Join Vehicle;

CREATE OR REPLACE VIEW Shop_Building
AS SELECT * FROM Shop Natural Join Building; 

CREATE OR REPLACE VIEW Warehouse_Building
AS SELECT * FROM Warehouse Natural Join Building; 


/* --------------------------------------------------------- */
/* INSERT STATEMENTS */
/* --------------------------------------------------------- */



/* --------------------------------------------------------- */
/* DROP STATEMENTS */
/* --------------------------------------------------------- */
DROP TABLE IF EXISTS Employee CASCADE;
DROP TABLE IF EXISTS Vehicle CASCADE;
DROP TABLE IF EXISTS Truck CASCADE;
DROP TABLE IF EXISTS Forklift CASCADE;
DROP TABLE IF EXISTS Building CASCADE;
DROP TABLE IF EXISTS Shop CASCADE;
DROP TABLE IF EXISTS Warehouse CASCADE;
DROP TABLE IF EXISTS TransportList CASCADE;
DROP TABLE IF EXISTS Producer CASCADE;
DROP TABLE IF EXISTS Product CASCADE;
DROP TABLE IF EXISTS Customer CASCADE;
DROP TABLE IF EXISTS Bought CASCADE;
DROP TABLE IF EXISTS Produces CASCADE;
DROP TABLE IF EXISTS TransportListContains CASCADE;

