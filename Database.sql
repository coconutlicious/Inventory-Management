CREATE DATABASE StokMart;
GO
USE StokMart;
GO

CREATE TABLE ADMINISTRATOR (
AdminID int IDENTITY PRIMARY KEY,
Username varchar(50) NOT NULL UNIQUE,
PasswordHash varchar(255) NOT NULL );

CREATE TABLE SUPPLIER (
SupplierID int IDENTITY PRIMARY KEY,
SupplierName varchar(100) NOT NULL,
ContactNumber varchar(30) NOT NULL,
Email varchar(100) not null );

CREATE TABLE STOCK_ITEM (
ItemID int IDENTITY PRIMARY KEY,
ItemCode varchar(10) NOT NULL UNIQUE,
ItemName varchar(100) NOT NULL,
Category varchar(50) NOT NULL,
Unit varchar(20) NOT NULL,
UnitCost decimal(10,2) NOT NULL CHECK (UnitCost >= 0),
OpeningQuantity int NOT NULL CHECK (OpeningQuantity >= 0),
ReorderLevel int NOT NULL CHECK (ReorderLevel >= 0),
RecordStatus varchar(20) NOT NULL DEFAULT 'Active' );

CREATE TABLE PURCHASE_ORDER (
OrderID int IDENTITY PRIMARY KEY,
OrderNo varchar (10) NOT NULL UNIQUE,
SupplierID int NOT NULL REFERENCES SUPPLIER(SupplierID),
ItemID int NOT NULL REFERENCES STOCK_ITEM(ItemID),
OrderDate date NOT NULL,
ExpectedDelivery date NOT NULL,
Quantity int NOT NULL CHECK (Quantity > 0),
UnitPrice decimal(10,2) NOT NULL CHECK (UnitPrice >= 0),
DiscountRate decimal(5,2) NOT NULL DEFAULT 0 CHECK (DiscountRate BETWEEN 0 AND 100),
TaxRate decimal(5,2) NOT NULL DEFAULT 0 CHECK (TaxRate BETWEEN 0 AND 100),
Status varchar (30) NOT NULL DEFAULT 'Pending',
CHECK (ExpectedDelivery >= OrderDate) );

CREATE TABLE STOCK_RECEIPT (
ReceiptID int IDENTITY PRIMARY KEY,
ReceiptNo varchar(10) NOT NULL UNIQUE,
OrderID int NOT NULL REFERENCES PURCHASE_ORDER(OrderID),
AdminID int NOT NULL REFERENCES ADMINISTRATOR(AdminID),
ReceiptDate date NOT NULL,
DeliveryNoteNo varchar(50) NOT NULL,
QuantityReceived int NOT NULL CHECK (QuantityReceived > 0),
QuantityDamaged int NOT NULL DEFAULT 0 CHECK (QuantityDamaged >= 0),
Remarks varchar(255),
CHECK (QuantityDamaged <= QuantityReceived) );

CREATE TABLE STOCK_ISSUE (
IssueID int IDENTITY PRIMARY KEY,
IssueNo varchar(10) NOT NULL UNIQUE,
ItemID int NOT NULL REFERENCES STOCK_ITEM(ItemID),
AdminID int NOT NULL REFERENCES ADMINISTRATOR(AdminID),
Department varchar(50) NOT NULL,
IssueDate date NOT NULL,
Quantity int NOT NULL CHECK (Quantity > 0),
RequestedBy varchar(100) NOT NULL,
Purpose varchar(255) NOT NULL );