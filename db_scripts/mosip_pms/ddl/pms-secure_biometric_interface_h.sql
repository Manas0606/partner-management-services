-- TODO: check if provider_id non null constraint is required.
CREATE TABLE "pms"."secure_biometric_interface_h"(
	"id" VARCHAR2(36 CHAR) NOT NULL,
	"sw_binary_hash" BLOB NOT NULL,
	"sw_version" VARCHAR2(64 CHAR) NOT NULL,
	"sw_cr_dtimes" TIMESTAMP(6),
	"sw_expiry_dtimes" TIMESTAMP(6),
	"approval_status" VARCHAR2(36 CHAR) NOT NULL,
	"is_active" BOOLEAN NOT NULL,
	"cr_by" VARCHAR2(256 CHAR) NOT NULL,
	"cr_dtimes" TIMESTAMP(6) NOT NULL,
	"upd_by" VARCHAR2(256 CHAR),
	"upd_dtimes" TIMESTAMP(6),
	"is_deleted" BOOLEAN DEFAULT FALSE,
	"del_dtimes" TIMESTAMP(6),
	"eff_dtimes" TIMESTAMP(6) NOT NULL,
	-- provider_id character varying(36) NOT NULL,
	"provider_id" VARCHAR2(36 CHAR),
	"partner_org_name" VARCHAR2(128 CHAR),
	CONSTRAINT "pk_mdsh_id" PRIMARY KEY ("id","eff_dtimes")
);

COMMENT ON TABLE "pms"."secure_biometric_interface_h" IS 'MOSIP Secure Biometric Interface History : History of changes of any MOSIP secure biometric interface will be stored in history table to track any chnages for future validations.';
COMMENT ON COLUMN "pms"."secure_biometric_interface_h"."id" IS 'ID: Unigue service ID, Service ID is geerated by the MOSIP system';
COMMENT ON COLUMN "pms"."secure_biometric_interface_h"."sw_binary_hash" IS 'Software Binary Hash : Its is a software binary stored in MOSIP system for the devices';
COMMENT ON COLUMN "pms"."secure_biometric_interface_h"."sw_version" IS 'Software Version : Version of the stored software';
COMMENT ON COLUMN "pms"."secure_biometric_interface_h"."sw_cr_dtimes" IS 'Software Created Date Time: Date and Time on which this software is created';
COMMENT ON COLUMN "pms"."secure_biometric_interface_h"."sw_expiry_dtimes" IS 'Software Expiry Date Time: Expiry date and time of the device software';
COMMENT ON COLUMN "pms"."secure_biometric_interface_h"."approval_status" IS 'Approval Status';
COMMENT ON COLUMN "pms"."secure_biometric_interface_h"."is_active" IS 'IS_Active : Flag to mark whether the record/device is Active or In-active';
COMMENT ON COLUMN "pms"."secure_biometric_interface_h"."cr_by" IS 'Created By : ID or name of the user who create / insert record';
COMMENT ON COLUMN "pms"."secure_biometric_interface_h"."cr_dtimes" IS 'Created DateTimestamp : Date and Timestamp when the record is created/inserted';
COMMENT ON COLUMN "pms"."secure_biometric_interface_h"."upd_by" IS 'Updated By : ID or name of the user who update the record with new values';
COMMENT ON COLUMN "pms"."secure_biometric_interface_h"."upd_dtimes" IS 'Updated DateTimestamp : Date and Timestamp when any of the fields in the record is updated with new values.';
COMMENT ON COLUMN "pms"."secure_biometric_interface_h"."is_deleted" IS 'IS_Deleted : Flag to mark whether the record is Soft deleted.';
COMMENT ON COLUMN "pms"."secure_biometric_interface_h"."del_dtimes" IS 'Deleted DateTimestamp : Date and Timestamp when the record is soft deleted with is_deleted=TRUE';
COMMENT ON COLUMN "pms"."secure_biometric_interface_h"."eff_dtimes" IS 'Effective Date Timestamp : This to track master record whenever there is an INSERT/UPDATE/DELETE ( soft delete ).  The current record is effective from this date-time.';
