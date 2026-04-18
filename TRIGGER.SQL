-- ==========================================
-- TRIGGER
-- ==========================================

-- Função: registrar log ao cancelar ou excluir uma consulta
CREATE OR REPLACE FUNCTION fn_log_consulta()
RETURNS TRIGGER AS $$
BEGIN
    IF TG_OP = 'DELETE' THEN
        INSERT INTO log_consultas (consulta_id, acao, detalhes)
        VALUES (
            OLD.id,
            'EXCLUIDA',
            'Consulta do paciente ID ' || OLD.paciente_id ||
            ' com médico ID ' || OLD.medico_id ||
            ' em ' || OLD.data_consulta || ' foi excluída.'
        );
        RETURN OLD;
    END IF;

    IF TG_OP = 'UPDATE' AND NEW.status = 'CANCELADA' AND OLD.status != 'CANCELADA' THEN
        INSERT INTO log_consultas (consulta_id, acao, detalhes)
        VALUES (
            NEW.id,
            'CANCELADA',
            'Consulta do paciente ID ' || NEW.paciente_id ||
            ' com médico ID ' || NEW.medico_id ||
            ' em ' || NEW.data_consulta || ' foi cancelada.'
        );
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Associar a função à tabela consultas
CREATE TRIGGER trg_log_consulta
AFTER UPDATE OR DELETE ON consultas
FOR EACH ROW
EXECUTE FUNCTION fn_log_consulta();
