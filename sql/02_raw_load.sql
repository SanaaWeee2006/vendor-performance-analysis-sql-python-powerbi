/*
===============================================================================
            Stored Procedure: Load data into database
===============================================================================
*/


CREATE OR ALTER PROCEDURE raw.data_load AS
BEGIN

	PRINT '>> Truncating Table: raw.begin_inventory';
	TRUNCATE TABLE raw.begin_inventory

	PRINT '>> Inserting Data Into: raw.begin_inventory';
	BULK INSERT raw.begin_inventory
	FROM 'C:\SQLData\Vendor Performance Analysis\data\raw\begin_inventory.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		ROWTERMINATOR = '0x0a',
		TABLOCK
	);

	PRINT '>> Truncating Table: raw.end_inventory';
	TRUNCATE TABLE raw.end_inventory

	PRINT '>> Inserting Data Into: raw.end_inventory';
	BULK INSERT raw.end_inventory
	FROM 'C:\SQLData\Vendor Performance Analysis\data\raw\end_inventory.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		ROWTERMINATOR = '0x0a',
		TABLOCK
	);


	PRINT '>> Truncating Table: raw.purchases';
	TRUNCATE TABLE raw.purchases

	PRINT '>> Inserting Data Into: raw.purchases';
	BULK INSERT raw.purchases
	FROM 'C:\SQLData\Vendor Performance Analysis\data\raw\purchases.csv'
	WITH (
		FORMAT = 'CSV',
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		ROWTERMINATOR = '0x0a',
		TABLOCK
	);


	PRINT '>> Truncating Table: raw.purchase_prices';
	TRUNCATE TABLE raw.purchase_prices

	PRINT '>> Inserting Data Into: raw.purchase_prices';
	BULK INSERT raw.purchase_prices
	FROM 'C:\SQLData\Vendor Performance Analysis\data\raw\purchase_prices.csv'
	WITH (
		FORMAT = 'CSV',
		FIRSTROW = 2,
		FIELDQUOTE = '"',
		FIELDTERMINATOR = ',',
		ROWTERMINATOR = '0x0a',
		TABLOCK
	);

	PRINT '>> Truncating Table: raw.sales';
	TRUNCATE TABLE raw.sales

	PRINT '>> Inserting Data Into: raw.sales';
	BULK INSERT raw.sales
	FROM 'C:\SQLData\Vendor Performance Analysis\data\raw\sales.csv'
	WITH (
		FORMAT = 'CSV',
		FIRSTROW = 2,
		FIELDQUOTE = '"',
		FIELDTERMINATOR = ',',
		ROWTERMINATOR = '0x0a',
		TABLOCK
	);
		
	PRINT '>> Truncating Table: raw.vendor_invoice';
	TRUNCATE TABLE raw.vendor_invoice

	PRINT '>> Inserting Data Into: raw.vendor_invoice';
	BULK INSERT raw.vendor_invoice
	FROM 'C:\SQLData\Vendor Performance Analysis\data\raw\vendor_invoice.csv'
	WITH (
		FORMAT = 'CSV',
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		ROWTERMINATOR = '0x0a',
		TABLOCK
	);
		
END