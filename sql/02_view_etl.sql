-- =============================================
-- ETL — CRIAÇÃO DA VIEW DE DADOS LIMPOS
-- Objetivo: Padronizar nomes das colunas
-- e filtrar registros sem empresa identificada
-- =============================================

CREATE VIEW IF NOT EXISTS voos_limpos AS
SELECT
    "ICAO Empresa Aérea"    AS empresa_sigla,
    "Número Voo"            AS numero_voo,
    "ICAO Aeródromo Origem" AS origem,
    "ICAO Aeródromo Destino" AS destino,
    "Partida Prevista"      AS partida_prevista,
    "Chegada Prevista"      AS chegada_prevista,
    "Situação Voo"          AS situacao
FROM voos
WHERE "ICAO Empresa Aérea" IS NOT NULL;

-- Confirmar criação da VIEW
SELECT * FROM voos_limpos LIMIT 5;