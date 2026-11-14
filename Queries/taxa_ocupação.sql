--Análise da taxa de ocupação (load factor) por empresa
--Load Factor = RPK / ASK

SELECT "EMPRESA (SIGLA)",
       ROUND(
           SUM(NULLIF(TRIM("RPK"), '')::numeric)
           / NULLIF(SUM(NULLIF(TRIM("ASK"), '')::numeric), 0)
           * 100,
           2
       ) AS load_factor
FROM voos_2024
GROUP BY "EMPRESA (SIGLA)"
ORDER BY load_factor DESC NULLS LAST
LIMIT 10;
