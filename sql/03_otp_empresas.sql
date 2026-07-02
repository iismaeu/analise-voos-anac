-- =============================================
-- OTP% POR EMPRESA AÉREA
-- Pergunta: Qual companhia tem maior índice
-- de pontualidade?
-- Resultado: KLM lidera com 100% em 120 voos
-- =============================================

SELECT
    empresa_sigla,
    COUNT(*) AS total_voos,
    SUM(CASE WHEN situacao = 'REALIZADO' THEN 1 ELSE 0 END) AS realizados,
    ROUND(
        SUM(CASE WHEN situacao = 'REALIZADO' THEN 1.0 ELSE 0 END)
        / COUNT(*) * 100
    , 1) AS otp_pct
FROM voos_limpos
GROUP BY empresa_sigla
HAVING total_voos > 50
ORDER BY otp_pct DESC;