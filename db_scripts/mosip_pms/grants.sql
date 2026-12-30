SET DEFINE OFF
WHENEVER SQLERROR EXIT FAILURE ROLLBACK
-- Run as the schema owner after ddl.sql.
BEGIN
  IF SYS_CONTEXT('USERENV','SESSION_USER') <> 'pms' THEN
    RAISE_APPLICATION_ERROR(-20001,'Connect as pms.');
  END IF;
END;
/
-- Oracle 26ai schema privileges cover current and future tables in pms.
GRANT SELECT ANY TABLE, INSERT ANY TABLE, UPDATE ANY TABLE, DELETE ANY TABLE
    ON SCHEMA "pms" TO "pmsuser";

-- REFERENCES is an object privilege; apply it to all existing application tables.
BEGIN
  FOR t IN (
    SELECT table_name
    FROM user_tables
    WHERE nested = 'NO'
      AND secondary = 'N'
    ORDER BY table_name
  ) LOOP
    EXECUTE IMMEDIATE 'GRANT REFERENCES ON "pms".'
      || DBMS_ASSERT.ENQUOTE_NAME(t.table_name, FALSE)
      || ' TO "pmsuser"';
  END LOOP;
END;
/

