-- =============================================
-- QUERIES DE RECONHECIMENTO DO DATASET
-- Objetivo: Entender a estrutura dos dados
-- antes de qualquer análise
-- =============================================

-- Query 1: Total de registros na tabela
SELECT COUNT(*) AS total_registros FROM voos;

-- Query 2: Valores distintos na coluna situação
SELECT DISTINCT "Situação Voo" FROM voos;

-- Query 3: Empresas aéreas presentes no arquivo
SELECT DISTINCT
    "ICAO Empresa Aérea" AS sigla
FROM voos
ORDER BY sigla;

-- Query 4: Verificar valores nulos na situação
SELECT COUNT(*) AS nulos
FROM voos
WHERE "Situação Voo" IS NULL;

-- Resultados encontrados:
-- Total de registros: 80.384
-- Situações distintas: REALIZADO, CANCELADO
-- Empresas distintas: 82
-- Nulos: 0