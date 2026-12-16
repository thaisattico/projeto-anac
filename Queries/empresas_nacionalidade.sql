--Contagem de empresas aéreas brasileiras e estrangeiras.

SELECT
(SELECT COUNT(*)
FROM empresas
WHERE nacionalidade = 'BRASILEIRA') AS empresas_brasileiras,
(SELECT COUNT(*)
FROM empresas
WHERE nacionalidade = 'ESTRANGEIRA') AS empresas_estrangeiras
