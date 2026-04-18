-- Testando a trigger (cancelar uma consulta)
UPDATE consultas SET status = 'CANCELADA' WHERE id = 7;

-- Verificar o log gerado
SELECT * FROM log_consultas;
