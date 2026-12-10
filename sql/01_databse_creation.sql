/*
===============================================================================
            Create databse 'inventoryDB'. Create `raw` and `cleaned` 
            schemas for storing raw tables and cleaned data.
===============================================================================
*/


IF SCHEMA_ID('raw') IS NULL
    EXEC('CREATE SCHEMA raw');   
GO
IF SCHEMA_ID('cleaned') IS NULL
    EXEC('CREATE SCHEMA cleaned');   
GO


IF OBJECT_ID('raw.begin_inventory', 'U') IS NOT NULL
	DROP TABLE raw.begin_inventory;
GO
CREATE TABLE raw.begin_inventory (
    inventory_id         VARCHAR(250),
    store                INT,
    city                 VARCHAR(100),
    brand                INT,
    b_description        VARCHAR(255),
    prd_size             VARCHAR(50),
    on_hand              INT,
    price                DECIMAL(10,2),
    start_date           DATE   
);
GO

IF OBJECT_ID('raw.end_inventory', 'U') IS NOT NULL
	DROP TABLE raw.end_inventory ;
GO
CREATE TABLE raw.end_inventory  (
    inventory_id         VARCHAR(250),
    store                INT,
    city                 VARCHAR(100),
    brand                INT,
    prd_description      VARCHAR(255),
    prd_size             VARCHAR(50),
    on_hand              INT,
    price                DECIMAL(10,2),
    end_date             DATE 
);
GO

IF OBJECT_ID('raw.purchases', 'U') IS NOT NULL
	DROP TABLE raw.purchases  ;
GO
CREATE TABLE raw.purchases   (
    inventory_id         VARCHAR(255),
    store                INT,
    brand                INT,
    prd_description      VARCHAR(255),
    prd_size             VARCHAR(50),
    vendor_number        INT,
    vendor_name          VARCHAR(255),
    PO_number            DECIMAL(12,4),
    PO_date              DATE,
    receiving_date       DATE,
    invoice_date         DATE,
    pay_date             DATE,
    purchase_price       DECIMAL(12,2),
    quantity             INT,
    dollars              DECIMAL(12,2),
    prd_classification   INT
);
GO

IF OBJECT_ID('raw.purchase_prices', 'U') IS NOT NULL
	DROP TABLE raw.purchase_prices;
GO
CREATE TABLE raw.purchase_prices (
    brand                 INT,
    prd_description       VARCHAR(255),
    price                 DECIMAL(10,2),
    prd_size              VARCHAR(50),
    volume                DECIMAL(12,2),
    prd_classification    INT,
    purchase_price        DECIMAL(12,2),
    vendor_number         INT,
    vendor_name           NVARCHAR(255)
);
GO

IF OBJECT_ID('raw.sales', 'U') IS NOT NULL
	DROP TABLE raw.sales;
GO
CREATE TABLE raw.sales (
    inventory_id          VARCHAR(255),
    store                 INT,
    brand                 INT,
    prd_description       VARCHAR(255),
    prd_size              VARCHAR(50),
    sales_quantity        INT,
    sales_dollars         DECIMAL(12,2),
    sales_price           DECIMAL(10,2),
    sales_date            DATE,
    volume                DECIMAL(12,2),
    prd_classification    INT,
    excise_tax            DECIMAL(12,2),
    vendor_no             INT,
    vendor_name           VARCHAR(255)
);
GO


IF OBJECT_ID('raw.vendor_invoice', 'U') IS NOT NULL
	DROP TABLE raw.vendor_invoice;
GO
CREATE TABLE raw.vendor_invoice (
    vendor_number        INT,
    vendor_name          VARCHAR(255),
    invoice_date         DATE,
    PO_number            INT,
    PO_date              DATE,
    pay_date             DATE,
    quantity             INT,
    dollars              DECIMAL(12,2),
    freight              DECIMAL(12,2),
    approval             VARCHAR(100)
);
GO

IF OBJECT_ID('cleaned.summary', 'U') IS NOT NULL
	DROP TABLE cleaned.summary;
GO
CREATE TABLE cleaned.summary (
    vendor_number                 INT,
    vendor_name                   NVARCHAR(255),
    brand                         INT, 
    brd_description               NVARCHAR(255),
    purchase_price                DECIMAL(10,2),
    actual_price                  DECIMAL(10,2), 
    volume                        DECIMAL(12,2), 
    total_purchase_quantity       INT, 
    total_purchase_dollars        DECIMAL(12,2), 
    total_sales_quantity          INT, 
    total_sales_dollars           DECIMAL(12,2),
    total_sales_price             DECIMAL(12,2), 
    total_excise_tax              DECIMAL(12,2), 
    freight_cost                  DECIMAL(12,2),
    gross_profit                  DECIMAL(12,2), 
    profit_margin                 DECIMAL(12,2), 
    stock_turnover                DECIMAL(12,2), 
    sales_to_purchase_ratio       DECIMAL(12,2),
    PRIMARY KEY (vendor_number, Brand) 
);
GO