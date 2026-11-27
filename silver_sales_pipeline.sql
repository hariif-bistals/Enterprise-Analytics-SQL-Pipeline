-- Multi-Table JOIN: Connecting Sales, Companies, and Customers of Different countries across the Globe

SELECT

		ROW_NUMBER() OVER (ORDER BY t.net_revenue_usd DESC) AS revenue_rank,
			t.company_code,
			t.product_id,
			t.customer_id,
			t.order_date,
			t.quantity,
			t.order_status,
			t.payment_method ,
		ISNULL (payment_method, 'Value NOT Found') AS payment_method_cleaned,
	c.company_name,
		ROUND (t.net_revenue_usd, 2) AS net_revenue_usd,
	CASE
		WHEN t.net_revenue_usd >= 10000 THEN 'High Value'
		WHEN t.net_revenue_usd > 0 THEN 'Standard'
	ELSE 'Zero Value'

END AS order_tier,


--==================
--DATA AGGREGATIONS 
--=================

	COUNT(t.txn_id) OVER(PARTITION BY t.company_code) AS total_company_orders,
	SUM(t.net_revenue_usd) OVER(PARTITION BY t.company_code) AS total_company_revenue_usd,
	AVG(t.net_revenue_usd) OVER(PARTITION BY t.company_code) AS avg_company_revenue_usd,

	--============================
	-- DEVELOPER'S SIGNATURE
	--===========================

	'Developed and Cleaned By Hariif BISTALs' AS developer_signature

	--============================

FROM silver.sales_transactions  t
LEFT JOIN silver.companies c
	ON t.company_code = c.company_code
LEFT JOIN silver.customers cust
	ON t.customer_id = cust.customer_id

	ORDER BY  t.order_status ASC,
			c.company_name ASC;
	 
	PRINT ('Developed and Cleaned By Hariif BISTALs; FIRST PROJECT EVER')
	
GO

