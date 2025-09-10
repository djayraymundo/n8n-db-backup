
\restrict glRToj9CsA3kWdw5Hi7yNNnW3bf41ifYFYh5XXHHNZgLrwzOcApCf9XiqIaQ4bG

SET default_transaction_read_only = off;

SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;

ALTER ROLE "anon" SET "statement_timeout" TO '3s';

ALTER ROLE "authenticated" SET "statement_timeout" TO '8s';

ALTER ROLE "authenticator" SET "statement_timeout" TO '8s';

\unrestrict glRToj9CsA3kWdw5Hi7yNNnW3bf41ifYFYh5XXHHNZgLrwzOcApCf9XiqIaQ4bG

RESET ALL;
