
\restrict ptK9U72G2B3SpETBuIsowg1RHD5LtcLZE3X1eqSJwkornIKYK7Xn0iFqkSzdj6P

SET default_transaction_read_only = off;

SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;

ALTER ROLE "anon" SET "statement_timeout" TO '3s';

ALTER ROLE "authenticated" SET "statement_timeout" TO '8s';

ALTER ROLE "authenticator" SET "statement_timeout" TO '8s';

\unrestrict ptK9U72G2B3SpETBuIsowg1RHD5LtcLZE3X1eqSJwkornIKYK7Xn0iFqkSzdj6P

RESET ALL;
