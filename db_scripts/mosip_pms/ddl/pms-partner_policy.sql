CREATE TABLE "pms"."partner_policy"(
    "policy_api_key" VARCHAR2(128 CHAR) NOT NULL,
    "part_id" VARCHAR2(36 CHAR) NOT NULL,
    "policy_id" VARCHAR2(36 CHAR) NOT NULL,
    "valid_from_datetime" TIMESTAMP(6) NOT NULL,
    "valid_to_datetime" TIMESTAMP(6),
    "is_active" BOOLEAN NOT NULL,
    "cr_by" VARCHAR2(256 CHAR) NOT NULL,
    "cr_dtimes" TIMESTAMP(6) NOT NULL,
    "upd_by" VARCHAR2(256 CHAR),
    "upd_dtimes" TIMESTAMP(6),
    "is_deleted" BOOLEAN DEFAULT FALSE,
    "del_dtimes" TIMESTAMP(6),
    "label" VARCHAR2(36 CHAR) NOT NULL,
    CONSTRAINT "pk_ppol" PRIMARY KEY ("policy_api_key"),
    CONSTRAINT "uk_ppol" UNIQUE ("part_id","policy_id","valid_from_datetime")
);

COMMENT ON TABLE "pms"."partner_policy" IS 'Partner Policy: Authentication policies assigned to a partner once the policy creation request is approved. An Policy API Key is generated and provided to the partner that will be used as part of auth requests.';
COMMENT ON COLUMN "pms"."partner_policy"."policy_api_key" IS 'Policy API Key: ';
COMMENT ON COLUMN "pms"."partner_policy"."part_id" IS 'Partner ID: Partner ID, refers to pmp.partner .id';
COMMENT ON COLUMN "pms"."partner_policy"."policy_id" IS 'Policy ID: Policy ID, refers to pmp.auth_policy .id';
COMMENT ON COLUMN "pms"."partner_policy"."valid_from_datetime" IS 'Valid From Datetime: Date and time from when the policy is valid.';
COMMENT ON COLUMN "pms"."partner_policy"."valid_to_datetime" IS 'Valid To Datetime: Date and time till when the policy is valid.';
COMMENT ON COLUMN "pms"."partner_policy"."is_active" IS 'IS_Active : Flag to mark whether the record is Active or In-active';
COMMENT ON COLUMN "pms"."partner_policy"."cr_by" IS 'Created By : ID or name of the user who create / insert record';
COMMENT ON COLUMN "pms"."partner_policy"."cr_dtimes" IS 'Created DateTimestamp : Date and Timestamp when the record is created/inserted';
COMMENT ON COLUMN "pms"."partner_policy"."upd_by" IS 'Updated By : ID or name of the user who update the record with new values';
COMMENT ON COLUMN "pms"."partner_policy"."upd_dtimes" IS 'Updated DateTimestamp : Date and Timestamp when any of the fields in the record is updated with new values.';
COMMENT ON COLUMN "pms"."partner_policy"."is_deleted" IS 'IS_Deleted : Flag to mark whether the record is Soft deleted.';
COMMENT ON COLUMN "pms"."partner_policy"."del_dtimes" IS 'Deleted DateTimestamp : Date and Timestamp when the record is soft deleted with is_deleted=TRUE';
