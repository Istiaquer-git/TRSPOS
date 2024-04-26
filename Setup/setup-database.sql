-- TRS-POS Database Setup Script
-- This script creates the necessary database and tables for the POS system

-- Create database if it doesn't exist
IF NOT EXISTS (SELECT name FROM master.dbo.sysdatabases WHERE name = 'POSDB')
BEGIN
    CREATE DATABASE POSDB;
END
GO

USE POSDB;
GO

-- Create tables if they don't exist
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='tblBrand' AND xtype='U')
BEGIN
    CREATE TABLE tblBrand (
        id INT PRIMARY KEY IDENTITY(1,1),
        Brand VARCHAR(50) NOT NULL,
        CreatedBy VARCHAR(50)
    );
END

IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='tblCategory' AND xtype='U')
BEGIN
    CREATE TABLE tblCategory (
        id INT PRIMARY KEY IDENTITY(1,1),
        Category VARCHAR(50) NOT NULL,
        CreatedBy VARCHAR(50)
    );
END

IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='tblVendor' AND xtype='U')
BEGIN
    CREATE TABLE tblVendor (
        id INT PRIMARY KEY IDENTITY(1,1),
        Vendor VARCHAR(50) NOT NULL,
        Address VARCHAR(100),
        ContactPerson VARCHAR(50),
        ContactNo VARCHAR(20),
        Email VARCHAR(50),
        CreatedBy VARCHAR(50)
    );
END

IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='tblProduct' AND xtype='U')
BEGIN
    CREATE TABLE tblProduct (
        pcode VARCHAR(50) PRIMARY KEY,
        barcode VARCHAR(50),
        pdesc VARCHAR(100) NOT NULL,
        bid INT REFERENCES tblBrand(id),
        cid INT REFERENCES tblCategory(id),
        price DECIMAL(10,2) NOT NULL DEFAULT 0,
        qty INT NOT NULL DEFAULT 0,
        reorder INT NOT NULL DEFAULT 0,
        CreatedBy VARCHAR(50)
    );
END

IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='tblStockIn' AND xtype='U')
BEGIN
    CREATE TABLE tblStockIn (
        id INT PRIMARY KEY IDENTITY(1,1),
        refno VARCHAR(50) NOT NULL,
        pcode VARCHAR(50) REFERENCES tblProduct(pcode),
        qty INT NOT NULL DEFAULT 0,
        sdate DATE NOT NULL,
        stockinby VARCHAR(50),
        status VARCHAR(50) NOT NULL DEFAULT 'Pending',
        supplierid INT REFERENCES tblVendor(id)
    );
END

IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='tblUser' AND xtype='U')
BEGIN
    CREATE TABLE tblUser (
        id INT PRIMARY KEY IDENTITY(1,1),
        username VARCHAR(50) NOT NULL,
        password VARCHAR(100) NOT NULL,
        role VARCHAR(20) NOT NULL,
        name VARCHAR(50),
        isactive BIT DEFAULT 1
    );
    
    -- Insert default admin user
    INSERT INTO tblUser (username, password, role, name, isactive)
    VALUES ('admin', 'admin', 'Administrator', 'Default Admin', 1);
END

IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='tblStore' AND xtype='U')
BEGIN
    CREATE TABLE tblStore (
        id INT PRIMARY KEY IDENTITY(1,1),
        store VARCHAR(50) NOT NULL,
        address VARCHAR(100),
        contact VARCHAR(20)
    );
    
    -- Insert default store
    INSERT INTO tblStore (store, address, contact)
    VALUES ('TRS POS Store', 'Default Address', '123-456-7890');
END

IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='tblCart' AND xtype='U')
BEGIN
    CREATE TABLE tblCart (
        id INT PRIMARY KEY IDENTITY(1,1),
        transno VARCHAR(50) NOT NULL,
        pcode VARCHAR(50) REFERENCES tblProduct(pcode),
        price DECIMAL(10,2) NOT NULL DEFAULT 0,
        qty INT NOT NULL DEFAULT 0,
        disc_percent DECIMAL(10,2) DEFAULT 0,
        disc_amount DECIMAL(10,2) DEFAULT 0,
        total DECIMAL(10,2) DEFAULT 0,
        sdate DATE NOT NULL,
        status VARCHAR(50) NOT NULL DEFAULT 'Pending',
        cashier VARCHAR(50)
    );
END

IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='tblSales' AND xtype='U')
BEGIN
    CREATE TABLE tblSales (
        id INT PRIMARY KEY IDENTITY(1,1),
        transno VARCHAR(50) NOT NULL,
        pcode VARCHAR(50) REFERENCES tblProduct(pcode),
        price DECIMAL(10,2) NOT NULL DEFAULT 0,
        qty INT NOT NULL DEFAULT 0,
        disc_percent DECIMAL(10,2) DEFAULT 0,
        disc_amount DECIMAL(10,2) DEFAULT 0,
        total DECIMAL(10,2) DEFAULT 0,
        sdate DATE NOT NULL,
        status VARCHAR(50) NOT NULL DEFAULT 'Sold',
        cashier VARCHAR(50)
    );
END

PRINT 'Database setup completed successfully.'
GO