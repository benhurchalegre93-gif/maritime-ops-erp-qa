INSERT INTO embarcacoes VALUES
(1, 'Rebocador Guanabara', 'IMO9100001', 'Rebocador Portuário', 'Ativo'),
(2, 'Apoio Niterói', 'IMO9100002', 'Lancha de Apoio', 'Em Manutenção');

INSERT INTO operacoes_atracacao VALUES
(1, 1, 'Porto do Rio', '2026-12-01 08:00:00', NULL),
(2, 2, 'Niterói - Ponta da Areia', '2026-12-10 14:00:00', '2026-12-12 10:00:00');

INSERT INTO chamados_ti VALUES
(1, 1, 'Escala/Faturamento', 'Alta', 'Aberto', '2026-12-18 09:00:00', NULL),
(2, 2, 'Estoque/Peças', 'Média', 'Fechado', '2026-12-10 11:00:00', '2026-12-11 16:30:00');
