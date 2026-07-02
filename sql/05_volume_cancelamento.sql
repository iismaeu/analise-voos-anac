-- =============================================
-- VOLUME DE OPERAÇÕES VS CANCELAMENTOS
-- Pergunta: Existe relação entre volume de
-- operações e cancelamentos?
-- Resultado: TAM tem maior volume (23.731 voos)
-- e apenas 1.6% de cancelamento — volume alto
-- não significa mais cancelamento
-- =============================================

SELECT
    empresa_sigla,
    COUNT(*) AS volume_total,
    SUM(CASE WHEN situacao = 'CANCELADO' THEN 1 ELSE 0 END) AS cancelamentos,
    ROUND(
        SUM(CASE WHEN situacao = 'CANCELADO' THEN 1.0 ELSE 0 END)
        / COUNT(*) * 100
    , 1) AS taxa_cancelamento_pct
FROM voos_limpos
GROUP BY empresa_sigla
HAVING volume_total > 50
ORDER BY volume_total DESC;