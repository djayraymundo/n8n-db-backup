
\restrict ysfsrzHy7U3U5np0zhNTNafYMZxh5h2NKU46wrCi7uc27cVYpVad9kUxulv3eoS

SET default_transaction_read_only = off;

SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;

ALTER ROLE "anon" SET "statement_timeout" TO '3s';

ALTER ROLE "authenticated" SET "statement_timeout" TO '8s';

ALTER ROLE "authenticator" SET "statement_timeout" TO '8s';

\unrestrict ysfsrzHy7U3U5np0zhNTNafYMZxh5h2NKU46wrCi7uc27cVYpVad9kUxulv3eoS

RESET ALL;
