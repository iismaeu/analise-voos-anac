-- =============================================
-- TAXA DE CANCELAMENTO POR EMPRESA
-- Pergunta: Quais empresas cancelam mais
-- proporcionalmente?
-- Resultado: DWI lidera com 71.9% em 295 voos
-- =============================================

SELECT
    empresa_sigla,
    COUNT(*) AS total_voos,
    SUM(CASE WHEN situacao = 'CANCELADO' THEN 1 ELSE 0 END) AS cancelamentos,
    ROUND(
        SUM(CASE WHEN situacao = 'CANCELADO' THEN 1.0 ELSE 0 END)
        / COUNT(*) * 100
    , 1) AS taxa_cancelamento_pct
FROM voos_limpos
GROUP BY empresa_sigla
HAVING total_voos > 50
ORDER BY taxa_cancelamento_pct DESC;