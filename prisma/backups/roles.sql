
\restrict gGKXFmE2O7ne1O9nMZlLeTXaR91PltorqeFMPDBITtxWxo4CfChbaKX3rcYPK8j

SET default_transaction_read_only = off;

SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;

ALTER ROLE "anon" SET "statement_timeout" TO '3s';

ALTER ROLE "authenticated" SET "statement_timeout" TO '8s';

ALTER ROLE "authenticator" SET "statement_timeout" TO '8s';

\unrestrict gGKXFmE2O7ne1O9nMZlLeTXaR91PltorqeFMPDBITtxWxo4CfChbaKX3rcYPK8j

RESET ALL;
