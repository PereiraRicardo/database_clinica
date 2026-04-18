-- ==========================================
-- TRANSAÇÃO
-- ==========================================

-- Exemplo: agendar uma nova consulta com segurança
BEGIN;

    -- Inserir a consulta
    INSERT INTO consultas (medico_id, paciente_id, data_consulta, valor, status)
    VALUES (1, 3, '2025-05-10 09:00:00', 300.00, 'AGENDADA');

    -- Confirmar somente se tudo ocorreu bem
COMMIT;

-- Em caso de erro, desfazer tudo
-- ROLLBACK;