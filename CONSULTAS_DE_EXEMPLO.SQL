-- ==========================================
-- CONSULTAS SQL
-- ==========================================

-- Consulta 1: SELECT com WHERE
-- Listar todas as consultas agendadas
SELECT c.id, p.nome AS paciente, m.nome AS medico, c.data_consulta, c.valor
FROM consultas c
INNER JOIN pacientes p ON p.id = c.paciente_id
INNER JOIN medicos   m ON m.id = c.medico_id
WHERE c.status = 'AGENDADA'
ORDER BY c.data_consulta;

-- Consulta 2: JOIN entre tabelas
-- Listar o histórico completo de consultas com paciente e médico
SELECT
    c.id,
    p.nome        AS paciente,
    m.nome        AS medico,
    m.especialidade,
    c.data_consulta,
    c.valor,
    c.status
FROM consultas c
INNER JOIN pacientes p ON p.id = c.paciente_id
INNER JOIN medicos   m ON m.id = c.medico_id
ORDER BY c.data_consulta DESC;

-- Consulta 3: COUNT e GROUP BY
-- Quantidade de consultas por médico
SELECT
    m.nome AS medico,
    m.especialidade,
    COUNT(c.id) AS total_consultas
FROM medicos m
LEFT JOIN consultas c ON c.medico_id = m.id
GROUP BY m.id, m.nome, m.especialidade
ORDER BY total_consultas DESC;

-- Consulta 4: SUM e AVG por médico
-- Total arrecadado e ticket médio por médico (apenas consultas realizadas)
SELECT
    m.nome          AS medico,
    m.especialidade,
    COUNT(c.id)     AS total_consultas,
    SUM(c.valor)    AS total_arrecadado,
    ROUND(AVG(c.valor), 2) AS ticket_medio
FROM medicos m
INNER JOIN consultas c ON c.medico_id = m.id
WHERE c.status = 'REALIZADA'
GROUP BY m.id, m.nome, m.especialidade
ORDER BY total_arrecadado DESC;

-- Consulta 5: ORDER BY com filtro de data
-- Consultas realizadas no primeiro trimestre de 2025
SELECT
    p.nome        AS paciente,
    m.nome        AS medico,
    c.data_consulta,
    c.valor,
    c.status
FROM consultas c
INNER JOIN pacientes p ON p.id = c.paciente_id
INNER JOIN medicos   m ON m.id = c.medico_id
WHERE c.data_consulta BETWEEN '2025-01-01' AND '2025-03-31'
ORDER BY c.data_consulta;
