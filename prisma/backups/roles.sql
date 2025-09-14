
\restrict cZO3vv26dzJPuLRi6rAV6v2E9LX3eSPUur0FiA8eazq6QrD2M0KDdtycOZ8Zcx4

SET default_transaction_read_only = off;

SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;

ALTER ROLE "anon" SET "statement_timeout" TO '3s';

ALTER ROLE "authenticated" SET "statement_timeout" TO '8s';

ALTER ROLE "authenticator" SET "statement_timeout" TO '8s';

\unrestrict cZO3vv26dzJPuLRi6rAV6v2E9LX3eSPUur0FiA8eazq6QrD2M0KDdtycOZ8Zcx4

RESET ALL;
