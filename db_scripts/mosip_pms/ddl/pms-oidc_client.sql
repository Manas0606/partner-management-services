-- This Source Code Form is subject to the terms of the Mozilla Public
-- License, v. 2.0. If a copy of the MPL was not distributed with this
-- file, You can obtain one at https://mozilla.org/MPL/2.0/.
-- -------------------------------------------------------------------------------------------------
-- Database Name: mosip_pms
-- Table Name : oidc_client
-- Purpose    : oicd client: Table to store all registered OIDC client details.
--           
-- Create By   	: Nagarjuna K
-- Created Date	: Sep-2022
-- 
-- Modified Date        Modified By         Comments / Remarks
-- ------------------------------------------------------------------------------------------
-- ------------------------------------------------------------------------------------------

-- object: oidc_client.oidc_client | type: TABLE --
-- DROP TABLE IF EXISTS oidc_client.oidc_client CASCADE;
-- Oracle cannot enforce UNIQUE on a CLOB. Keep public_key indexable within 4000 bytes.
CREATE TABLE "pms"."oidc_client"(
	"id" VARCHAR2(100 CHAR) NOT NULL,
	"name" VARCHAR2(256 CHAR) NOT NULL,
	"rp_id" VARCHAR2(100 CHAR) NOT NULL,
	"policy_id" VARCHAR2(50 CHAR) NOT NULL,
	"logo_uri" VARCHAR2(2048 CHAR) NOT NULL,
	"redirect_uris" CLOB NOT NULL,
	"claims" CLOB NOT NULL,
	"acr_values" CLOB NOT NULL,
	"public_key" VARCHAR2(4000 BYTE) NOT NULL,
	"grant_types" VARCHAR2(256 CHAR) NOT NULL,
	"auth_methods" VARCHAR2(256 CHAR) NOT NULL,
	"status" VARCHAR2(20 CHAR) NOT NULL,
	"cr_by" VARCHAR2(256 CHAR) NOT NULL,
	"cr_dtimes" TIMESTAMP(6) NOT NULL,
	"upd_by" VARCHAR2(256 CHAR),
	"upd_dtimes" TIMESTAMP(6),
	"is_deleted" BOOLEAN DEFAULT FALSE,
	"del_dtimes" TIMESTAMP(6),
	CONSTRAINT "pk_oidc_client" PRIMARY KEY ("id"),
	CONSTRAINT "uq_oidc_client_public_key" UNIQUE ("public_key")
);
-- ddl-end --
COMMENT ON TABLE "pms"."oidc_client" IS 'Client ID: Unique id assigned to registered OIDC client.';
-- ddl-end --
COMMENT ON COLUMN "pms"."oidc_client"."name" IS 'Client Name: Registered name of OIDC client.';
-- ddl-end --
COMMENT ON COLUMN "pms"."oidc_client"."logo_uri" IS 'Client Logo URL: Client logo to be displayed on IDP UI.';
-- ddl-end --
COMMENT ON COLUMN "pms"."oidc_client"."redirect_uris" IS 'Recirect URLS: Comma separated list of client redirect URLs.';
-- ddl-end --
COMMENT ON COLUMN "pms"."oidc_client"."rp_id" IS 'Relaying Party Id: Id of the partner id who has created this OIDC client.';
-- ddl-end --
COMMENT ON COLUMN "pms"."oidc_client"."policy_id" IS 'Policy Id: Id of the policy ';
-- ddl-end --
COMMENT ON COLUMN "pms"."oidc_client"."status" IS 'Client status: Allowed values - ACTIVE / INACTIVE.';
-- ddl-end --
COMMENT ON COLUMN "pms"."oidc_client"."public_key" IS 'Public key: JWK data.';
-- ddl-end --
COMMENT ON COLUMN "pms"."oidc_client"."grant_types" IS 'Grant Types: Allowed grant types for the client.';
-- ddl-end --
COMMENT ON COLUMN "pms"."oidc_client"."auth_methods" IS 'Client Auth methods: Allowed token endpoint authentication methods.';
-- ddl-end --
COMMENT ON COLUMN "pms"."oidc_client"."claims" IS 'Requested Claims: claims json as per policy defined for relaying party.';
-- ddl-end --
COMMENT ON COLUMN "pms"."oidc_client"."acr_values" IS 'Allowed Authentication context References(acr) json';
-- ddl-end --
