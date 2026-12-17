\connect yugodb

CREATE EXTENSION IF NOT EXISTS postgis;
CREATE EXTENSION IF NOT EXISTS pgcrypto;
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

CREATE SCHEMA IF NOT EXISTS yugo_auth;
CREATE SCHEMA IF NOT EXISTS yugo_token;
CREATE SCHEMA IF NOT EXISTS yugo_wallet;
CREATE SCHEMA IF NOT EXISTS yugo_trip;
CREATE SCHEMA IF NOT EXISTS yugo_route;
CREATE SCHEMA IF NOT EXISTS yugo_routing;
CREATE SCHEMA IF NOT EXISTS yugo_tracking;

CREATE OR REPLACE FUNCTION yugo_upsert_role(role_name text, role_password text)
RETURNS void AS $$
BEGIN
  IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = role_name) THEN
    EXECUTE format('ALTER ROLE %I WITH LOGIN PASSWORD %L', role_name, role_password);
  ELSE
    EXECUTE format('CREATE ROLE %I LOGIN PASSWORD %L', role_name, role_password);
  END IF;
END
$$ LANGUAGE plpgsql;

SELECT yugo_upsert_role(:'auth_db_username', :'auth_db_password');
SELECT yugo_upsert_role(:'token_db_username', :'token_db_password');
SELECT yugo_upsert_role(:'wallet_db_username', :'wallet_db_password');
SELECT yugo_upsert_role(:'trip_db_username', :'trip_db_password');
SELECT yugo_upsert_role(:'route_db_username', :'route_db_password');
SELECT yugo_upsert_role(:'routing_db_username', :'routing_db_password');
SELECT yugo_upsert_role(:'tracking_db_username', :'tracking_db_password');

DROP FUNCTION yugo_upsert_role(text, text);

GRANT CONNECT ON DATABASE yugodb TO :"auth_db_username";
GRANT CONNECT ON DATABASE yugodb TO :"token_db_username";
GRANT CONNECT ON DATABASE yugodb TO :"wallet_db_username";
GRANT CONNECT ON DATABASE yugodb TO :"trip_db_username";
GRANT CONNECT ON DATABASE yugodb TO :"route_db_username";
GRANT CONNECT ON DATABASE yugodb TO :"routing_db_username";
GRANT CONNECT ON DATABASE yugodb TO :"tracking_db_username";

ALTER SCHEMA yugo_auth OWNER TO :"auth_db_username";
ALTER SCHEMA yugo_token OWNER TO :"token_db_username";
ALTER SCHEMA yugo_wallet OWNER TO :"wallet_db_username";
ALTER SCHEMA yugo_trip OWNER TO :"trip_db_username";
ALTER SCHEMA yugo_route OWNER TO :"route_db_username";
ALTER SCHEMA yugo_routing OWNER TO :"routing_db_username";
ALTER SCHEMA yugo_tracking OWNER TO :"tracking_db_username";

GRANT USAGE, CREATE ON SCHEMA yugo_auth TO :"auth_db_username";
GRANT USAGE, CREATE ON SCHEMA yugo_token TO :"token_db_username";
GRANT USAGE, CREATE ON SCHEMA yugo_wallet TO :"wallet_db_username";
GRANT USAGE, CREATE ON SCHEMA yugo_trip TO :"trip_db_username";
GRANT USAGE, CREATE ON SCHEMA yugo_route TO :"route_db_username";
GRANT USAGE, CREATE ON SCHEMA yugo_routing TO :"routing_db_username";
GRANT USAGE, CREATE ON SCHEMA yugo_tracking TO :"tracking_db_username";

ALTER ROLE :"auth_db_username" SET search_path = yugo_auth, public;
ALTER ROLE :"token_db_username" SET search_path = yugo_token, public;
ALTER ROLE :"wallet_db_username" SET search_path = yugo_wallet, public;
ALTER ROLE :"trip_db_username" SET search_path = yugo_trip, public;
ALTER ROLE :"route_db_username" SET search_path = yugo_route, public;
ALTER ROLE :"routing_db_username" SET search_path = yugo_routing, public;
ALTER ROLE :"tracking_db_username" SET search_path = yugo_tracking, public;

ALTER DEFAULT PRIVILEGES IN SCHEMA yugo_auth GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO :"auth_db_username";
ALTER DEFAULT PRIVILEGES IN SCHEMA yugo_auth GRANT USAGE, SELECT, UPDATE ON SEQUENCES TO :"auth_db_username";

ALTER DEFAULT PRIVILEGES IN SCHEMA yugo_token GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO :"token_db_username";
ALTER DEFAULT PRIVILEGES IN SCHEMA yugo_token GRANT USAGE, SELECT, UPDATE ON SEQUENCES TO :"token_db_username";

ALTER DEFAULT PRIVILEGES IN SCHEMA yugo_wallet GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO :"wallet_db_username";
ALTER DEFAULT PRIVILEGES IN SCHEMA yugo_wallet GRANT USAGE, SELECT, UPDATE ON SEQUENCES TO :"wallet_db_username";

ALTER DEFAULT PRIVILEGES IN SCHEMA yugo_trip GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO :"trip_db_username";
ALTER DEFAULT PRIVILEGES IN SCHEMA yugo_trip GRANT USAGE, SELECT, UPDATE ON SEQUENCES TO :"trip_db_username";

ALTER DEFAULT PRIVILEGES IN SCHEMA yugo_route GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO :"route_db_username";
ALTER DEFAULT PRIVILEGES IN SCHEMA yugo_route GRANT USAGE, SELECT, UPDATE ON SEQUENCES TO :"route_db_username";

ALTER DEFAULT PRIVILEGES IN SCHEMA yugo_routing GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO :"routing_db_username";
ALTER DEFAULT PRIVILEGES IN SCHEMA yugo_routing GRANT USAGE, SELECT, UPDATE ON SEQUENCES TO :"routing_db_username";

ALTER DEFAULT PRIVILEGES IN SCHEMA yugo_tracking GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO :"tracking_db_username";
ALTER DEFAULT PRIVILEGES IN SCHEMA yugo_tracking GRANT USAGE, SELECT, UPDATE ON SEQUENCES TO :"tracking_db_username";
