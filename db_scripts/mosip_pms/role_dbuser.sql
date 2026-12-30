-- Run as SYSTEM in the target PDB (Oracle users own schemas).
SET DEFINE ON
SET VERIFY OFF
WHENEVER SQLERROR EXIT FAILURE ROLLBACK
DECLARE
  existing_user NUMBER;
BEGIN
  IF SYS_CONTEXT('USERENV','CON_NAME') = 'CDB$ROOT'
      OR SYS_CONTEXT('USERENV','SESSION_USER') <> 'SYSTEM' THEN
    RAISE_APPLICATION_ERROR(-20001,'Connect as SYSTEM in the target PDB.');
  END IF;
  SELECT COUNT(*) INTO existing_user FROM all_users WHERE UPPER(username) = 'PMSUSER';
  IF existing_user <> 0 THEN
    RAISE_APPLICATION_ERROR(-20002,'User pmsuser already exists; no user dropped or recreated.');
  END IF;
END;
/
ACCEPT app_password CHAR PROMPT 'Enter password for pmsuser: ' HIDE
CREATE USER "pmsuser" IDENTIFIED BY "&app_password" DEFAULT TABLESPACE USERS TEMPORARY TABLESPACE TEMP;
UNDEFINE app_password
GRANT CREATE SESSION TO "pmsuser";
