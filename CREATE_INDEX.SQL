-- ==========================================
-- ÍNDICE
-- ==========================================

-- Consultas frequentemente filtradas por data e status
CREATE INDEX idx_consultas_data   ON consultas(data_consulta);
CREATE INDEX idx_consultas_status ON consultas(status);
CREATE INDEX idx_consultas_medico ON consultas(medico_id);