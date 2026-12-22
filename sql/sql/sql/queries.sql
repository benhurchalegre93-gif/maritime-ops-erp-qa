-- Embarcações sem saída registrada (possível parada prolongada)
SELECT e.nome, o.porto, o.data_chegada
FROM operacoes_atracacao o
JOIN embarcacoes e ON e.id = o.embarcacao_id
WHERE o.data_saida IS NULL;

-- Volume de chamados por módulo do ERP
SELECT modulo_erp, status, COUNT(*) AS total
FROM chamados_ti
GROUP BY modulo_erp, status
ORDER BY total DESC;
