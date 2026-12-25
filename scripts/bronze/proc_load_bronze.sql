/*
===================================================================================================
Stored Procedure: Load Bronze Layer (Source -> Bronze)
===================================================================================================
Script Purpose: 
I This stored procedure loads data into the 'bronze' schema from external SV files.

It performs the following actions:
- Truncates the bronze tables before loading data.
- Uses the BULK INSERT command to load data from csv Files to bronze tables.

Parameters: 
This stored procedure does not accept any parameters or return any values.

Usage Example: 
EXEC bronze.load_bronze;
====================================================================================================
*/

--We have to use this full load whenever we get new data, repatedly for that use store procedure ..
CREATE OR ALTER PROCEDURE bronze.load_bronze AS 
BEGIN
DECLARE @start_time  datetime , @end_time datetime,@start_batch_time datetime, @end_batch_time datetime
	SET @start_batch_time = GETDATE();
		BEGIN TRY
		-- FULL LOAD = TRUNCATE AND INSERT 
		-- We can print messege using print statement 
		PRINT'=============================================';
		PRINT'LOADING BRONZE LAYER';
		PRINT'=============================================';
		PRINT '--------------------------------------------';
		PRINT'LOADING THE CRM TABLES';
		PRINT '--------------------------------------------';

		-- IT GIVES TIME - WHEN WE LOADING TABLE
		SET @start_time = GETDATE();
		PRINT'>> TRUNCATING TABLE :bronze.crm_cust_info';
		TRUNCATE TABLE [bronze].[crm_cust_info] ;

		PRINT'>> INSERTING DATA INTO TABLE :[bronze].[crm_cust_info]';
		BULK INSERT bronze.crm_cust_info
		FROM 'D:\5. Self Tasks\Project\Datasets\source_crm\cust_info.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR =',',
			TABLOCK 
		);
		-- IT GIVE TIME ,WHEN WE COMPLETED LOADING TABLE 
		SET @end_time = GETDATE();
		PRINT '>> LOAD DURATION :'+ cast(DATEDIFF(SECOND,@start_time, @end_time) as nvarchar) + 'seconds'; 
		-- Since datediff()gives result as num we have to cast it in nvarchar 
		PRINT '--------------------------------------------';

		SET @start_time = GETDATE();
		PRINT'>> TRUNCATING TABLE :[bronze].[crm_prd_info]';
		TRUNCATE TABLE [bronze].[crm_prd_info] ;
		PRINT'>> INSERTING DATA INTO TABLE :[bronze].[crm_prd_info]';
		BULK INSERT bronze.crm_prd_info
		FROM 'D:\5. Self Tasks\Project\Datasets\source_crm\prd_info.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR =',',
			TABLOCK 
		);
		SET @end_time = GETDATE();
		PRINT '>> LOAD DURATION :'+ cast(DATEDIFF(SECOND,@start_time, @end_time) as nvarchar) + 'seconds'; 
		PRINT '--------------------------------------------';

		SET @start_time = GETDATE();
		PRINT'>> TRUNCATING TABLE :[bronze].[crm_sales_details]';
		TRUNCATE TABLE [bronze].[crm_sales_details];
		PRINT'>> INSERTING DATA INTO TABLE :[bronze].[crm_sales_details]';
		BULK INSERT bronze.crm_sales_details
		FROM 'D:\5. Self Tasks\Project\Datasets\source_crm\sales_details.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR =',',
			TABLOCK 
		);
		SET @end_time = GETDATE();
		PRINT '>> LOAD DURATION :'+ cast(DATEDIFF(SECOND,@start_time, @end_time) as nvarchar) + 'seconds'; 


		PRINT '--------------------------------------------';
		PRINT'LOADING THE ERP TABLES';
		PRINT '--------------------------------------------';
	

		SET @start_time = GETDATE();
		PRINT'>> TRUNCATING TABLE :[bronze].[erp_cust_az12]';
		TRUNCATE TABLE [bronze].[erp_cust_az12] ;
		PRINT'>> INSERTING DATA INTO TABLE :[bronze].[erp_cust_az12]';
		BULK INSERT bronze.erp_cust_az12
		FROM 'D:\5. Self Tasks\Project\Datasets\source_erp\CUST_AZ12.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR =',',
			TABLOCK 
		);
		SET @end_time = GETDATE();
		PRINT '>> LOAD DURATION :'+ cast(DATEDIFF(SECOND,@start_time, @end_time) as nvarchar) + 'seconds'; 
		PRINT '--------------------------------------------';

		SET @start_time = GETDATE();
		PRINT'>> TRUNCATING TABLE :[bronze].[erp_loc_a101]';
		TRUNCATE TABLE [bronze].[erp_loc_a101] ;
		PRINT'>> INSERTING DATA INTO TABLE :[bronze].[erp_loc_a101]';
		BULK INSERT bronze.erp_loc_a101
		FROM 'D:\5. Self Tasks\Project\Datasets\source_erp\LOC_A101.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR =',',
			TABLOCK 
		);
		SET @end_time = GETDATE();
		PRINT '>> LOAD DURATION :'+ cast(DATEDIFF(SECOND,@start_time, @end_time) as nvarchar) + 'seconds'; 
		PRINT '--------------------------------------------';

		SET @start_time = GETDATE();
		PRINT'>> TRUNCATING TABLE :bronze.[erp_px_cat_glv2]';
		TRUNCATE TABLE  [bronze].[erp_px_cat_glv2];
		PRINT'>> INSERTING DATA INTO TABLE :[bronze].[erp_px_cat_glv2]';
		BULK INSERT [bronze].[erp_px_cat_glv2]  
		FROM 'D:\5. Self Tasks\Project\Datasets\source_erp\PX_CAT_G1V2.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR =',',
			TABLOCK 
		);
		SET @end_time = GETDATE();
		PRINT '>> LOAD DURATION :'+ cast(DATEDIFF(SECOND,@start_time, @end_time) as nvarchar) + 'seconds'; 
		PRINT '--------------------------------------------';
		END TRY
		BEGIN CATCH 
			PRINT'=================================================';
			PRINT'ERROR OCCURED DURING LOADING BRONZE LAYER';
			PRINT 'ERROR MESSEGE'+ERROR_MESSAGE();
			PRINT 'ERROR MESSAGE'+CAST(ERROR_NUMBER() AS NVARCHAR);
			PRINT 'ERROR MESSAGE'+CAST(ERROR_STATE() AS NVARCHAR);
			PRINT'=================================================';
		END CATCH 
	SET @end_batch_time = GETDATE();
	PRINT '>> TOTAL LOAD DURATION :'+ cast(DATEDIFF(SECOND,@start_batch_time, @end_batch_time) as nvarchar) + 'seconds'; 
END

-- 1. After execution used following in new tab to run procedure :
--	  EXEC bronze.load_bronze

-- 2.
-- ADD TRY...CATCH :- 
--	It ensures data integrity,error handling and issue logging for easier debugging
--	syntax :- 
--	BEGIN TRY 
--		{ BLOCK OF CODE }
--	END TRY 
--	BEGIN CATCH
--		SQL runs try block and if it is fails, it runs CATCH block to handle error
--		{ BLOCK OF CODE }		
--  END CATCH

-- 3. 
--THE IMP THING IS TO TRACK ETL DURATION :
-- It helps to dentify bottlenecks, optimize performance, monitor trends, detect issues

-- 
