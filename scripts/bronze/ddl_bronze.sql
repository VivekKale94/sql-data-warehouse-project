/*
************************************************************************************
DDL Script : Create Bronze Tables
************************************************************************************
Script Purpose :
	This scripts create tables in bronze schema, dropping existing tables 
	if they exists.
Run this script to re-define the DDL structure of 'bronze' Tables 
************************************************************************************
*/


IF OBJECT_ID ('bronze.crm_cust_info' ,'U') IS NOT NULL
DROP TABLE bronze.crm_cust_info;
CREATE TABLE [bronze].[crm_cust_info](
	[cst_id] [int] NULL,
	[cst_key] [nvarchar](50) NULL,
	[cst_firstname] [nvarchar](50) NULL,
	[cst_lastname] [nvarchar](50) NULL,
	[cst_material_status] [nvarchar](50) NULL,
	[cst_gndr] [nvarchar](50) NULL,
	[cst_create_date] [date] NULL
) ON [PRIMARY]
GO

IF OBJECT_ID ('bronze.crm_prd_info' ,'U') IS NOT NULL
DROP TABLE bronze.crm_prd_info;
create table bronze.crm_prd_info(
prd_id Int ,
prd_key nvarchar(50),
prd_nm nvarchar(50),
prd_cost int ,
prd_line nvarchar(50),
prd_start_dt datetime,
prd_end_dt datetime
) ;

GO
IF OBJECT_ID ('bronze.crm_sales_details' ,'U') IS NOT NULL
DROP TABLE bronze.crm_sales_details;
create table bronze.crm_sales_details(
sls_ord_num nvarchar(50) ,
sls_prd_key nvarchar(50),
sls_cust_id int,
sls_order_dt int,
sls_ship_dt int,
sls_due_dt int,
sls_sales int,
sls_quantity int,
sls_price int );

GO
IF OBJECT_ID ('bronze.erp_loc_a101' ,'U') IS NOT NULL
DROP TABLE bronze.erp_loc_a101;
create table bronze.erp_loc_a101(
cid nvarchar(50),
cntry nvarchar(50) 
);

GO
IF OBJECT_ID ('bronze.erp_cust_az12' ,'U') IS NOT NULL
DROP TABLE bronze.erp_cust_az12;
create table bronze.erp_cust_az12(
cid nvarchar(50),
bdate date ,
gen nvarchar(50)
);

GO
IF OBJECT_ID ('bronze.erp_px_cat_glv2' ,'U') IS NOT NULL
DROP TABLE bronze.erp_px_cat_glv2;
create table bronze.erp_px_cat_glv2(
id nvarchar(50),
cat nvarchar(50),
subcat nvarchar(50),
maintenance nvarchar(50)
);
GO
