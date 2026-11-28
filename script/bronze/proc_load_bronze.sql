/*
======================================================================================================
Stored Procedure: Insert data from files to the Bronze Tables
======================================================================================================

Script Purpose:
    This stored procedure loads the to the 'bronze' schema, it has:
    -) A print in every step
    -) An Error Handling
    -) Duration of every insert in table

Using Example: 

  EXEC bronze.load_bronze;

======================================================================================================



*/


CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN
	DECLARE @start_time DATETIME, @end_time DATETIME;
	BEGIN TRY 
		PRINT('===============================================')
		PRINT('Loading Bronze Layer')
		PRINT('===============================================')

		PRINT('-----------------------------------------------')
		PRINT('Loading CRM Data')
		PRINT('-----------------------------------------------')

		/*
		===========================================
		Inserting data on bronze.crm_cust_info
		===========================================
		*/

		set @start_time = GETDATE();
		PRINT('>> Truncating Table: bronze.crm_cust_info')
		-- As the operation must be idempotent, I truncate and then bulk insert the data
		TRUNCATE TABLE bronze.crm_cust_info;

		PRINT('>> Inserting Data Into: bronze.crm_cust_info')
		BULK INSERT bronze.crm_cust_info
		FROM 'C:\Users\HP\Desktop\Programacion\Workspace\Data Engineering\sql-data-warehouse-project\01_datasets\source_crm\cust_info.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			-- The entire table is locked while it is loading the data.
			TABLOCK
		);
		set @end_time = GETDATE();

		PRINT('------------------------------------------------')
		PRINT('>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + 'seconds'); 
		PRINT('------------------------------------------------')

		/*
		Review if every column has data and more important if the right data is in the right column
		SELECT * FROM bronze.crm_cust_info;
		SELECT COUNT(*) FROM bronze.crm_cust_info;
		*/

		/*
		===========================================
		Inserting data on bronze.crm_prd_info
		===========================================
		*/
		set @start_time = GETDATE();

		PRINT('>> Truncating Table: bronze.crm_prd_info')
		TRUNCATE TABLE bronze.crm_prd_info;
		PRINT('>> Inserting Data Into: bronze.crm_prd_info')

		BULK INSERT bronze.crm_prd_info
		FROM 'C:\Users\HP\Desktop\Programacion\Workspace\Data Engineering\sql-data-warehouse-project\01_datasets\source_crm\prd_info.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		set @end_time = GETDATE();

		PRINT('------------------------------------------------')
		PRINT('>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + 'seconds'); 
		PRINT('------------------------------------------------')
		/*
		SELECT * FROM bronze.crm_prd_info;
		SELECT COUNT(*) FROM bronze.crm_prd_info;
		*/

		/*
		===========================================
		Inserting data on bronze.crm_sales_details
		===========================================
		*/
		set @start_time = GETDATE();

		PRINT('>> Truncating Table: bronze.crm_sales_details')
		TRUNCATE TABLE bronze.crm_sales_details;
		PRINT('>> Inserting Data Into: bronze.crm_sales_details')
		BULK INSERT bronze.crm_sales_details
		FROM 'C:\Users\HP\Desktop\Programacion\Workspace\Data Engineering\sql-data-warehouse-project\01_datasets\source_crm\sales_details.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		set @end_time = GETDATE();

		PRINT('------------------------------------------------')
		PRINT('>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + 'seconds'); 
		PRINT('------------------------------------------------')
		/*
		SELECT * FROM bronze.crm_sales_details
		SELECT COUNT(*) FROM bronze.crm_sales_details
		*/


		PRINT('-----------------------------------------------')
		PRINT('Loading ERP Data')
		PRINT('-----------------------------------------------')

		/*
		===========================================
		Inserting data on bronze.erp_cust_az12
		===========================================
		*/

		set @start_time = GETDATE();

		PRINT('>> Truncating Table: bronze.erp_cust_az12')
		TRUNCATE TABLE bronze.erp_cust_az12;
		PRINT('>> Inserting Data Into: bronze.erp_cust_az12')

		BULK INSERT bronze.erp_cust_az12
		FROM 'C:\Users\HP\Desktop\Programacion\Workspace\Data Engineering\sql-data-warehouse-project\01_datasets\source_erp\CUST_AZ12.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		set @end_time = GETDATE();

		PRINT('------------------------------------------------')
		PRINT('>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + 'seconds'); 
		PRINT('------------------------------------------------')
		/*
		SELECT * FROM bronze.erp_cust_az12
		SELECT COUNT(*) FROM bronze.erp_cust_az12
		*/

		/*
		===========================================
		Inserting data on bronze.erp_cust_az12
		===========================================
		*/
		set @start_time = GETDATE();

		PRINT('>> Truncating Table: bronze.erp_loc_a101')
		TRUNCATE TABLE bronze.erp_loc_a101
		PRINT('>> Inserting Data Into: bronze.erp_loc_a101')
		BULK INSERT bronze.erp_loc_a101
		FROM 'C:\Users\HP\Desktop\Programacion\Workspace\Data Engineering\sql-data-warehouse-project\01_datasets\source_erp\LOC_A101.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		set @end_time = GETDATE();

		PRINT('------------------------------------------------')
		PRINT('>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + 'seconds'); 
		PRINT('------------------------------------------------')
		/*
		SELECT * FROM bronze.erp_loc_a101
		SELECT COUNT(*) FROM bronze.erp_loc_a101
		*/

		/*
		===========================================
		Inserting data on bronze.erp_px_cat_g1v2
		===========================================
		*/
		set @start_time = GETDATE();

		PRINT('>> Truncating Table: bronze.erp_px_cat_g1v2')
		TRUNCATE TABLE bronze.erp_px_cat_g1v2
		PRINT('>> Inserting Data Into: bronze.erp_px_cat_g1v2')
		BULK INSERT bronze.erp_px_cat_g1v2
		FROM 'C:\Users\HP\Desktop\Programacion\Workspace\Data Engineering\sql-data-warehouse-project\01_datasets\source_erp\PX_CAT_G1V2.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		set @end_time = GETDATE();

		PRINT('------------------------------------------------')
		PRINT('>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + 'seconds'); 
		PRINT('------------------------------------------------')
		/*
		SELECT * FROM bronze.erp_px_cat_g1v2
		SELECT COUNT(*) FROM bronze.erp_px_cat_g1v2
		*/
	END TRY
	BEGIN CATCH
		PRINT('=====================================================')
		PRINT('ERROR OCURRED DURING LOADING BRONZE LAYER')
 		PRINT('Error Message' + CAST (ERROR_MESSAGE() AS NVARCHAR));
		PRINT('Error Message' + CAST (ERROR_NUMBER() AS NVARCHAR));
		PRINT('=====================================================')
	END CATCH
END;
