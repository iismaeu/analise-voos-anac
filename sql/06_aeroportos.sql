-- =============================================
-- AEROPORTOS COM MAIS PROBLEMAS OPERACIONAIS
-- Pergunta: Quais aeroportos concentram mais
-- cancelamentos?
-- Resultado: MDPC lidera com 66% de
-- cancelamento em 147 voos
-- =============================================

SELECT
    origem AS aeroporto,
    COUNT(*) AS total_voos,
    SUM(CASE WHEN situacao = 'CANCELADO' THEN 1 ELSE 0 END) AS cancelamentos,
    ROUND(
        SUM(CASE WHEN situacao = 'CANCELADO' THEN 1.0 ELSE 0 END)
        / COUNT(*) * 100
    , 1) AS taxa_cancelamento_pct
FROM voos_limpos
GROUP BY aeroporto
HAVING total_voos > 100
ORDER BY taxa_cancelamento_pct DESC
LIMIT 15;