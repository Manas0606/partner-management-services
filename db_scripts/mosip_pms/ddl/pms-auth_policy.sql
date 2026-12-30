-- -------------------------------------------------------------------------------------------------
-- Database Name: mosip_pms
-- Table Name : pms.auth_policy
-- Purpose    : Authentication Policy: The authentication policy is defined in this table. An authentication policy can be of single or a group of authentication types supported by the auth services of MOSIP application.
--           
-- Create By   	: Sadanandegowda DM
-- Created Date	: Aug-2020
-- 
-- Modified Date        Modified By         Comments / Remarks
-- ------------------------------------------------------------------------------------------
-- Aug-2020             Sadanndegowda       Added policy_type, version, schema and validity
-- Aug-2020             Sadanndegowda       Updated Schema name
-- Jan-2021		Ram Bhatt	    Set is_deleted flag to not null and default false   
-- Mar-2021		Ram Bhatt	    Reverting is_deleted flag not null changes for 1.1.5  
-- ------------------------------------------------------------------------------------------

-- object: pms.auth_policy | type: TABLE --
-- DROP TABLE IF EXISTS pms.auth_policy CASCADE;
-- Oracle STANDARD supports up to 4000 bytes for VARCHAR2; use CLOB for the source VARCHAR(5120).
CREATE TABLE "pms"."auth_policy"(
	"id" VARCHAR2(36 CHAR) NOT NULL,
	"policy_group_id" VARCHAR2(36 CHAR),
	"name" VARCHAR2(128 CHAR) NOT NULL,
	"descr" VARCHAR2(256 CHAR) NOT NULL,
	"policy_file_id" CLOB NOT NULL,
	"policy_type" VARCHAR2(36 CHAR) NOT NULL,
	"version" VARCHAR2(8 CHAR) NOT NULL,
	"policy_schema" CLOB,
	"valid_from_date" TIMESTAMP(6) NOT NULL,
	"valid_to_date" TIMESTAMP(6) NOT NULL,
	"is_active" BOOLEAN NOT NULL,
	"cr_by" VARCHAR2(256 CHAR) NOT NULL,
	"cr_dtimes" TIMESTAMP(6) NOT NULL,
	"upd_by" VARCHAR2(256 CHAR),
	"upd_dtimes" TIMESTAMP(6),
	"is_deleted" BOOLEAN DEFAULT FALSE,
	"del_dtimes" TIMESTAMP(6),
	CONSTRAINT "pk_apol" PRIMARY KEY ("id")
);
-- ddl-end --
COMMENT ON TABLE "pms"."auth_policy" IS 'Authentication Policy: The authentication policy is defined in this table. An authentication policy can be of single or a group of authentication types supported by the auth services of MOSIP application. ';
-- ddl-end --
COMMENT ON COLUMN "pms"."auth_policy"."id" IS 'ID: A unique identity ';
-- ddl-end --
COMMENT ON COLUMN "pms"."auth_policy"."policy_group_id" IS 'Polocy Group ID: Id of the policy group to which this policy belongs.';
-- ddl-end --
COMMENT ON COLUMN "pms"."auth_policy"."name" IS 'Name: Name of the policy';
-- ddl-end --
COMMENT ON COLUMN "pms"."auth_policy"."descr" IS 'Description: Description of the policy';
-- ddl-end --
COMMENT ON COLUMN "pms"."auth_policy"."policy_file_id" IS 'Policy File ID: Policy are defined by Policy / Partner manager are stored in file system or key based storages like CEPH. The policy file details (location / id / key) is stored here.';
-- ddl-end --
COMMENT ON COLUMN "pms"."auth_policy"."policy_type" IS 'Policy Type: Type of the policy for example authentication, Data_Share, Credential_Issuance...etc.';
-- ddl-end --
COMMENT ON COLUMN "pms"."auth_policy"."version" IS 'Policy Version : Version number of the policy, Version to be upgraded based on changes to the policy';
-- ddl-end --
COMMENT ON COLUMN "pms"."auth_policy"."policy_schema" IS 'Policy Schema: Policy schema, schema is populated based on policy type';
-- ddl-end --
COMMENT ON COLUMN "pms"."auth_policy"."valid_from_date" IS 'Policy Valid From Date: Date and time from when the policy is valid';
-- ddl-end --
COMMENT ON COLUMN "pms"."auth_policy"."valid_to_date" IS 'Valid To Date: Date and time till when the policy is valid ';
-- ddl-end --
COMMENT ON COLUMN "pms"."auth_policy"."is_active" IS 'IS_Active : Flag to mark whether the record is Active or In-active';
-- ddl-end --
COMMENT ON COLUMN "pms"."auth_policy"."cr_by" IS 'Created By : ID or name of the user who create / insert record';
-- ddl-end --
COMMENT ON COLUMN "pms"."auth_policy"."cr_dtimes" IS 'Created DateTimestamp : Date and Timestamp when the record is created/inserted';
-- ddl-end --
COMMENT ON COLUMN "pms"."auth_policy"."upd_by" IS 'Updated By : ID or name of the user who update the record with new values';
-- ddl-end --
COMMENT ON COLUMN "pms"."auth_policy"."upd_dtimes" IS 'Updated DateTimestamp : Date and Timestamp when any of the fields in the record is updated with new values.';
-- ddl-end --
COMMENT ON COLUMN "pms"."auth_policy"."is_deleted" IS 'IS_Deleted : Flag to mark whether the record is Soft deleted.';
-- ddl-end --
COMMENT ON COLUMN "pms"."auth_policy"."del_dtimes" IS 'Deleted DateTimestamp : Date and Timestamp when the record is soft deleted with is_deleted=TRUE';
-- ddl-end --
