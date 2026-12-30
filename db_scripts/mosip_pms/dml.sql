-- Oracle SQL*Loader configuration for the PostgreSQL PMS CSVs.
-- Run through deploy.sh in a temporary working directory.
-- No seed values are embedded here. This script creates transient control files
-- and an ordered manifest for the native loader.
WHENEVER OSERROR EXIT FAILURE ROLLBACK
WHENEVER SQLERROR EXIT FAILURE ROLLBACK
SET DEFINE OFF
SET ECHO OFF
SET VERIFY OFF
SET FEEDBACK OFF
SET HEADING OFF
SET PAGESIZE 0
SET LINESIZE 32767
SET TRIMSPOOL ON
SET TAB OFF
SET SERVEROUTPUT ON SIZE UNLIMITED FORMAT WRAPPED

SET TERMOUT OFF
SPOOL seed_controls.sql REPLACE
DECLARE
  n NUMBER;
  TYPE manifest_type IS TABLE OF VARCHAR2(4000) INDEX BY PLS_INTEGER;
  manifest manifest_type;
  PROCEDURE seed(p_table VARCHAR2, p_columns VARCHAR2) IS
    columns_list VARCHAR2(4000) := LOWER(p_columns);
    seed_column VARCHAR2(128);
    field VARCHAR2(4000);
    bind_name VARCHAR2(140);
    target_type VARCHAR2(128);
    field_bytes PLS_INTEGER;
    date_value VARCHAR2(300);
    pos PLS_INTEGER := 1;
    comma_pos PLS_INTEGER;
    use_deleted_default BOOLEAN := INSTR(',' || LOWER(p_columns) || ',', ',is_deleted,') = 0
      AND p_table <> 'partner_policy_request';
    PROCEDURE line(p_text VARCHAR2) IS
    BEGIN
      DBMS_OUTPUT.PUT_LINE('PROMPT ' || p_text);
    END;
  BEGIN
    -- All seed tables must be empty before SQL*Loader runs.
    EXECUTE IMMEDIATE 'SELECT COUNT(*) FROM "pms"."' || p_table ||
                      '" WHERE ROWNUM = 1' INTO n;
    IF n <> 0 THEN
      RAISE_APPLICATION_ERROR(-20003, 'Seed table not empty: ' || p_table);
    END IF;

    DBMS_OUTPUT.PUT_LINE('SPOOL seed_' || p_table || '.ctl REPLACE');
    -- Conventional bulk loading retains constraints, indexes and triggers.
    line('OPTIONS (ROWS=5000, BINDSIZE=8388608, READSIZE=8388608, SKIP=1, ERRORS=0, DIRECT=FALSE, SILENT=(HEADER,FEEDBACK))');
    line('LOAD DATA');
    line('CHARACTERSET AL32UTF8');
    line('INFILE ''dml/pms-' || p_table || '.csv''');
    line('INSERT');
    line('PRESERVE BLANKS');
    line('INTO TABLE "pms"."' || p_table || '"');
    line('FIELDS CSV WITH EMBEDDED');
    line('TRAILING NULLCOLS');
    line('(');
    LOOP
      comma_pos := INSTR(columns_list, ',', pos);
      IF comma_pos = 0 THEN
        seed_column := SUBSTR(columns_list, pos);
      ELSE
        seed_column := SUBSTR(columns_list, pos, comma_pos - pos);
      END IF;
      SELECT data_type, data_length INTO target_type, field_bytes
        FROM user_tab_columns
        WHERE table_name = p_table AND user_tab_columns.column_name = seed_column;
      -- The bind-array size depends on field widths, not just actual CSV size.
      IF target_type = 'BOOLEAN' THEN
        field_bytes := 16;
      ELSIF target_type LIKE 'TIMESTAMP%' THEN
        field_bytes := 64;
      ELSIF target_type = 'NUMBER' THEN
        field_bytes := 40;
      ELSIF target_type IN ('CLOB', 'BLOB') THEN
        -- Load text and the inline ASCII SBI hash bytes directly from the CSV.
        -- SQL*Loader does not support SQL expressions on LOB fields.
        field_bytes := 1048576;
      ELSIF target_type NOT IN ('VARCHAR2', 'CHAR') THEN
        RAISE_APPLICATION_ERROR(-20005, 'Unsupported seed field type: ' || target_type);
      END IF;
      field := '"' || seed_column || '" CHAR(' || TO_CHAR(field_bytes, 'FM9999990') || ')';
      bind_name := ':\"' || seed_column || '\"';
      IF target_type = 'BOOLEAN' THEN
        field := field || ' "TO_BOOLEAN(' || bind_name || ')"';
      ELSIF target_type LIKE 'TIMESTAMP%' THEN
        -- PMS exports now(), ISO timestamps (sometimes surrounded by single
        -- quotes), and month-first slash/hyphen dates.
        date_value := 'TRIM(CHR(39) FROM TRIM(' || bind_name || '))';
        field := field || ' "CASE WHEN ' || date_value || ' IS NULL THEN NULL' ||
          ' WHEN ' || date_value || ' = ''now()'' THEN LOCALTIMESTAMP(6)' ||
          ' WHEN SUBSTR(' || date_value || ',5,1) = ''-'' THEN' ||
          ' CASE WHEN INSTR(' || date_value || ',''.'') > 0 THEN TO_TIMESTAMP(' ||
          date_value || ',''YYYY-MM-DD HH24:MI:SS.FF'') ELSE TO_TIMESTAMP(' ||
          date_value || ',''YYYY-MM-DD HH24:MI:SS'') END' ||
          ' WHEN INSTR(' || date_value || ',''/'') > 0 THEN TO_TIMESTAMP(' ||
          date_value || ',''MM/DD/YYYY HH24:MI'')' ||
          ' ELSE TO_TIMESTAMP(' || date_value || ',''MM-DD-YYYY HH24:MI'') END"';
      ELSIF target_type = 'NUMBER' THEN
        field := field || ' "TO_NUMBER(' || bind_name || ')"';
      END IF;
      IF comma_pos <> 0 OR use_deleted_default THEN
        field := field || ',';
      END IF;
      line('  ' || field);
      EXIT WHEN comma_pos = 0;
      pos := comma_pos + 1;
    END LOOP;
    -- Preserve the DDL default just as COPY does for omitted columns.
    IF use_deleted_default THEN
      line('  "is_deleted" EXPRESSION "DEFAULT"');
    END IF;
    line(')');
    DBMS_OUTPUT.PUT_LINE('SPOOL OFF');
    manifest(manifest.COUNT + 1) := 'PROMPT ' || p_table || '|' || p_columns;
  END;
