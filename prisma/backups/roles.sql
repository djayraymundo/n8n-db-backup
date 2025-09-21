
\restrict maL8Sin2aLaJk7YWRcVmuPuzNnMfJbmzEhoFW8ihOPaFqeH7XVCIwzmgteB7S3O

SET default_transaction_read_only = off;

SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;

ALTER ROLE "anon" SET "statement_timeout" TO '3s';

ALTER ROLE "authenticated" SET "statement_timeout" TO '8s';

ALTER ROLE "authenticator" SET "statement_timeout" TO '8s';

\unrestrict maL8Sin2aLaJk7YWRcVmuPuzNnMfJbmzEhoFW8ihOPaFqeH7XVCIwzmgteB7S3O

RESET ALL;
