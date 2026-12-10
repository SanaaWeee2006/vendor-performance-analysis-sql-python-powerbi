/*
=================================================================================

	As the data that we need for analysis is distributed in different tables,
	we need to create a summary table containing:
		1. purchases transactions made by vendors
		2. sales transaction data
		3. freight costs for each vendor
		4. actual product prices from vendors

=================================================================================
*/


WITH freight_summary AS (
	SELECT 
		vendor_number,
		SUM(freight) AS freight_cost
	FROM raw.vendor_invoice
	GROUP BY vendor_number
),

purchase_summary AS (
	SELECT 
		p.vendor_number,
		TRIM(p.vendor_name) AS vendor_name,  -- REMOVE WHITESPACES
		p.brand,
		TRIM(p.prd_description) AS prd_description,
		p.purchase_price,
		pp.price AS actual_price,
		pp.volume,
		SUM(p.quantity) AS total_purchase_quantity,
		SUM(p.dollars) AS total_purchase_dollars		
	FROM raw.purchases p
	JOIN raw.purchase_prices pp
		ON p.brand = pp.brand
	WHERE p.purchase_price > 0
	GROUP BY p.vendor_number, p.vendor_name, p.brand, p.prd_description, p.purchase_price, pp.volume, pp.price
),

sales_summary AS (
	SELECT 
		vendor_no,
		brand,
		SUM(sales_dollars) AS total_sales_dollars,
		SUM(sales_price) AS total_sales_price,
		SUM(sales_quantity) AS total_sales_quantity,
		SUM(excise_tax) AS total_excise_tax
	FROM raw.sales
	GROUP BY vendor_no, brand
)

SELECT 
	ps.vendor_number,
	ps.vendor_name,
	ps.brand,
	ps.prd_description,
	ps.purchase_price,
	ps.actual_price,
	ps.volume,
	ps.total_purchase_quantity,
	ps.total_purchase_dollars,
	COALESCE(ss.total_sales_quantity, 0) AS sales_quantity,
	COALESCE(ss.total_sales_dollars, 0) AS sales_dollars,
	COALESCE(ss.total_sales_price, 0) AS sales_price,
	COALESCE(ss.total_excise_tax, 0) AS excise_tax,
	fs.freight_cost

INTO #temp

FROM purchase_summary ps
LEFT JOIN sales_summary ss
	ON ps.vendor_number = ss.vendor_no AND ps.brand = ss.brand
LEFT JOIN freight_summary fs
	ON ps.vendor_number = fs.vendor_number
ORDER BY ps.total_purchase_dollars DESC;

-- AGGREAGTED TABLE 
WITH gross AS (
	SELECT 
		*, 
		sales_dollars - total_purchase_dollars AS gross_profit
	FROM #temp
),

new_cols AS (
	SELECT 
		*,
		gross_profit / NULLIF(sales_dollars, 0) * 100 AS profit_margin ,
		sales_quantity * 1.0 / NULLIF(total_purchase_quantity, 0) AS stock_turnover,
		sales_dollars / NULLIF(total_purchase_dollars, 0) AS sales_to_purchase_ratio
	FROM gross
)
INSERT INTO cleaned.summary (vendor_number, 
					  vendor_name, 
					  brand, 
					  brd_description, 
					  purchase_price, 
					  actual_price, 
					  volume, 
					  total_purchase_quantity,  
					  total_purchase_dollars, 
					  total_sales_quantity, 
					  total_sales_dollars,
					  total_sales_price, 
					  total_excise_tax, 
					  freight_cost,
                      gross_profit , 
                      profit_margin , 
                      stock_turnover , 
                      sales_to_purchase_ratio )
SELECT * 
FROM new_cols
WHERE gross_profit > 0 AND profit_margin > 0 AND sales_quantity > 0;




--SELECT * FROM #temp WHERE sales_quantity = 0