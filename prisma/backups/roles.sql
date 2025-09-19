
\restrict 4K1h5P0eWtYQ6hRhnqfXtIUVjCivcWrk71IK95Iw30EbfYmJSPv7yvSnk7mYu43

SET default_transaction_read_only = off;

SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;

ALTER ROLE "anon" SET "statement_timeout" TO '3s';

ALTER ROLE "authenticated" SET "statement_timeout" TO '8s';

ALTER ROLE "authenticator" SET "statement_timeout" TO '8s';

\unrestrict 4K1h5P0eWtYQ6hRhnqfXtIUVjCivcWrk71IK95Iw30EbfYmJSPv7yvSnk7mYu43

RESET ALL;
