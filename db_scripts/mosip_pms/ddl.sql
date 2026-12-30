WHENEVER OSERROR EXIT FAILURE ROLLBACK
WHENEVER SQLERROR EXIT FAILURE ROLLBACK
SET SQLBLANKLINES ON
SET DEFINE OFF

-- Run as the schema owner in the target PDB.
BEGIN
  IF SYS_CONTEXT('USERENV','SESSION_USER') <> 'pms'
     OR SYS_CONTEXT('USERENV','CON_NAME') = 'CDB$ROOT' THEN
    RAISE_APPLICATION_ERROR(-20001,'Connect as pms in the target PDB.');
  END IF;
  DECLARE n NUMBER;
  BEGIN
    SELECT COUNT(*) INTO n FROM user_objects
      WHERE object_type IN ('TABLE','VIEW','SEQUENCE','INDEX','MATERIALIZED VIEW');
    IF n <> 0 THEN RAISE_APPLICATION_ERROR(-20004, 'Schema already contains objects.'); END IF;
  END;
END;
/

@@ddl/pms-auth_policy.sql
@@ddl/pms-auth_policy_h.sql
@@ddl/pms-device_detail.sql
@@ddl/pms-device_detail_sbi.sql
@@ddl/pms-ftp_chip_detail.sql
@@ddl/pms-misp.sql
@@ddl/pms-misp_license.sql
@@ddl/pms-otp_transaction.sql
@@ddl/pms-partner.sql
@@ddl/pms-partner_contact.sql
@@ddl/pms-partner_h.sql
@@ddl/pms-partner_policy.sql
@@ddl/pms-partner_policy_bioextract.sql
@@ddl/pms-partner_policy_credential_type.sql
@@ddl/pms-partner_policy_request.sql
@@ddl/pms-partner_type.sql
@@ddl/pms-policy_group.sql
@@ddl/pms-reg_device_sub_type.sql
@@ddl/pms-reg_device_type.sql
@@ddl/pms-secure_biometric_interface.sql
@@ddl/pms-secure_biometric_interface_h.sql
@@ddl/pms-tspid_seq.sql
@@ddl/pms-oidc_client.sql
@@ddl/pms-user_details.sql
@@ddl/pms-fk.sql

-- Verify the original PMS application objects.
DECLARE n NUMBER;
BEGIN
  SELECT COUNT(*) INTO n FROM user_tables;
  IF n <> 24 THEN RAISE_APPLICATION_ERROR(-20005, 'Expected 24 PMS tables.'); END IF;
  SELECT COUNT(*) INTO n FROM user_tab_columns;
  IF n <> 321 THEN RAISE_APPLICATION_ERROR(-20006, 'Expected 321 PMS columns.'); END IF;
  SELECT COUNT(*) INTO n FROM user_constraints WHERE constraint_type = 'P';
  IF n <> 23 THEN RAISE_APPLICATION_ERROR(-20007, 'Expected 23 primary keys.'); END IF;
  SELECT COUNT(*) INTO n FROM user_constraints WHERE constraint_type = 'R';
  IF n <> 12 THEN RAISE_APPLICATION_ERROR(-20008, 'Expected 12 foreign keys.'); END IF;
  SELECT COUNT(*) INTO n FROM user_constraints WHERE constraint_type = 'U';
  IF n <> 4 THEN RAISE_APPLICATION_ERROR(-20009, 'Expected four direct unique constraints.'); END IF;
  SELECT COUNT(*) INTO n FROM user_indexes WHERE index_name IN ('uk_apol','uk_apolh','uk_partcnt_idcnt','uk_partcnt_ideml','uk_devdtl_make_model_approval_status','uk_fcdtl_make_model_approval_status') AND uniqueness = 'UNIQUE';
  IF n <> 6 THEN RAISE_APPLICATION_ERROR(-20010, 'Expected six Oracle conditional unique indexes.'); END IF;
END;
/
