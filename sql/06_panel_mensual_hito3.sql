
WITH RECURSIVE calendario(mes) AS (
    SELECT '2010-01-01'
    UNION ALL
    SELECT date(mes, '+1 month')
    FROM calendario
    WHERE mes < date(?, 'start of month')),

mensual AS (
    SELECT id_serie, strftime('%Y-%m-01', fecha) AS mes, AVG(valor) AS valor
    FROM observaciones
    WHERE fecha <= ?
    GROUP BY id_serie, mes),

panel AS (
    SELECT c.mes, s.id_serie, s.nombre, m.valor
    FROM calendario AS c
    CROSS JOIN series AS s
    LEFT JOIN mensual AS m ON c.mes = m.mes AND s.id_serie = m.id_serie),

rezagos AS (
    SELECT mes, nombre, valor, LAG(valor, 12) OVER (PARTITION BY id_serie ORDER BY mes) AS valor_12m
    FROM panel)

SELECT mes, nombre, valor,
    CASE
        WHEN nombre IN (
            'IPC Estados Unidos (índice)',
            'IPC no transables (índice empalmado)',
            'IPC transables (índice empalmado)',
            'IPC sin alimentos y energía (SAE)',
            'Imacec (índice)',
            'Precio internacional del petróleo Brent',
            'Tipo de cambio observado (CLP/USD)')
        THEN 100.0 * (valor / NULLIF(valor_12m, 0) - 1)
        ELSE valor
    END AS valor_transformado
FROM rezagos
ORDER BY mes, nombre;
