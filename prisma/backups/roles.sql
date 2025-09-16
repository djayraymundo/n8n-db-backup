
\restrict NWt5cRel1vzCLImsRQ0847fG2yPtfEI3U9DYGaFBbJ1ebufhvEBPmXIoEw3d8qh

SET default_transaction_read_only = off;

SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;

ALTER ROLE "anon" SET "statement_timeout" TO '3s';

ALTER ROLE "authenticated" SET "statement_timeout" TO '8s';

ALTER ROLE "authenticator" SET "statement_timeout" TO '8s';

\unrestrict NWt5cRel1vzCLImsRQ0847fG2yPtfEI3U9DYGaFBbJ1ebufhvEBPmXIoEw3d8qh

RESET ALL;
