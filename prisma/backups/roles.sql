
\restrict Qwrziqm9Z3k4dJNPPkDQCVWdNq5WkdPUBNjNVchQyJ6bTY9Paiz1K52USooFdaE

SET default_transaction_read_only = off;

SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;

ALTER ROLE "anon" SET "statement_timeout" TO '3s';

ALTER ROLE "authenticated" SET "statement_timeout" TO '8s';

ALTER ROLE "authenticator" SET "statement_timeout" TO '8s';

\unrestrict Qwrziqm9Z3k4dJNPPkDQCVWdNq5WkdPUBNjNVchQyJ6bTY9Paiz1K52USooFdaE

RESET ALL;
