-- -------------------------------------------------------------------------------------------------
-- Database Name: mosip_pms
-- Table Name 	: pms.reg_device_sub_type
-- Purpose    	: Device Sub Type : Sub types of devices that are supported by the MOSIP system,  like  Slab, Single, Touchless...etc
--           
-- Create By   	: Ram Bhatt
-- Created Date	: Nov-2021
-- 
-- Modified Date        Modified By         Comments / Remarks
-- ------------------------------------------------------------------------------------------

-- ------------------------------------------------------------------------------------------
-- object: pms.reg_device_sub_type | type: TABLE --
-- DROP TABLE IF EXISTS pms.reg_device_sub_type CASCADE;
CREATE TABLE "pms"."reg_device_sub_type"(
	"code" VARCHAR2(36 CHAR) NOT NULL,
	"dtyp_code" VARCHAR2(36 CHAR) NOT NULL,
	"name" VARCHAR2(64 CHAR) NOT NULL,
	"descr" VARCHAR2(512 CHAR),
	"is_active" BOOLEAN NOT NULL,
	"cr_by" VARCHAR2(256 CHAR) NOT NULL,
	"cr_dtimes" TIMESTAMP(6) NOT NULL,
	"upd_by" VARCHAR2(256 CHAR),
	"upd_dtimes" TIMESTAMP(6),
	"is_deleted" BOOLEAN DEFAULT FALSE,
	"del_dtimes" TIMESTAMP(6),
	CONSTRAINT "pk_rdstyp_code" PRIMARY KEY ("code","dtyp_code")
);
-- ddl-end --
COMMENT ON TABLE "pms"."reg_device_sub_type" IS 'Device Type : Sub types of devices that are supported by the MOSIP system,  like  Slab, Single, Touchless...etc';
-- ddl-end --
COMMENT ON COLUMN "pms"."reg_device_sub_type"."code" IS 'Device Sub Type Code: Sub types of devices used for registration processes, authentication...etc for ex., SLB, SINGLE, FULLFACE... etc';
-- ddl-end --
COMMENT ON COLUMN "pms"."reg_device_sub_type"."dtyp_code" IS 'Device Type Code : Code of the device type where this sub type belongs to. refers to master.reg_device_type.code';
-- ddl-end --
COMMENT ON COLUMN "pms"."reg_device_sub_type"."name" IS 'Device Name: Name of the device sub type';
-- ddl-end --
COMMENT ON COLUMN "pms"."reg_device_sub_type"."descr" IS 'Device description: Device sub type description';
-- ddl-end --
COMMENT ON COLUMN "pms"."reg_device_sub_type"."is_active" IS 'IS_Active : Flag to mark whether the record/device is Active or In-active';
-- ddl-end --
COMMENT ON COLUMN "pms"."reg_device_sub_type"."cr_by" IS 'Created By : ID or name of the user who create / insert record';
-- ddl-end --
COMMENT ON COLUMN "pms"."reg_device_sub_type"."cr_dtimes" IS 'Created DateTimestamp : Date and Timestamp when the record is created/inserted';
-- ddl-end --
COMMENT ON COLUMN "pms"."reg_device_sub_type"."upd_by" IS 'Updated By : ID or name of the user who update the record with new values';
-- ddl-end --
COMMENT ON COLUMN "pms"."reg_device_sub_type"."upd_dtimes" IS 'Updated DateTimestamp : Date and Timestamp when any of the fields in the record is updated with new values.';
-- ddl-end --
COMMENT ON COLUMN "pms"."reg_device_sub_type"."is_deleted" IS 'IS_Deleted : Flag to mark whether the record is Soft deleted.';
-- ddl-end --
COMMENT ON COLUMN "pms"."reg_device_sub_type"."del_dtimes" IS 'Deleted DateTimestamp : Date and Timestamp when the record is soft deleted with is_deleted=TRUE';
-- ddl-end --
