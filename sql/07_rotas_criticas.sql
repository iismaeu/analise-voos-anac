-- =============================================
-- TOP 10 ROTAS COM PIOR DESEMPENHO
-- Pergunta: Quais rotas apresentam comportamento
-- operacional pior que a média?
-- Resultado: 7 rotas com 100% de cancelamento
-- incluindo rotas internacionais SAEZ, LEMD, SPJC
-- =============================================

SELECT
    origem || ' → ' || destino AS rota,
    COUNT(*) AS total_voos,
    SUM(CASE WHEN situacao = 'CANCELADO' THEN 1 ELSE 0 END) AS cancelamentos,
    ROUND(
        SUM(CASE WHEN situacao = 'CANCELADO' THEN 1.0 ELSE 0 END)
        / COUNT(*) * 100
    , 1) AS taxa_cancelamento_pct
FROM voos_limpos
GROUP BY rota
HAVING total_voos > 20
ORDER BY taxa_cancelamento_pct DESC
LIMIT 10;