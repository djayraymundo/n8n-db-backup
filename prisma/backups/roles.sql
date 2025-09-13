
\restrict P9ku6WCchB0HrgdYEi6Aq3FhMdtGD0ZIW4EAneL4CChB6JxhU6s1ImTpensOHc6

SET default_transaction_read_only = off;

SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;

ALTER ROLE "anon" SET "statement_timeout" TO '3s';

ALTER ROLE "authenticated" SET "statement_timeout" TO '8s';

ALTER ROLE "authenticator" SET "statement_timeout" TO '8s';

\unrestrict P9ku6WCchB0HrgdYEi6Aq3FhMdtGD0ZIW4EAneL4CChB6JxhU6s1ImTpensOHc6

RESET ALL;