BEGIN
  IF SYS_CONTEXT('USERENV','SESSION_USER') <> 'pms'
     OR SYS_CONTEXT('USERENV','CON_NAME') = 'CDB$ROOT' THEN
    RAISE_APPLICATION_ERROR(-20001,'Connect as lowercase pms in the target PDB.');
  END IF;
  SELECT COUNT(*) INTO n FROM nls_database_parameters
    WHERE parameter = 'NLS_CHARACTERSET' AND value = 'AL32UTF8';
  IF n <> 1 THEN
    RAISE_APPLICATION_ERROR(-20002,'AL32UTF8 database character set required.');
  END IF;

  SELECT COUNT(*) INTO n FROM user_tables;
  IF n <> 24 THEN RAISE_APPLICATION_ERROR(-20006, 'Expected 24 PMS tables.'); END IF;

  -- Original PostgreSQL COPY order and source column lists.
  seed('partner_type', 'code,partner_description,is_active,cr_by,cr_dtimes,is_policy_required');
  seed('policy_group', 'id,name,descr,user_id,is_active,cr_by,cr_dtimes,upd_by,upd_dtimes');
  seed('auth_policy', 'id,policy_group_id,name,descr,policy_file_id,policy_type,version,policy_schema,valid_from_date,valid_to_date,is_active,cr_by,cr_dtimes,upd_by,upd_dtimes');
  seed('auth_policy_h', 'id,eff_dtimes,policy_group_id,name,descr,policy_file_id,policy_type,version,policy_schema,valid_from_date,valid_to_date,is_active,cr_by,cr_dtimes,upd_by,upd_dtimes');
  seed('partner', 'id,policy_group_id,name,address,contact_no,email_id,certificate_alias,user_id,partner_type_code,approval_status,is_active,cr_by,cr_dtimes,upd_by,upd_dtimes');
  seed('partner_h', 'id,eff_dtimes,policy_group_id,name,address,contact_no,email_id,certificate_alias,user_id,partner_type_code,approval_status,is_active,cr_by,cr_dtimes,upd_by,upd_dtimes');
  seed('partner_policy_request', 'id,part_id,policy_id,request_datetimes,request_detail,status_code,cr_by,cr_dtimes,upd_by,upd_dtimes');
  seed('partner_policy_bioextract', 'id,part_id,policy_id,attribute_name,extractor_provider,extractor_provider_version,biometric_modality,biometric_sub_types,cr_by,cr_dtimes,upd_by,upd_dtimes');
  seed('partner_policy', 'policy_api_key,label,part_id,policy_id,valid_from_datetime,valid_to_datetime,is_active,cr_by,cr_dtimes,upd_by,upd_dtimes');
  seed('partner_policy_credential_type', 'part_id,policy_id,credential_type,is_active,cr_by,cr_dtimes,upd_by,upd_dtimes,is_deleted,del_dtimes');
  seed('reg_device_type', 'code,name,descr,is_active,cr_by,cr_dtimes');
  seed('reg_device_sub_type', 'code,dtyp_code,name,descr,is_active,cr_by,cr_dtimes');
  seed('device_detail', 'id,dprovider_id,dtype_code,dstype_code,make,model,partner_org_name,approval_status,is_active,cr_by,cr_dtimes,upd_by,upd_dtimes');
  seed('secure_biometric_interface', 'id,sw_binary_hash,sw_version,sw_cr_dtimes,sw_expiry_dtimes,approval_status,is_active,cr_by,cr_dtimes,upd_by,upd_dtimes');
  seed('secure_biometric_interface_h', 'id,sw_binary_hash,sw_version,sw_cr_dtimes,sw_expiry_dtimes,approval_status,is_active,cr_by,cr_dtimes,upd_by,upd_dtimes,eff_dtimes');

  DBMS_OUTPUT.PUT_LINE('SPOOL seed_manifest.lst REPLACE');
  FOR i IN 1 .. manifest.COUNT LOOP
    DBMS_OUTPUT.PUT_LINE(manifest(i));
  END LOOP;
  DBMS_OUTPUT.PUT_LINE('SPOOL OFF');
