--Contagem da porcentagem de voos realizados por empresas aéreas brasileiras e estrangeiras.
--A query recalcula os resultados a cada execução com base nos dados do banco.
--Como a base de 2024 não recebe atualizações, os resultados permanecem os mesmos.

SELECT
ROUND(
    (SELECT COUNT(e.nacionalidade)
FROM empresas e
JOIN voos v ON e.id_empresa = v.id_empresa
WHERE nacionalidade = 'BRASILEIRA' ) * 100.0 / (SELECT COUNT(*)
FROM voos) , 2) AS porcentagem_brasileira,
ROUND(
    (SELECT COUNT(e.nacionalidade)
FROM empresas e
JOIN voos v ON e.id_empresa = v.id_empresa
WHERE nacionalidade = 'ESTRANGEIRA') * 100.0 / (SELECT COUNT(*)
FROM voos) , 2) AS porcentagem_estrangeira;

