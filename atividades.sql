select
f.salario,
c.nome AS cargo,
e.titulo AS equipe
FROM funcionario f
INNER JOIN cargo c
ON f.id_cargo = c.id
INNER JOIN equipe e
	ON f.id_equipe = e.id
    ORDER BY f.salario DESC
    limit 5;
    
    select
    c.nome AS cargo,
    AVG(f.salario) AS media_salarial
    FROM funcionario f
    INNER JOIN cargo c
    ON f.id_cargo = c.id
    GROUP BY c.nome
    ORDER BY media_salarial DESC;
    
    select
    e.id,
    e.titulo
    FROM equipe e
    LEFT JOIN funcionario f
		on e.id = f.id_equipe
        WHERE f.id IS NULL;
        
       SELECT 
    f.id,
    f.salario
FROM funcionario f
LEFT JOIN equipe e
    ON f.id_equipe = e.id
WHERE e.id IS NULL;

SELECT
    e.titulo AS equipe,
    AVG(f.salario) AS media_salarial
FROM funcionario f
JOIN equipe e
    ON f.id_equipe = e.id
GROUP BY e.titulo
ORDER BY media_salarial DESC;