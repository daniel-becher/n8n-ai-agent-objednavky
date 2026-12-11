-- Uživatel databáze jen pro AI agenta: smí pouze číst tabulku objednavky.
-- Spouští se jednou jako vlastník databází (v Dockeru: psql -U n8n).
-- Heslo vygenerovat, např.: openssl rand -hex 24

CREATE ROLE agent_cteni LOGIN PASSWORD 'ZMEN_ME';

-- Každá transakce jen pro čtení, jeden dotaz nejdéle 10 s
ALTER ROLE agent_cteni SET default_transaction_read_only = on;
ALTER ROLE agent_cteni SET statement_timeout = '10s';

-- Do ostatních databází (např. interní DB n8n s credentials) se nepřipojí
REVOKE CONNECT ON DATABASE n8n FROM PUBLIC;

-- Jen SELECT na tabulku objednavky (spustit v databázi objednavky)
GRANT CONNECT ON DATABASE objednavky TO agent_cteni;
GRANT USAGE ON SCHEMA public TO agent_cteni;
GRANT SELECT ON objednavky TO agent_cteni;
