ALTER TABLE "pms"."auth_policy" ADD CONSTRAINT "fk_apol_polg" FOREIGN KEY ("policy_group_id")
REFERENCES "pms"."policy_group" ("id");

ALTER TABLE "pms"."partner" ADD CONSTRAINT "fk_part_code" FOREIGN KEY ("partner_type_code")
REFERENCES "pms"."partner_type" ("code");

ALTER TABLE "pms"."partner_contact" ADD CONSTRAINT "fk_partcnt_id" FOREIGN KEY ("partner_id")
REFERENCES "pms"."partner" ("id");

ALTER TABLE "pms"."partner_policy" ADD CONSTRAINT "fk_ppol_part" FOREIGN KEY ("part_id")
REFERENCES "pms"."partner" ("id");

ALTER TABLE "pms"."partner_policy" ADD CONSTRAINT "fk_ppol_apol" FOREIGN KEY ("policy_id")
REFERENCES "pms"."auth_policy" ("id");

ALTER TABLE "pms"."partner_policy_request" ADD CONSTRAINT "fk_papr_part" FOREIGN KEY ("part_id")
REFERENCES "pms"."partner" ("id");

ALTER TABLE "pms"."partner_policy_bioextract" ADD CONSTRAINT "fk_ppbe_part" FOREIGN KEY ("part_id")
REFERENCES "pms"."partner" ("id");

ALTER TABLE "pms"."partner_policy_bioextract" ADD CONSTRAINT "fk_ppbe_pol" FOREIGN KEY ("policy_id")
REFERENCES "pms"."auth_policy" ("id");

ALTER TABLE "pms"."partner_policy_credential_type" ADD CONSTRAINT "fk_part_id" FOREIGN KEY ("part_id")
REFERENCES "pms"."partner" ("id");

ALTER TABLE "pms"."partner_policy_credential_type" ADD CONSTRAINT "fk_pol_id" FOREIGN KEY ("policy_id")
REFERENCES "pms"."auth_policy" ("id");

ALTER TABLE "pms"."device_detail" ADD CONSTRAINT "fk_devdtl_id" FOREIGN KEY ("dstype_code","dtype_code")
REFERENCES "pms"."reg_device_sub_type" ("code","dtyp_code");

ALTER TABLE "pms"."reg_device_sub_type" ADD CONSTRAINT "fk_rdstyp_dtype_code" FOREIGN KEY ("dtyp_code")
REFERENCES "pms"."reg_device_type" ("code");

-- uk_apol: PostgreSQL UNIQUE permits duplicate keys when a key component is NULL.
CREATE UNIQUE INDEX "pms"."uk_apol" ON "pms"."auth_policy" (
    CASE WHEN "policy_group_id" IS NOT NULL THEN "policy_group_id" END,
    CASE WHEN "policy_group_id" IS NOT NULL THEN "name" END
);

-- uk_apolh: PostgreSQL UNIQUE permits duplicate keys when a key component is NULL.
CREATE UNIQUE INDEX "pms"."uk_apolh" ON "pms"."auth_policy_h" (
    CASE WHEN "policy_group_id" IS NOT NULL THEN "eff_dtimes" END,
    CASE WHEN "policy_group_id" IS NOT NULL THEN "policy_group_id" END,
    CASE WHEN "policy_group_id" IS NOT NULL THEN "name" END
);

-- uk_partcnt_idcnt: PostgreSQL UNIQUE permits duplicate keys when a key component is NULL.
CREATE UNIQUE INDEX "pms"."uk_partcnt_idcnt" ON "pms"."partner_contact" (
    CASE WHEN "contact_no" IS NOT NULL THEN "partner_id" END,
    CASE WHEN "contact_no" IS NOT NULL THEN "contact_no" END
);

-- uk_partcnt_ideml: PostgreSQL UNIQUE permits duplicate keys when a key component is NULL.
CREATE UNIQUE INDEX "pms"."uk_partcnt_ideml" ON "pms"."partner_contact" (
    CASE WHEN "email_id" IS NOT NULL THEN "partner_id" END,
    CASE WHEN "email_id" IS NOT NULL THEN "email_id" END
);

-- Preserve PostgreSQL's filtered unique index and NULL semantics.
CREATE UNIQUE INDEX "pms"."uk_devdtl_make_model_approval_status" ON "pms"."device_detail" (
    CASE WHEN "approval_status" != 'rejected' AND NOT ("approval_status" = 'approved' AND "is_active" = FALSE)
         THEN "dprovider_id" END,
    CASE WHEN "approval_status" != 'rejected' AND NOT ("approval_status" = 'approved' AND "is_active" = FALSE)
         THEN "dtype_code" END,
    CASE WHEN "approval_status" != 'rejected' AND NOT ("approval_status" = 'approved' AND "is_active" = FALSE)
         THEN "dstype_code" END,
    CASE WHEN "approval_status" != 'rejected' AND NOT ("approval_status" = 'approved' AND "is_active" = FALSE)
         THEN "make" END,
    CASE WHEN "approval_status" != 'rejected' AND NOT ("approval_status" = 'approved' AND "is_active" = FALSE)
         THEN "model" END
);

-- Preserve PostgreSQL's filtered unique index and NULL semantics.
CREATE UNIQUE INDEX "pms"."uk_fcdtl_make_model_approval_status" ON "pms"."ftp_chip_detail" (
    CASE WHEN "approval_status" != 'rejected' AND NOT ("approval_status" = 'approved' AND "is_active" = FALSE) AND "make" IS NOT NULL AND "model" IS NOT NULL
         THEN "foundational_trust_provider_id" END,
    CASE WHEN "approval_status" != 'rejected' AND NOT ("approval_status" = 'approved' AND "is_active" = FALSE) AND "make" IS NOT NULL AND "model" IS NOT NULL
         THEN "make" END,
    CASE WHEN "approval_status" != 'rejected' AND NOT ("approval_status" = 'approved' AND "is_active" = FALSE) AND "make" IS NOT NULL AND "model" IS NOT NULL
         THEN "model" END
);
