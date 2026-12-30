-- -------------------------------------------------------------------------------------------------
-- Database Name: mosip_pms
-- Table Name 	: pms.device_detail
-- Purpose    	: Device Detail SBI : Mapping of device details and SBI
--           
-- Create By   	: Ram Bhatt
-- Created Date	: Dec-2021
-- 
-- Modified Date        Modified By         Comments / Remarks
-- ------------------------------------------------------------------------------------------

-- ------------------------------------------------------------------------------------------
-- object: pms.device_detail | type: TABLE --
-- DROP TABLE IF EXISTS pms.device_detail_sbi CASCADE;
CREATE TABLE "pms"."device_detail_sbi"(
	"dprovider_id" VARCHAR2(36 CHAR) NOT NULL,
	"partner_org_name" VARCHAR2(128 CHAR),
	"device_detail_id" VARCHAR2(36 CHAR) NOT NULL,
	"sbi_id" VARCHAR2(36 CHAR) NOT NULL,
	"is_active" BOOLEAN NOT NULL,
	"cr_by" VARCHAR2(256 CHAR) NOT NULL,
	"cr_dtimes" TIMESTAMP(6) NOT NULL,
	"upd_by" VARCHAR2(256 CHAR),
	"upd_dtimes" TIMESTAMP(6),
	"is_deleted" BOOLEAN DEFAULT FALSE,
	"del_dtimes" TIMESTAMP(6)
);
-- ddl-end --

