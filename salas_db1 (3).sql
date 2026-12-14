-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 14-Dez-2026 às 10:56
-- Versão do servidor: 10.4.32-MariaDB
-- versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `salas_db1`
--

-- --------------------------------------------------------

--
-- Estrutura da tabela `alertas_reincidencia`
--

CREATE TABLE `alertas_reincidencia` (
  `id` int(11) NOT NULL,
  `sala_id` int(11) NOT NULL,
  `categoria_id` int(11) NOT NULL,
  `periodo_letivo` varchar(20) NOT NULL,
  `num_ocorrencias` int(11) NOT NULL,
  `criado_em` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `anexos`
--

CREATE TABLE `anexos` (
  `id` int(11) NOT NULL,
  `reporte_id` int(11) NOT NULL,
  `caminho_ficheiro` varchar(255) NOT NULL,
  `criado_em` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `anexos`
--

INSERT INTO `anexos` (`id`, `reporte_id`, `caminho_ficheiro`, `criado_em`) VALUES
(1, 5, 'uploads/5_154a45b97393f3a8.jpg', '2026-12-14 09:49:09');

-- --------------------------------------------------------

--
-- Estrutura da tabela `categorias_problema`
--

CREATE TABLE `categorias_problema` (
  `id` int(11) NOT NULL,
  `nome` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `categorias_problema`
--

INSERT INTO `categorias_problema` (`id`, `nome`) VALUES
(4, 'Cablagem'),
(1, 'Computador / Equipamento informático'),
(6, 'Mobiliário'),
(7, 'Outro'),
(3, 'Projetor / Quadro interativo'),
(5, 'Rede / Wi-Fi'),
(2, 'Tomadas / Eletricidade');

-- --------------------------------------------------------

--
-- Estrutura da tabela `historico_estados`
--

CREATE TABLE `historico_estados` (
  `id` int(11) NOT NULL,
  `reporte_id` int(11) NOT NULL,
  `estado_anterior` enum('aberto','em_analise','resolvido') DEFAULT NULL,
  `estado_novo` enum('aberto','em_analise','resolvido') NOT NULL,
  `alterado_por` int(11) NOT NULL,
  `alterado_em` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `historico_estados`
--

INSERT INTO `historico_estados` (`id`, `reporte_id`, `estado_anterior`, `estado_novo`, `alterado_por`, `alterado_em`) VALUES
(1, 1, 'aberto', 'em_analise', 1, '2026-12-10 10:22:34'),
(2, 1, 'em_analise', 'resolvido', 1, '2026-12-10 10:23:11'),
(3, 4, 'aberto', 'em_analise', 1, '2026-12-12 15:54:08'),
(4, 4, 'em_analise', 'resolvido', 1, '2026-12-12 15:54:54'),
(5, 5, 'aberto', 'em_analise', 7, '2026-12-14 09:49:40'),
(6, 5, 'em_analise', 'resolvido', 7, '2026-12-14 09:50:35');

-- --------------------------------------------------------

--
-- Estrutura da tabela `intervencoes`
--

CREATE TABLE `intervencoes` (
  `id` int(11) NOT NULL,
  `reporte_id` int(11) NOT NULL,
  `tecnico_id` int(11) NOT NULL,
  `observacoes` text DEFAULT NULL,
  `componentes_substituidos` text DEFAULT NULL,
  `criado_em` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `intervencoes`
--

INSERT INTO `intervencoes` (`id`, `reporte_id`, `tecnico_id`, `observacoes`, `componentes_substituidos`, `criado_em`) VALUES
(1, 1, 3, 'Foi substituida.', '3 fios', '2026-12-10 10:23:11'),
(2, 4, 3, 'Substituímos a calha e por sua vez a tomada', 'Calha e tomada, centro e espelho', '2026-12-12 15:54:54'),
(3, 5, 3, 'foi substituído', 'substituímos o rato e o teclado', '2026-12-14 09:50:35');

-- --------------------------------------------------------

--
-- Estrutura da tabela `notificacoes`
--

CREATE TABLE `notificacoes` (
  `id` int(11) NOT NULL,
  `utilizador_id` int(11) NOT NULL,
  `reporte_id` int(11) NOT NULL,
  `mensagem` varchar(255) NOT NULL,
  `lida` tinyint(1) NOT NULL DEFAULT 0,
  `criado_em` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `notificacoes`
--

INSERT INTO `notificacoes` (`id`, `utilizador_id`, `reporte_id`, `mensagem`, `lida`, `criado_em`) VALUES
(1, 1, 1, 'O estado do teu reporte mudou para: em_analise', 1, '2026-12-10 10:22:34'),
(2, 1, 1, 'O estado do teu reporte mudou para: resolvido', 1, '2026-12-10 10:23:11'),
(3, 1, 4, 'O estado do teu reporte mudou para: em_analise', 1, '2026-12-12 15:54:08'),
(4, 1, 4, 'O estado do teu reporte mudou para: resolvido', 1, '2026-12-12 15:54:54'),
(5, 7, 5, 'O estado do teu reporte mudou para: em_analise', 1, '2026-12-14 09:49:40'),
(6, 7, 5, 'O estado do teu reporte mudou para: resolvido', 1, '2026-12-14 09:50:35');

-- --------------------------------------------------------

--
-- Estrutura da tabela `reportes`
--

CREATE TABLE `reportes` (
  `id` int(11) NOT NULL,
  `utilizador_id` int(11) NOT NULL,
  `sala_id` int(11) NOT NULL,
  `categoria_id` int(11) NOT NULL,
  `tecnico_responsavel_id` int(11) DEFAULT NULL,
  `descricao` text NOT NULL,
  `periodo_letivo` varchar(20) NOT NULL,
  `urgente` tinyint(1) NOT NULL DEFAULT 0,
  `reincidente` tinyint(1) NOT NULL DEFAULT 0,
  `prioridade` enum('alta','normal') NOT NULL DEFAULT 'normal',
  `estado` enum('aberto','em_analise','resolvido') NOT NULL DEFAULT 'aberto',
  `atribuido_em` datetime DEFAULT NULL,
  `prazo_limite` datetime DEFAULT NULL,
  `criado_em` datetime NOT NULL DEFAULT current_timestamp(),
  `atualizado_em` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `reportes`
--

INSERT INTO `reportes` (`id`, `utilizador_id`, `sala_id`, `categoria_id`, `tecnico_responsavel_id`, `descricao`, `periodo_letivo`, `urgente`, `reincidente`, `prioridade`, `estado`, `atribuido_em`, `prazo_limite`, `criado_em`, `atualizado_em`) VALUES
(1, 1, 1, 2, 3, 'Tomada junto à secretária não tem corrente.', '2025/2026-S1', 0, 0, 'normal', 'resolvido', '2026-12-10 10:22:34', '2026-12-13 10:22:34', '2026-10-01 10:23:38', '2026-12-10 10:23:11'),
(2, 2, 2, 3, NULL, 'Projetor não liga, testado com dois cabos diferentes.', '2025/2026-S1', 0, 0, 'alta', 'aberto', NULL, NULL, '2026-10-01 10:23:38', '2026-10-01 10:23:38'),
(4, 1, 4, 2, 3, 'Tomada solta ou danificada', '2026/2027-S1', 1, 0, 'alta', 'resolvido', '2026-12-12 15:54:08', '2026-12-13 15:54:08', '2026-12-12 15:52:28', '2026-12-12 15:54:54'),
(5, 7, 7, 1, 3, 'Teclado ou rato avariado', '2026/2027-S1', 1, 0, 'alta', 'resolvido', '2026-12-14 09:49:40', '2026-12-15 09:49:40', '2026-12-14 09:49:09', '2026-12-14 09:50:35');

--
-- Acionadores `reportes`
--
DELIMITER $$
CREATE TRIGGER `trg_alertas_reincidencia` AFTER INSERT ON `reportes` FOR EACH ROW BEGIN
    DECLARE total_ocorrencias INT;

    IF NEW.reincidente = TRUE THEN
        SELECT COUNT(*) INTO total_ocorrencias
        FROM reportes
        WHERE sala_id = NEW.sala_id
          AND categoria_id = NEW.categoria_id
          AND periodo_letivo = NEW.periodo_letivo;

        INSERT INTO alertas_reincidencia (sala_id, categoria_id, periodo_letivo, num_ocorrencias)
        VALUES (NEW.sala_id, NEW.categoria_id, NEW.periodo_letivo, total_ocorrencias);

        INSERT INTO notificacoes (utilizador_id, reporte_id, mensagem)
        SELECT id, NEW.id,
               CONCAT('Avaria reincidente detetada na sala (', total_ocorrencias, 'ª ocorrência no período).')
        FROM utilizadores
        WHERE tipo IN ('stic', 'admin');
    END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_criar_notificacao` AFTER UPDATE ON `reportes` FOR EACH ROW BEGIN
    IF OLD.estado <> NEW.estado THEN
        INSERT INTO notificacoes (utilizador_id, reporte_id, mensagem)
        VALUES (
            NEW.utilizador_id,
            NEW.id,
            CONCAT('O estado do teu reporte mudou para: ', NEW.estado)
        );
    END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_definir_prazo` BEFORE UPDATE ON `reportes` FOR EACH ROW BEGIN
    IF NEW.tecnico_responsavel_id IS NOT NULL AND OLD.tecnico_responsavel_id IS NULL THEN
        SET NEW.atribuido_em = NOW();
        SET NEW.prazo_limite = NOW() + INTERVAL (
            CASE NEW.prioridade WHEN 'alta' THEN 24 ELSE 72 END
        ) HOUR;
    END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_definir_prioridade` BEFORE INSERT ON `reportes` FOR EACH ROW BEGIN
    DECLARE tipo_utilizador VARCHAR(20);

    SELECT tipo INTO tipo_utilizador
    FROM utilizadores
    WHERE id = NEW.utilizador_id;

    IF NEW.urgente = TRUE OR tipo_utilizador = 'professor' THEN
        SET NEW.prioridade = 'alta';
    ELSE
        SET NEW.prioridade = 'normal';
    END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_definir_prioridade_e_reincidencia` BEFORE INSERT ON `reportes` FOR EACH ROW BEGIN
    DECLARE tipo_utilizador VARCHAR(20);
    DECLARE total_ocorrencias INT;

    -- Define prioridade por tipo de utilizador/urgência
    SELECT tipo INTO tipo_utilizador
    FROM utilizadores
    WHERE id = NEW.utilizador_id;

    IF NEW.urgente = TRUE OR tipo_utilizador = 'professor' THEN
        SET NEW.prioridade = 'alta';
    ELSE
        SET NEW.prioridade = 'normal';
    END IF;

    -- Conta ocorrências prévias para a mesma sala, categoria e semestre
    SELECT COUNT(*) INTO total_ocorrencias
    FROM reportes
    WHERE sala_id = NEW.sala_id
      AND categoria_id = NEW.categoria_id
      AND periodo_letivo = NEW.periodo_letivo;

    -- Se já existia 1 ou mais, o novo registo passa a ser reincidente (2ª+ vez)
    IF total_ocorrencias >= 1 THEN
        SET NEW.reincidente = TRUE;
        SET NEW.prioridade = 'alta';
    END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_deteta_reincidencia` AFTER INSERT ON `reportes` FOR EACH ROW BEGIN
    DECLARE total_ocorrencias INT;

    SELECT COUNT(*) INTO total_ocorrencias
    FROM reportes
    WHERE sala_id = NEW.sala_id
      AND categoria_id = NEW.categoria_id
      AND periodo_letivo = NEW.periodo_letivo;

    IF total_ocorrencias >= 2 THEN
        UPDATE reportes
        SET reincidente = TRUE, prioridade = 'alta'
        WHERE id = NEW.id;

        INSERT INTO alertas_reincidencia (sala_id, categoria_id, periodo_letivo, num_ocorrencias)
        VALUES (NEW.sala_id, NEW.categoria_id, NEW.periodo_letivo, total_ocorrencias);

        -- Notifica todos os técnicos STIC e administradores
        INSERT INTO notificacoes (utilizador_id, reporte_id, mensagem)
        SELECT id, NEW.id,
               CONCAT('Avaria reincidente detetada na sala (', total_ocorrencias, 'ª ocorrência no período).')
        FROM utilizadores
        WHERE tipo IN ('stic', 'admin');
    END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_historico_estado` AFTER UPDATE ON `reportes` FOR EACH ROW BEGIN
    IF OLD.estado <> NEW.estado THEN
        INSERT INTO historico_estados (reporte_id, estado_anterior, estado_novo, alterado_por)
        VALUES (NEW.id, OLD.estado, NEW.estado, NEW.utilizador_id);
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estrutura da tabela `salas`
--

CREATE TABLE `salas` (
  `id` int(11) NOT NULL,
  `numero` varchar(20) NOT NULL,
  `edificio` varchar(50) DEFAULT NULL,
  `piso` varchar(20) DEFAULT NULL,
  `qr_token` varchar(64) NOT NULL,
  `ativa` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `salas`
--

INSERT INTO `salas` (`id`, `numero`, `edificio`, `piso`, `qr_token`, `ativa`) VALUES
(1, 'B2.14', 'Bloco B', '2', 'a1b2c3d4e5f6a1b2c3d4e5f6a1b2c3d4', 1),
(2, 'A1.03', 'Bloco A', '1', 'f6e5d4c3b2a1f6e5d4c3b2a1f6e5d4c3', 1),
(3, 'C3.09', 'Bloco C', '3', '1234567890abcdef1234567890abcdef', 1),
(4, 'A.1.5', 'Bloco 35A', '1', '94e89e14398e0f59997b8ce7fafd5667', 1),
(5, 'A.1.6', 'Bloco 35A', '1', 'e80ad7d48859897e5914e3d5f6926c5d', 1),
(6, 'A.1.7', 'Bloco 35A', '1', 'f93c79f88f25e660332761444fef7350', 1),
(7, 'A.1.8', 'Bloco 35A', '1', 'e19c9c5e10f4e254bffde92802686063', 1),
(8, 'A.1.9', 'Bloco 35A', '1', '022b7840e1179aff4a2460c7a8f9d614', 1),
(9, 'A.1.10', 'Bloco 35A', '1', '0fba6c954cfddde24968bede43c1d76c', 1),
(10, 'A.1.11', 'Bloco 35A', '1', '5d7de7298a8fe8afab6e30af3c842827', 1),
(11, 'A.1.12', 'Bloco 35A', '1', '3cb25ee733515676525ec36c91931616', 1),
(12, 'A.1.13', 'Bloco 35A', '1', '7a72348bbce34efac59a6b5d81c1940a', 1),
(13, 'A.1.16', 'Bloco 35A', '1', '5dbfee43d928b6be7a523386d941ede8', 1),
(14, 'A.1.25', 'Bloco 35A', '1', '0b5f2ca27b392c66eaaa37c600f13bbe', 1),
(15, 'A.2.3', 'Bloco 35A', '2', 'cddfa492ba8574559ab9e3d04cd01319', 1),
(16, 'A.2.4', 'Bloco 35A', '2', '061b51e37e1c7d0c15c60ff0a09e9935', 1),
(17, 'A.2.5', 'Bloco 35A', '2', '9dacab83b1a2e4ce98b96110861bb594', 1),
(18, 'A.2.6', 'Bloco 35A', '2', '230bd3ee27dc1bf202fe881a30584d7a', 1),
(19, 'A.2.7', 'Bloco 35A', '2', '6b2a776d6ec4d34676962f09ded629a7', 1),
(20, 'A.2.8', 'Bloco 35A', '2', '88d66cb0373412addf1b11bb36c2f862', 1),
(21, 'A.2.9', 'Bloco 35A', '2', '89630f7b877d0a84a6ec7ceec0c560ff', 1),
(22, 'B.1.7', 'Bloco 35B', '1', '50e18a9dd909d88657622b602391204f', 1),
(23, 'B.2.1', 'Bloco 35B', '2', '1e17a86db28cac47b87290369b5c1226', 1),
(24, 'B.2.3', 'Bloco 35B', '2', '074c22a59f86c2e98a2d87d042284c9a', 1);

-- --------------------------------------------------------

--
-- Estrutura da tabela `utilizadores`
--

CREATE TABLE `utilizadores` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `tipo` enum('aluno','professor','stic','admin') NOT NULL DEFAULT 'aluno',
  `remember_token` varchar(100) DEFAULT NULL,
  `remember_token_expira` datetime DEFAULT NULL,
  `criado_em` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `utilizadores`
--

INSERT INTO `utilizadores` (`id`, `nome`, `email`, `password_hash`, `tipo`, `remember_token`, `remember_token_expira`, `criado_em`) VALUES
(1, 'Ana Silva', 'ana.silva@ua.pt', '$2y$10$ZNvoUHlANjpc6x0MCKMKiuDpbB7Z3sYc5jXsg2.ghMkk7lAVnYwT6', 'aluno', NULL, NULL, '2026-10-01 10:23:38'),
(2, 'Carlos Nunes', 'carlos.nunes@ua.pt', '$2y$10$ZNvoUHlANjpc6x0MCKMKiuDpbB7Z3sYc5jXsg2.ghMkk7lAVnYwT6', 'professor', NULL, NULL, '2026-10-01 10:23:38'),
(3, 'Rui Ferreira', 'rui.ferreira@ua.pt', '$2y$10$ZNvoUHlANjpc6x0MCKMKiuDpbB7Z3sYc5jXsg2.ghMkk7lAVnYwT6', 'stic', NULL, NULL, '2026-10-01 10:23:38'),
(4, 'Marta Gestão', 'marta.gestao@ua.pt', '$2y$10$ZNvoUHlANjpc6x0MCKMKiuDpbB7Z3sYc5jXsg2.ghMkk7lAVnYwT6', 'admin', NULL, NULL, '2026-10-01 10:23:38'),
(6, 'António Couto', 'antoniocouto@ua.pt', '$2y$10$ZNvoUHlANjpc6x0MCKMKiuDpbB7Z3sYc5jXsg2.ghMkk7lAVnYwT6', 'aluno', NULL, NULL, '2026-11-05 10:06:11'),
(7, 'Gonçalo Pereira', 'goncalodaniel.dp@ua.pt', '$2y$10$sKHCSRbNHFtBYj6QG0guRejt1ePEhwstMULLbI.GBY4kJh2BOVMZG', 'aluno', '64f5300f6cb95e0852dcbd17e9c964fa650124fed8ccad6559981e1df9ac254e', '2027-01-13 09:48:38', '2026-12-12 16:02:39');

--
-- Índices para tabelas despejadas
--

--
-- Índices para tabela `alertas_reincidencia`
--
ALTER TABLE `alertas_reincidencia`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_alerta_sala` (`sala_id`),
  ADD KEY `fk_alerta_categoria` (`categoria_id`);

--
-- Índices para tabela `anexos`
--
ALTER TABLE `anexos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_anexo_reporte` (`reporte_id`);

--
-- Índices para tabela `categorias_problema`
--
ALTER TABLE `categorias_problema`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nome` (`nome`);

--
-- Índices para tabela `historico_estados`
--
ALTER TABLE `historico_estados`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_historico_reporte` (`reporte_id`),
  ADD KEY `fk_historico_user` (`alterado_por`);

--
-- Índices para tabela `intervencoes`
--
ALTER TABLE `intervencoes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_intervencao_reporte` (`reporte_id`),
  ADD KEY `fk_intervencao_tecnico` (`tecnico_id`);

--
-- Índices para tabela `notificacoes`
--
ALTER TABLE `notificacoes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_notificacao_utilizador` (`utilizador_id`),
  ADD KEY `fk_notificacao_reporte` (`reporte_id`);

--
-- Índices para tabela `reportes`
--
ALTER TABLE `reportes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_reporte_utilizador` (`utilizador_id`),
  ADD KEY `fk_reporte_categoria` (`categoria_id`),
  ADD KEY `fk_reporte_tecnico` (`tecnico_responsavel_id`),
  ADD KEY `idx_estado` (`estado`),
  ADD KEY `idx_prioridade` (`prioridade`),
  ADD KEY `idx_sala` (`sala_id`),
  ADD KEY `idx_periodo` (`periodo_letivo`);

--
-- Índices para tabela `salas`
--
ALTER TABLE `salas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `qr_token` (`qr_token`),
  ADD KEY `idx_qr_token` (`qr_token`);

--
-- Índices para tabela `utilizadores`
--
ALTER TABLE `utilizadores`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_remember_token` (`remember_token`);

--
-- AUTO_INCREMENT de tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `alertas_reincidencia`
--
ALTER TABLE `alertas_reincidencia`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `anexos`
--
ALTER TABLE `anexos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `categorias_problema`
--
ALTER TABLE `categorias_problema`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de tabela `historico_estados`
--
ALTER TABLE `historico_estados`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `intervencoes`
--
ALTER TABLE `intervencoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `notificacoes`
--
ALTER TABLE `notificacoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `reportes`
--
ALTER TABLE `reportes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `salas`
--
ALTER TABLE `salas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT de tabela `utilizadores`
--
ALTER TABLE `utilizadores`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Restrições para despejos de tabelas
--

--
-- Limitadores para a tabela `alertas_reincidencia`
--
ALTER TABLE `alertas_reincidencia`
  ADD CONSTRAINT `fk_alerta_categoria` FOREIGN KEY (`categoria_id`) REFERENCES `categorias_problema` (`id`),
  ADD CONSTRAINT `fk_alerta_sala` FOREIGN KEY (`sala_id`) REFERENCES `salas` (`id`);

--
-- Limitadores para a tabela `anexos`
--
ALTER TABLE `anexos`
  ADD CONSTRAINT `fk_anexo_reporte` FOREIGN KEY (`reporte_id`) REFERENCES `reportes` (`id`) ON DELETE CASCADE;

--
-- Limitadores para a tabela `historico_estados`
--
ALTER TABLE `historico_estados`
  ADD CONSTRAINT `fk_historico_reporte` FOREIGN KEY (`reporte_id`) REFERENCES `reportes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_historico_user` FOREIGN KEY (`alterado_por`) REFERENCES `utilizadores` (`id`);

--
-- Limitadores para a tabela `intervencoes`
--
ALTER TABLE `intervencoes`
  ADD CONSTRAINT `fk_intervencao_reporte` FOREIGN KEY (`reporte_id`) REFERENCES `reportes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_intervencao_tecnico` FOREIGN KEY (`tecnico_id`) REFERENCES `utilizadores` (`id`);

--
-- Limitadores para a tabela `notificacoes`
--
ALTER TABLE `notificacoes`
  ADD CONSTRAINT `fk_notificacao_reporte` FOREIGN KEY (`reporte_id`) REFERENCES `reportes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_notificacao_utilizador` FOREIGN KEY (`utilizador_id`) REFERENCES `utilizadores` (`id`) ON DELETE CASCADE;

--
-- Limitadores para a tabela `reportes`
--
ALTER TABLE `reportes`
  ADD CONSTRAINT `fk_reporte_categoria` FOREIGN KEY (`categoria_id`) REFERENCES `categorias_problema` (`id`),
  ADD CONSTRAINT `fk_reporte_sala` FOREIGN KEY (`sala_id`) REFERENCES `salas` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_reporte_tecnico` FOREIGN KEY (`tecnico_responsavel_id`) REFERENCES `utilizadores` (`id`),
  ADD CONSTRAINT `fk_reporte_utilizador` FOREIGN KEY (`utilizador_id`) REFERENCES `utilizadores` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