END;
/
SPOOL OFF
SET TERMOUT OFF
@seed_controls.sql

-- Apply the three original PostgreSQL validity updates after all CSVs load.
-- Slash terminators avoid SQL*Plus PROMPT stripping trailing semicolons.
SPOOL seed_finish.sql REPLACE
PROMPT UPDATE "pms"."auth_policy"
PROMPT SET "valid_to_date" = "valid_from_date" + NUMTOYMINTERVAL(200, 'YEAR')
PROMPT WHERE "policy_group_id" LIKE 'mpolicygroup-default%' AND "id" LIKE 'mpolicy-default%'
PROMPT /
PROMPT UPDATE "pms"."auth_policy_h"
PROMPT SET "valid_to_date" = "valid_from_date" + NUMTOYMINTERVAL(200, 'YEAR')
PROMPT WHERE "policy_group_id" LIKE 'mpolicygroup-default%' AND "id" LIKE 'mpolicy-default%'
PROMPT /
PROMPT UPDATE "pms"."partner_policy"
PROMPT SET "valid_to_datetime" = "valid_from_datetime" + NUMTOYMINTERVAL(200, 'YEAR')
PROMPT WHERE "part_id" LIKE 'mpartner-default%' AND "policy_id" LIKE 'mpolicy-default%'
PROMPT /
SPOOL OFF
SET TERMOUT ON
SET FEEDBACK ON
SET HEADING ON
