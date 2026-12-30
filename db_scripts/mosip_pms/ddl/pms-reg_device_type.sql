CREATE TABLE "pms"."reg_device_type"(
	"code" VARCHAR2(36 CHAR) NOT NULL,
	"name" VARCHAR2(64 CHAR) NOT NULL,
	"descr" VARCHAR2(512 CHAR),
	"is_active" BOOLEAN NOT NULL,
	"cr_by" VARCHAR2(256 CHAR) NOT NULL,
	"cr_dtimes" TIMESTAMP(6) NOT NULL,
	"upd_by" VARCHAR2(256 CHAR),
	"upd_dtimes" TIMESTAMP(6),
	"is_deleted" BOOLEAN DEFAULT FALSE,
	"del_dtimes" TIMESTAMP(6),
	CONSTRAINT "pk_rdtyp_code" PRIMARY KEY ("code")
);

COMMENT ON TABLE "pms"."reg_device_type" IS 'Device Type : Types of devices that are supported by the MOSIP system,  like  scanning, finger, face, iris etc';
COMMENT ON COLUMN "pms"."reg_device_type"."code" IS 'Device Type Code: Types of devices used for registration processes, authentication...etc for ex., FNR, FACE, IRIS... etc';
COMMENT ON COLUMN "pms"."reg_device_type"."name" IS 'Device Name: Name of the device type';
COMMENT ON COLUMN "pms"."reg_device_type"."descr" IS 'Device description: Device sub type description';
COMMENT ON COLUMN "pms"."reg_device_type"."is_active" IS 'IS_Active : Flag to mark whether the record/device is Active or In-active';
COMMENT ON COLUMN "pms"."reg_device_type"."cr_by" IS 'Created By : ID or name of the user who create / insert record';
COMMENT ON COLUMN "pms"."reg_device_type"."cr_dtimes" IS 'Created DateTimestamp : Date and Timestamp when the record is created/inserted';
COMMENT ON COLUMN "pms"."reg_device_type"."upd_by" IS 'Updated By : ID or name of the user who update the record with new values';
COMMENT ON COLUMN "pms"."reg_device_type"."upd_dtimes" IS 'Updated DateTimestamp : Date and Timestamp when any of the fields in the record is updated with new values.';
COMMENT ON COLUMN "pms"."reg_device_type"."is_deleted" IS 'IS_Deleted : Flag to mark whether the record is Soft deleted.';
COMMENT ON COLUMN "pms"."reg_device_type"."del_dtimes" IS 'Deleted DateTimestamp : Date and Timestamp when the record is soft deleted with is_deleted=TRUE';
