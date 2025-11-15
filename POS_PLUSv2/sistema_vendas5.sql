CREATE DATABASE IF NOT EXISTS sistema_vendas5 CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE sistema_vendas5;
--

DROP TABLE IF EXISTS `auditoria`;
CREATE TABLE IF NOT EXISTS `auditoria` (
  `id` int NOT NULL AUTO_INCREMENT,
  `data_hora` datetime NOT NULL,
  `usuario_id` int NOT NULL,
  `acao` varchar(100) NOT NULL,
  `descricao` text,
  `tabela_afetada` varchar(50) DEFAULT NULL,
  `registro_id` int DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `usuario_id` (`usuario_id`)
) ENGINE=MyISAM AUTO_INCREMENT=431 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Extraindo dados da tabela `auditoria`
--

INSERT INTO `auditoria` (`id`, `data_hora`, `usuario_id`, `acao`, `descricao`, `tabela_afetada`, `registro_id`, `ip_address`) VALUES
(1, '2025-11-03 21:40:14', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(2, '2025-11-03 21:40:24', 1, 'ABERTURA_CAIXA', 'Caixa aberto com saldo inicial: R$ 10000.00', 'caixa', 1, NULL),
(3, '2025-11-03 23:14:08', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(4, '2025-11-03 23:20:35', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(5, '2025-11-03 23:55:31', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(6, '2025-11-03 23:57:18', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operadora Maria Santos', '', NULL, NULL),
(7, '2025-11-03 23:58:28', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operadora Maria Santos', '', NULL, NULL),
(8, '2025-11-03 23:58:37', 3, 'ABERTURA_CAIXA', 'Caixa aberto com saldo inicial: R$ 0.00', 'caixa', 2, NULL),
(9, '2025-11-03 23:59:28', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(10, '2025-11-04 00:07:08', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(11, '2025-11-04 00:10:33', 1, 'ABERTURA_CAIXA', 'Caixa aberto com saldo inicial: R$ 0.00', 'caixa', 3, NULL),
(12, '2025-11-04 14:05:19', 4, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(13, '2025-11-04 14:06:03', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(14, '2025-11-04 14:37:41', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(15, '2025-11-04 14:55:03', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(16, '2025-11-04 14:58:36', 1, 'CANCELAMENTO_VENDA', 'Venda 1 cancelada. Motivo: erro', 'vendas', 1, NULL),
(26, '2025-11-10 19:03:18', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(27, '2025-11-10 19:07:22', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(28, '2025-11-10 19:15:04', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(29, '2025-11-10 20:56:40', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(30, '2025-11-10 20:59:50', 1, 'EMISSAO_CARTAO', 'Cartão emitido para Ana Costa - Nº: 0654251128461173', 'cartoes_cliente', 1, NULL),
(31, '2025-11-10 21:01:29', 1, 'CARREGAMENTO_CARTAO', 'Cartão 0654251128461173 - R$ 200000.00', 'cartoes_cliente', 1, NULL),
(32, '2025-11-10 21:04:24', 1, 'PAGAMENTO_CARTAO', 'Cartão 0654251128461173 - R$ 89.40', 'cartoes_cliente', 1, NULL),
(33, '2025-11-10 21:07:52', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(34, '2025-11-10 21:09:13', 1, 'PAGAMENTO_CARTAO', 'Cartão 0654251128461173 - R$ 37.60', 'cartoes_cliente', 1, NULL),
(35, '2025-11-10 21:23:05', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(36, '2025-11-10 21:25:58', 1, 'PAGAMENTO_CARTAO', 'Cartão 0654251128461173 - R$ 56.70', 'cartoes_cliente', 1, NULL),
(37, '2025-11-10 21:45:22', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(38, '2025-11-10 21:47:30', 1, 'ABERTURA_CAIXA', 'Caixa aberto com saldo inicial: R$ 0.00', 'caixa', 4, NULL),
(39, '2025-11-10 22:02:52', 4, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(40, '2025-11-10 22:23:20', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(41, '2025-11-10 22:33:51', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(42, '2025-11-10 22:48:20', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(43, '2025-11-10 22:57:47', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(44, '2025-11-10 23:09:33', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(45, '2025-11-10 23:38:56', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(46, '2025-11-10 23:42:08', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(47, '2025-11-10 23:47:39', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(48, '2025-11-10 23:52:33', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(49, '2025-11-10 23:59:51', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(50, '2025-11-11 00:01:02', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(51, '2025-11-11 00:05:18', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(52, '2025-11-11 00:09:39', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(53, '2025-11-11 00:16:04', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(54, '2025-11-11 00:18:18', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(55, '2025-11-11 00:21:12', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(56, '2025-11-11 00:23:03', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(57, '2025-11-11 09:53:22', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(58, '2025-11-11 09:58:27', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(59, '2025-11-11 10:17:24', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(60, '2025-11-11 10:20:36', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(61, '2025-11-11 10:29:34', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(62, '2025-11-11 10:49:29', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(63, '2025-11-11 10:52:37', 1, 'ALTERACAO_STATUS_PROMOCAO', 'Status alterado para: ativar - Promoção: Compre 2 Bebidas Leve 3', 'promocoes', 4, NULL),
(64, '2025-11-11 10:53:59', 1, 'ALTERACAO_STATUS_PROMOCAO', 'Status alterado para: ativar - Promoção: Desconto Produto A', 'promocoes', 10, NULL),
(65, '2025-11-11 10:54:10', 1, 'ALTERACAO_STATUS_PROMOCAO', 'Status alterado para: ativar - Promoção: Desconto Produto A', 'promocoes', 10, NULL),
(66, '2025-11-11 10:59:33', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(67, '2025-11-11 11:00:44', 1, 'ALTERACAO_STATUS_PROMOCAO', 'Status alterado para: desativar - Promoção: Desconto Produto A', 'promocoes', 10, NULL),
(68, '2025-11-11 11:45:15', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(69, '2025-11-11 12:23:46', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(70, '2025-11-11 13:35:45', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(71, '2025-11-11 14:16:10', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(72, '2025-11-11 14:19:29', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(73, '2025-11-11 14:41:39', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(74, '2025-11-11 15:00:33', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(75, '2025-11-11 15:03:56', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(76, '2025-11-11 15:21:59', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(77, '2025-11-11 15:23:03', 1, 'CADASTRO_CLIENTE', 'Novo cliente: uii', 'clientes', 13, NULL),
(78, '2025-11-11 15:25:35', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(79, '2025-11-11 15:38:57', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(80, '2025-11-11 15:43:36', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(81, '2025-11-11 15:50:41', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(82, '2025-11-11 15:53:03', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(83, '2025-11-11 16:32:11', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(84, '2025-11-11 16:52:47', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(85, '2025-11-11 17:01:00', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(86, '2025-11-11 17:08:42', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(87, '2025-11-11 17:14:49', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(88, '2025-11-11 17:17:36', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(89, '2025-11-11 22:09:22', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(90, '2025-11-11 22:13:17', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(91, '2025-11-11 22:13:54', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(92, '2025-11-11 22:14:37', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operadora Maria Santos', '', NULL, NULL),
(93, '2025-11-11 22:14:49', 3, 'ABERTURA_CAIXA', 'Caixa aberto com saldo inicial: R$ 100.00', 'caixa', 5, NULL),
(94, '2025-11-11 22:18:10', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operadora Maria Santos', '', NULL, NULL),
(95, '2025-11-11 22:31:12', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(96, '2025-11-11 22:38:44', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(97, '2025-11-11 22:39:07', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operadora Maria Santos', '', NULL, NULL),
(98, '2025-11-11 23:13:19', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(99, '2025-11-11 23:13:35', 3, 'AUTORIZACAO_SUPERVISOR_CARTAO', 'Autorização via cartão concedida para operação por Operadora Maria Santos. Cartão: 999888777', '', NULL, NULL),
(100, '2025-11-11 23:14:21', 3, 'AUTORIZACAO_SUPERVISOR_CARTAO', 'Autorização via cartão concedida para operação por Operadora Maria Santos. Cartão: 999888777', '', NULL, NULL),
(101, '2025-11-11 23:23:08', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(102, '2025-11-11 23:24:06', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização Credenciais concedida para operação por Operadora Maria Santos.', '', NULL, NULL),
(103, '2025-11-11 23:24:21', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização Credenciais concedida para operação por Operadora Maria Santos.', '', NULL, NULL),
(104, '2025-11-11 23:33:05', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(105, '2025-11-11 23:36:52', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(106, '2025-11-11 23:43:34', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(107, '2025-11-11 23:53:50', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(108, '2025-11-12 00:06:05', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(109, '2025-11-12 00:06:51', 3, 'AUTORIZACAO_SUPERVISOR_CARTAO', 'Autorização concedida via cartão 999888777 para operação por Operadora Maria Santos', '', NULL, NULL),
(110, '2025-11-12 00:17:15', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(111, '2025-11-12 00:19:48', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(112, '2025-11-12 00:22:44', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(113, '2025-11-12 00:25:07', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(114, '2025-11-12 00:25:30', 3, 'AUTORIZACAO_SUPERVISOR_CARTAO', 'Autorização concedida via cartão 999888777 para operação por Operadora Maria Santos', '', NULL, NULL),
(115, '2025-11-12 00:26:11', 3, 'AUTORIZACAO_SUPERVISOR_CARTAO', 'Autorização concedida via cartão 999888777 para operação por Operadora Maria Santos', '', NULL, NULL),
(116, '2025-11-12 00:27:15', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(117, '2025-11-12 00:31:36', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(118, '2025-11-12 00:34:39', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(119, '2025-11-12 00:35:12', 1, 'CADASTRO_USUARIO', 'Novo usuário: Paulo (00007)', 'usuarios', 6, NULL),
(120, '2025-11-12 00:35:41', 1, 'CADASTRO_USUARIO', 'Novo usuário: Miguel ant (00006)', 'usuarios', 7, NULL),
(121, '2025-11-12 00:36:11', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(122, '2025-11-12 00:36:37', 3, 'AUTORIZACAO_SUPERVISOR_CARTAO', 'Autorização concedida via cartão 999888777 para operação por Operadora Maria Santos', '', NULL, NULL),
(123, '2025-11-12 08:45:05', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(124, '2025-11-12 20:30:38', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(125, '2025-11-12 20:35:22', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(126, '2025-11-12 20:56:42', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(127, '2025-11-12 21:03:44', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(128, '2025-11-12 21:07:14', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(129, '2025-11-12 21:07:48', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operadora Maria Santos', '', NULL, NULL),
(130, '2025-11-12 21:09:31', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(131, '2025-11-12 21:10:22', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operadora Maria Santos', '', NULL, NULL),
(132, '2025-11-12 21:16:48', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(133, '2025-11-12 21:17:16', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operadora Maria Santos', '', NULL, NULL),
(134, '2025-11-12 21:18:03', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(135, '2025-11-12 21:18:24', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operadora Maria Santos', '', NULL, NULL),
(136, '2025-11-12 21:41:34', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(137, '2025-11-12 21:47:23', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(138, '2025-11-12 21:48:34', 3, 'CARTAO_SUPERVISOR_INVALIDO', 'Tentativa com cartão inválido: 7', '', NULL, NULL),
(139, '2025-11-12 21:49:12', 3, 'CARTAO_SUPERVISOR_INVALIDO', 'Tentativa com cartão inválido: 3222', '', NULL, NULL),
(140, '2025-11-12 21:49:14', 3, 'CARTAO_SUPERVISOR_INVALIDO', 'Tentativa com cartão inválido: 3222', '', NULL, NULL),
(141, '2025-11-12 21:50:23', 3, 'CARTAO_SUPERVISOR_INVALIDO', 'Tentativa com cartão inválido: 789123456790', '', NULL, NULL),
(142, '2025-11-12 21:51:20', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(143, '2025-11-12 21:51:50', 3, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(144, '2025-11-12 22:01:31', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(145, '2025-11-12 22:02:00', 3, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(146, '2025-11-12 22:02:30', 3, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(147, '2025-11-12 22:02:56', 3, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(148, '2025-11-12 22:03:12', 3, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(149, '2025-11-12 22:05:26', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(150, '2025-11-12 22:13:03', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(151, '2025-11-12 22:13:33', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(152, '2025-11-12 22:13:56', 3, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(153, '2025-11-12 22:22:19', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(154, '2025-11-12 22:44:28', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(155, '2025-11-12 22:44:53', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operadora Maria Santos', '', NULL, NULL),
(156, '2025-11-12 22:59:39', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(157, '2025-11-12 23:00:14', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operadora Maria Santos', '', NULL, NULL),
(158, '2025-11-12 23:01:58', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(159, '2025-11-12 23:03:02', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operadora Maria Santos', '', NULL, NULL),
(160, '2025-11-12 23:03:19', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operadora Maria Santos', '', NULL, NULL),
(161, '2025-11-12 23:03:32', 3, 'CANCELAMENTO_VENDA_SUPERVISOR', 'Venda cancelada. Motivo: ERRO\nTotal: R$ 27.98', '', NULL, NULL),
(162, '2025-11-12 23:04:16', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operadora Maria Santos', '', NULL, NULL),
(163, '2025-11-12 23:36:12', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(164, '2025-11-12 23:39:16', 3, 'DESCONTO_APLICADO', 'Desconto: R$ 10.00', '', NULL, NULL),
(165, '2025-11-12 23:40:22', 3, 'DESCONTO_APLICADO', 'Desconto: R$ 10.00', '', NULL, NULL),
(166, '2025-11-12 23:41:18', 3, 'DESCONTO_APLICADO', 'Desconto: R$ 4.80', '', NULL, NULL),
(167, '2025-11-12 23:42:30', 3, 'DESCONTO_APLICADO', 'Desconto: R$ 10.00', '', NULL, NULL),
(168, '2025-11-13 00:04:34', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(169, '2025-11-13 00:13:41', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(170, '2025-11-13 00:14:28', 3, 'DESCONTO_APLICADO', 'Desconto: R$ 10.00', '', NULL, NULL),
(171, '2025-11-13 00:19:42', 3, 'PAGAMENTO_CARTAO', 'Cartão 0654251128461173 - R$ 24.60', 'cartoes_cliente', 1, NULL),
(172, '2025-11-13 00:24:07', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(173, '2025-11-13 00:26:34', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operadora Maria Santos', '', NULL, NULL),
(174, '2025-11-13 00:27:11', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operadora Maria Santos', '', NULL, NULL),
(175, '2025-11-13 00:27:18', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operadora Maria Santos', '', NULL, NULL),
(176, '2025-11-13 00:27:35', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operadora Maria Santos', '', NULL, NULL),
(177, '2025-11-13 00:28:36', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operadora Maria Santos', '', NULL, NULL),
(178, '2025-11-13 00:28:44', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operadora Maria Santos', '', NULL, NULL),
(179, '2025-11-13 00:28:55', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operadora Maria Santos', '', NULL, NULL),
(180, '2025-11-13 00:35:01', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operadora Maria Santos', '', NULL, NULL),
(181, '2025-11-13 00:35:09', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operadora Maria Santos', '', NULL, NULL),
(182, '2025-11-13 00:35:35', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operadora Maria Santos', '', NULL, NULL),
(183, '2025-11-13 00:35:38', 3, 'ALTERACAO_STATUS_PROMOCAO', 'Status alterado para: desativar - Promoção: Promoção Geral 10% OFF', 'promocoes', 2, NULL),
(184, '2025-11-13 00:35:50', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operadora Maria Santos', '', NULL, NULL),
(185, '2025-11-13 00:35:51', 3, 'ALTERACAO_STATUS_PROMOCAO', 'Status alterado para: desativar - Promoção: Desconto Produto B', 'promocoes', 11, NULL),
(186, '2025-11-13 00:36:02', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operadora Maria Santos', '', NULL, NULL),
(187, '2025-11-13 00:36:03', 3, 'ALTERACAO_STATUS_PROMOCAO', 'Status alterado para: desativar - Promoção: Promoção Categoria X', 'promocoes', 12, NULL),
(188, '2025-11-13 00:36:13', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operadora Maria Santos', '', NULL, NULL),
(189, '2025-11-13 00:36:14', 3, 'ALTERACAO_STATUS_PROMOCAO', 'Status alterado para: desativar - Promoção: Leve 2 Pague 1', 'promocoes', 13, NULL),
(190, '2025-11-13 00:36:25', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operadora Maria Santos', '', NULL, NULL),
(191, '2025-11-13 00:36:26', 3, 'ALTERACAO_STATUS_PROMOCAO', 'Status alterado para: desativar - Promoção: Leve 3 Pague 2', 'promocoes', 14, NULL),
(192, '2025-11-13 00:36:39', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operadora Maria Santos', '', NULL, NULL),
(193, '2025-11-13 00:36:40', 3, 'ALTERACAO_STATUS_PROMOCAO', 'Status alterado para: desativar - Promoção: test', 'promocoes', 1, NULL),
(194, '2025-11-13 00:37:27', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operadora Maria Santos', '', NULL, NULL),
(195, '2025-11-13 00:37:35', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operadora Maria Santos', '', NULL, NULL),
(196, '2025-11-13 00:38:11', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operadora Maria Santos', '', NULL, NULL),
(197, '2025-11-13 00:38:12', 3, 'ALTERACAO_STATUS_PROMOCAO', 'Status alterado para: ativar - Promoção: Desconto Produto B', 'promocoes', 11, NULL),
(198, '2025-11-13 00:51:46', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(199, '2025-11-13 00:52:39', 3, 'PAGAMENTO_CARTAO', 'Cartão 0654251128461173 - R$ 50.50', 'cartoes_cliente', 1, NULL),
(200, '2025-11-13 00:57:40', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(201, '2025-11-13 01:00:50', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(202, '2025-11-13 18:56:00', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(203, '2025-11-13 18:56:33', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(204, '2025-11-13 18:59:53', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(205, '2025-11-13 19:00:36', 3, 'PAGAMENTO_CARTAO', 'Cartão 0654251128461173 - R$ 63.90', 'cartoes_cliente', 1, NULL),
(206, '2025-11-13 19:01:24', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(207, '2025-11-13 19:02:03', 3, 'PAGAMENTO_CARTAO', 'Cartão 0654251128461173 - R$ 56.10', 'cartoes_cliente', 1, NULL),
(208, '2025-11-13 19:23:07', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(209, '2025-11-13 19:23:37', 3, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(210, '2025-11-13 19:23:52', 3, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operadora Maria Santos por: Supervisora Ana Costa', '', NULL, NULL),
(211, '2025-11-13 19:24:07', 3, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(212, '2025-11-13 19:24:19', 3, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operadora Maria Santos por: Supervisora Ana Costa', '', NULL, NULL),
(213, '2025-11-13 19:24:38', 3, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(214, '2025-11-13 19:24:46', 3, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operadora Maria Santos por: Supervisora Ana Costa', '', NULL, NULL),
(215, '2025-11-13 19:39:30', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(216, '2025-11-13 19:47:45', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(217, '2025-11-13 19:48:02', 3, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(218, '2025-11-13 19:48:13', 3, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operadora Maria Santos por: Supervisora Ana Costa', '', NULL, NULL),
(219, '2025-11-13 19:48:26', 3, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operadora Maria Santos por: Supervisora Ana Costa', '', NULL, NULL),
(220, '2025-11-13 19:48:50', 3, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operadora Maria Santos por: Supervisora Ana Costa', '', NULL, NULL),
(221, '2025-11-13 19:49:03', 3, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operadora Maria Santos por: Administrador', '', NULL, NULL),
(222, '2025-11-13 19:52:39', 3, 'TENTATIVA_AUTORIZACAO_INVALIDA', 'Tentativa inválida - Nº: 00009', '', NULL, NULL),
(223, '2025-11-13 20:15:21', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(224, '2025-11-13 20:15:46', 3, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(225, '2025-11-13 20:16:00', 3, 'TENTATIVA_AUTORIZACAO_INVALIDA', 'Tentativa inválida - Nº: 00009', '', NULL, NULL),
(226, '2025-11-13 20:16:18', 3, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operadora Maria Santos por: Supervisora Ana Costa', '', NULL, NULL),
(227, '2025-11-13 20:17:50', 3, 'CARTAO_SUPERVISOR_INVALIDO', 'Tentativa com cartão inválido: 0654251128461173', '', NULL, NULL),
(228, '2025-11-13 20:18:01', 3, 'CARTAO_SUPERVISOR_INVALIDO', 'Tentativa com cartão inválido: 0654251128461173', '', NULL, NULL),
(229, '2025-11-13 20:18:17', 3, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(230, '2025-11-13 20:18:30', 3, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operadora Maria Santos por: Supervisora Ana Costa', '', NULL, NULL),
(231, '2025-11-13 20:19:35', 3, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operadora Maria Santos por: Supervisora Ana Costa', '', NULL, NULL),
(232, '2025-11-13 20:19:46', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operadora Maria Santos', '', NULL, NULL),
(233, '2025-11-13 20:27:34', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(234, '2025-11-13 20:27:54', 3, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(235, '2025-11-13 20:28:11', 3, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operadora Maria Santos por: Administrador', '', NULL, NULL),
(236, '2025-11-13 20:28:36', 3, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operadora Maria Santos por: Supervisora Ana Costa', '', NULL, NULL),
(237, '2025-11-13 20:38:39', 3, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(238, '2025-11-13 20:38:56', 3, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(239, '2025-11-13 20:39:09', 3, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operadora Maria Santos por: Supervisora Ana Costa', '', NULL, NULL),
(240, '2025-11-13 20:40:32', 3, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(241, '2025-11-13 20:40:43', 3, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operadora Maria Santos por: Supervisora Ana Costa', '', NULL, NULL),
(242, '2025-11-13 20:45:00', 3, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(243, '2025-11-13 20:45:10', 3, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operadora Maria Santos por: Supervisora Ana Costa', '', NULL, NULL),
(244, '2025-11-13 20:45:30', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operadora Maria Santos', '', NULL, NULL),
(245, '2025-11-13 21:45:35', 3, 'LOGIN', 'Login no sistema via display', '', NULL, NULL),
(246, '2025-11-13 21:48:12', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operadora Maria Santos', '', NULL, NULL),
(247, '2025-11-13 21:48:41', 3, 'ABERTURA_CAIXA', 'Caixa aberto com saldo inicial: R$ 0.00', 'caixa', 6, NULL),
(248, '2025-11-13 21:49:11', 3, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(249, '2025-11-13 21:49:21', 3, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operadora Maria Santos por: Supervisora Ana Costa', '', NULL, NULL),
(250, '2025-11-13 21:49:49', 3, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(251, '2025-11-13 21:50:00', 3, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operadora Maria Santos por: Supervisora Ana Costa', '', NULL, NULL),
(252, '2025-11-13 21:51:49', 3, 'SANGRIA_CAIXA', 'Sangria: R$ 42.70 - DINHEIRO - SANGRIA - DINHEIRO', '', NULL, NULL),
(253, '2025-11-13 21:53:04', 3, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(254, '2025-11-13 21:53:13', 3, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operadora Maria Santos por: Supervisora Ana Costa', '', NULL, NULL),
(255, '2025-11-13 21:53:36', 3, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(256, '2025-11-13 21:53:47', 3, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operadora Maria Santos por: Supervisora Ana Costa', '', NULL, NULL),
(257, '2025-11-13 21:53:54', 3, 'SAIDA_OPERADOR', 'Saída do operador: Operadora Maria Santos', '', NULL, NULL),
(258, '2025-11-13 22:00:20', 4, 'LOGIN', 'Login no sistema via display', '', NULL, NULL),
(259, '2025-11-13 22:00:42', 4, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operador Pedro Oliveira', '', NULL, NULL),
(260, '2025-11-13 22:00:58', 4, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operador Pedro Oliveira', '', NULL, NULL),
(261, '2025-11-13 22:01:04', 4, 'ABERTURA_CAIXA', 'Caixa aberto com saldo inicial: R$ 100.00', 'caixa', 7, NULL),
(262, '2025-11-13 22:02:30', 4, 'PAGAMENTO_CARTAO', 'Cartão 0654251128461173 - R$ 109.70', 'cartoes_cliente', 1, NULL),
(263, '2025-11-13 22:08:05', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(264, '2025-11-13 22:08:15', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(265, '2025-11-13 22:08:34', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(266, '2025-11-13 22:08:43', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(267, '2025-11-13 22:10:23', 4, 'SANGRIA_CAIXA', 'Sangria: R$ 139.00 - DINHEIRO - din', '', NULL, NULL),
(268, '2025-11-13 22:11:42', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(269, '2025-11-13 22:11:53', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(270, '2025-11-13 22:12:03', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(271, '2025-11-13 22:12:23', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(272, '2025-11-13 22:12:28', 4, 'SAIDA_OPERADOR', 'Saída do operador: Operador Pedro Oliveira', '', NULL, NULL),
(273, '2025-11-13 23:04:08', 4, 'LOGIN', 'Login no sistema via display', '', NULL, NULL),
(274, '2025-11-13 23:05:51', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(275, '2025-11-13 23:06:05', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(276, '2025-11-13 23:06:38', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(277, '2025-11-13 23:06:48', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(278, '2025-11-13 23:07:11', 4, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operador Pedro Oliveira', '', NULL, NULL),
(279, '2025-11-13 23:07:55', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(280, '2025-11-13 23:08:05', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(281, '2025-11-13 23:08:31', 4, 'SANGRIA_CAIXA', 'Sangria: DINHEIRO - R$ 100.00', '', NULL, NULL),
(282, '2025-11-13 23:10:08', 4, 'SANGRIA_CAIXA', 'Sangria: CARTÃO DÉBITO - R$ 20.00', '', NULL, NULL),
(283, '2025-11-13 23:11:17', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(284, '2025-11-13 23:11:29', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(285, '2025-11-13 23:11:55', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(286, '2025-11-13 23:12:04', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(287, '2025-11-13 23:12:09', 4, 'SAIDA_OPERADOR', 'Saída do operador: Operador Pedro Oliveira', '', NULL, NULL),
(288, '2025-11-13 23:14:47', 4, 'LOGIN', 'Login no sistema via display', '', NULL, NULL),
(289, '2025-11-13 23:15:24', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(290, '2025-11-13 23:15:36', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(291, '2025-11-13 23:15:51', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(292, '2025-11-13 23:16:02', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(293, '2025-11-13 23:16:27', 4, 'SANGRIA_CAIXA', 'Sangria: DINHEIRO - R$ 102.00', '', NULL, NULL),
(294, '2025-11-13 23:16:54', 4, 'SANGRIA_CAIXA', 'Sangria: CARTÃO DÉBITO - R$ 58.00', '', NULL, NULL),
(295, '2025-11-13 23:18:32', 4, 'SANGRIA_CAIXA', 'Sangria: CARTÃO CLIENTE - R$ 109.70', '', NULL, NULL),
(296, '2025-11-13 23:47:56', 4, 'LOGIN', 'Login no sistema via display', '', NULL, NULL),
(297, '2025-11-13 23:50:17', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(298, '2025-11-13 23:50:27', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(299, '2025-11-13 23:50:42', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(300, '2025-11-13 23:50:54', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(301, '2025-11-13 23:51:14', 4, 'SANGRIA_CAIXA', 'Sangria: DINHEIRO - R$ 120.00', '', NULL, NULL),
(302, '2025-11-13 23:51:57', 4, 'SANGRIA_CAIXA', 'Sangria: CARTÃO DÉBITO - R$ 120.00', '', NULL, NULL),
(303, '2025-11-13 23:52:57', 4, 'SANGRIA_CAIXA', 'Sangria: CARTÃO DÉBITO - R$ 200.00', '', NULL, NULL),
(304, '2025-11-13 23:53:51', 4, 'LOGIN', 'Login no sistema via display', '', NULL, NULL),
(305, '2025-11-13 23:54:17', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(306, '2025-11-13 23:54:25', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(307, '2025-11-13 23:54:34', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(308, '2025-11-13 23:54:43', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(309, '2025-11-13 23:55:23', 4, 'SANGRIA_CAIXA', 'Sangria: DINHEIRO - R$ 244.00', '', NULL, NULL),
(310, '2025-11-13 23:56:33', 4, 'SANGRIA_CONCLUIDA', 'Sangria concluída - Total: R$ 1073.70', '', NULL, NULL),
(311, '2025-11-13 23:56:44', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(312, '2025-11-13 23:56:55', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(313, '2025-11-13 23:57:06', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(314, '2025-11-13 23:57:16', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(315, '2025-11-13 23:57:20', 4, 'SAIDA_OPERADOR', 'Saída do operador: Operador Pedro Oliveira', '', NULL, NULL),
(316, '2025-11-14 00:29:26', 1, 'LOGIN', 'Login no sistema via display', '', NULL, NULL),
(317, '2025-11-14 15:15:22', 4, 'LOGIN', 'Login no sistema via display', '', NULL, NULL),
(318, '2025-11-14 15:15:42', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(319, '2025-11-14 15:15:50', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(320, '2025-11-14 15:15:58', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(321, '2025-11-14 15:16:08', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(322, '2025-11-14 15:16:12', 4, 'SAIDA_OPERADOR', 'Saída do operador: Operador Pedro Oliveira', '', NULL, NULL),
(323, '2025-11-14 15:19:54', 4, 'LOGIN', 'Login no sistema via display', '', NULL, NULL),
(324, '2025-11-14 15:20:05', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(325, '2025-11-14 15:20:14', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(326, '2025-11-14 15:20:22', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(327, '2025-11-14 15:20:32', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(328, '2025-11-14 15:20:39', 4, 'SAIDA_OPERADOR', 'Saída do operador: Operador Pedro Oliveira', '', NULL, NULL),
(329, '2025-11-14 15:24:40', 4, 'LOGIN', 'Login no sistema via display', '', NULL, NULL),
(330, '2025-11-14 15:25:35', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(331, '2025-11-14 15:25:43', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(332, '2025-11-14 15:25:56', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(333, '2025-11-14 15:26:06', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(334, '2025-11-14 15:26:10', 4, 'SAIDA_OPERADOR', 'Saída do operador: Operador Pedro Oliveira', '', NULL, NULL),
(335, '2025-11-14 15:30:05', 4, 'LOGIN', 'Login no sistema via display', '', NULL, NULL),
(336, '2025-11-14 15:30:17', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(337, '2025-11-14 15:30:24', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(338, '2025-11-14 15:30:32', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(339, '2025-11-14 15:30:40', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(340, '2025-11-14 15:30:43', 4, 'SAIDA_OPERADOR', 'Saída do operador: Operador Pedro Oliveira', '', NULL, NULL),
(341, '2025-11-14 15:35:56', 4, 'LOGIN', 'Login no sistema via display', '', NULL, NULL),
(342, '2025-11-14 15:36:15', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(343, '2025-11-14 15:36:25', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(344, '2025-11-14 15:36:32', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(345, '2025-11-14 15:36:43', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(346, '2025-11-14 15:36:48', 4, 'SAIDA_OPERADOR', 'Saída do operador: Operador Pedro Oliveira', '', NULL, NULL),
(347, '2025-11-14 15:41:04', 4, 'LOGIN', 'Login no sistema via display', '', NULL, NULL),
(348, '2025-11-14 15:41:22', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(349, '2025-11-14 15:41:30', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(350, '2025-11-14 15:41:39', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(351, '2025-11-14 15:41:47', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(352, '2025-11-14 15:41:51', 4, 'SAIDA_OPERADOR', 'Saída do operador: Operador Pedro Oliveira', '', NULL, NULL),
(353, '2025-11-14 15:47:31', 4, 'LOGIN', 'Login no sistema via display', '', NULL, NULL),
(354, '2025-11-14 15:47:44', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(355, '2025-11-14 15:47:54', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(356, '2025-11-14 15:48:00', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(357, '2025-11-14 15:48:10', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(358, '2025-11-14 15:48:13', 4, 'SAIDA_OPERADOR', 'Saída do operador: Operador Pedro Oliveira', '', NULL, NULL),
(359, '2025-11-14 15:49:20', 4, 'LOGIN', 'Login no sistema via display', '', NULL, NULL),
(360, '2025-11-14 15:49:28', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(361, '2025-11-14 15:49:35', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(362, '2025-11-14 15:49:43', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(363, '2025-11-14 15:49:50', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(364, '2025-11-14 15:49:53', 4, 'SAIDA_OPERADOR', 'Saída do operador: Operador Pedro Oliveira', '', NULL, NULL),
(365, '2025-11-14 16:47:27', 1, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(366, '2025-11-14 16:48:31', 4, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(367, '2025-11-14 16:48:46', 4, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operador Pedro Oliveira', '', NULL, NULL),
(368, '2025-11-14 16:49:39', 4, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(369, '2025-11-14 16:49:54', 4, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operador Pedro Oliveira', '', NULL, NULL),
(370, '2025-11-14 16:50:38', 4, 'LOGIN', 'Login no sistema via display', '', NULL, NULL),
(371, '2025-11-14 18:11:02', 4, 'LOGIN', 'Login no sistema via display', '', NULL, NULL),
(372, '2025-11-14 18:11:20', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(373, '2025-11-14 18:11:28', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(374, '2025-11-14 18:11:45', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(375, '2025-11-14 18:11:59', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(376, '2025-11-14 18:12:02', 4, 'COMPROVATIVO_SAIDA_GERADO', 'Comprovativo salvo: comprovativos_saida/saida_Operador_Pedro_Oliveira_20251114_181202.txt', '', NULL, NULL),
(377, '2025-11-14 18:12:02', 4, 'SAIDA_OPERADOR', 'Saída do operador: Operador Pedro Oliveira', '', NULL, NULL),
(378, '2025-11-14 18:28:25', 4, 'LOGIN', 'Login no sistema via display', '', NULL, NULL),
(379, '2025-11-14 18:28:55', 1, 'LOGIN', 'Login no sistema via display', '', NULL, NULL),
(380, '2025-11-14 18:39:06', 4, 'LOGIN', 'Login no sistema via display', '', NULL, NULL),
(381, '2025-11-14 19:06:43', 4, 'LOGIN', 'Login no sistema via display', '', NULL, NULL),
(382, '2025-11-14 19:45:44', 4, 'LOGIN', 'Login no PDV 1', '', NULL, NULL),
(383, '2025-11-14 20:05:38', 1, 'LOGIN', 'Login no PDV 1', '', NULL, NULL),
(384, '2025-11-14 20:09:03', 4, 'LOGIN', 'Login no PDV 1', '', NULL, NULL),
(385, '2025-11-14 20:14:41', 4, 'LOGIN', 'Login no PDV 1', '', NULL, NULL),
(386, '2025-11-14 20:16:08', 4, 'LOGIN', 'Login no PDV 1', '', NULL, NULL),
(387, '2025-11-14 20:19:51', 4, 'LOGIN', 'Login no PDV 1', '', NULL, NULL),
(388, '2025-11-14 20:21:44', 4, 'LOGIN', 'Login no PDV 1', '', NULL, NULL),
(389, '2025-11-14 20:25:10', 4, 'LOGIN', 'Login no PDV 2', '', NULL, NULL),
(390, '2025-11-14 20:25:35', 3, 'LOGIN', 'Login no PDV 2', '', NULL, NULL),
(391, '2025-11-14 20:28:14', 4, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operador Pedro Oliveira', '', NULL, NULL),
(392, '2025-11-14 20:28:20', 4, 'ABERTURA_CAIXA', 'Caixa aberto com saldo inicial: R$ 0.00', 'caixa', 8, NULL),
(393, '2025-11-14 20:28:36', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operadora Maria Santos', '', NULL, NULL),
(394, '2025-11-14 20:28:42', 3, 'ABERTURA_CAIXA', 'Caixa aberto com saldo inicial: R$ 0.00', 'caixa', 9, NULL),
(395, '2025-11-14 20:33:32', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(396, '2025-11-14 20:33:44', 4, 'TENTATIVA_AUTORIZACAO_INVALIDA', 'Tentativa inválida - Nº: 00005', '', NULL, NULL),
(397, '2025-11-14 20:33:56', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(398, '2025-11-14 20:34:14', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(399, '2025-11-14 20:34:22', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(400, '2025-11-14 20:34:43', 4, 'SANGRIA_CAIXA', 'Sangria: DINHEIRO - R$ 29.00', '', NULL, NULL),
(401, '2025-11-14 20:35:01', 4, 'SANGRIA_CAIXA', 'Sangria: CARTÃO DÉBITO - R$ 24.60', '', NULL, NULL),
(402, '2025-11-14 20:35:26', 4, 'SANGRIA_CONCLUIDA', 'Sangria concluída - Total: R$ 53.60', '', NULL, NULL),
(403, '2025-11-14 20:35:40', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(404, '2025-11-14 20:35:49', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(405, '2025-11-14 20:36:02', 4, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(406, '2025-11-14 20:36:13', 4, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operador Pedro Oliveira por: Supervisora Ana Costa', '', NULL, NULL),
(407, '2025-11-14 20:36:17', 4, 'COMPROVATIVO_SAIDA_GERADO', 'Comprovativo salvo: comprovativos_saida/saida_Operador_Pedro_Oliveira_20251114_203617.txt', '', NULL, NULL),
(408, '2025-11-14 20:36:17', 4, 'SAIDA_OPERADOR', 'Saída do operador: Operador Pedro Oliveira', '', NULL, NULL),
(409, '2025-11-14 20:37:22', 3, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(410, '2025-11-14 20:37:33', 3, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operadora Maria Santos por: Supervisora Ana Costa', '', NULL, NULL),
(411, '2025-11-14 20:37:47', 3, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(412, '2025-11-14 20:37:56', 3, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operadora Maria Santos por: Supervisora Ana Costa', '', NULL, NULL),
(413, '2025-11-14 20:38:11', 3, 'SANGRIA_CAIXA', 'Sangria: DINHEIRO - R$ 50.00', '', NULL, NULL),
(414, '2025-11-14 20:38:26', 3, 'SANGRIA_CONCLUIDA', 'Sangria concluída - Total: R$ 50.00', '', NULL, NULL),
(415, '2025-11-14 20:38:31', 3, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(416, '2025-11-14 20:38:40', 3, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operadora Maria Santos por: Supervisora Ana Costa', '', NULL, NULL),
(417, '2025-11-14 20:38:49', 3, 'CARTAO_SUPERVISOR_VALIDADO', 'Cartão supervisor validado com sucesso', '', NULL, NULL),
(418, '2025-11-14 20:39:01', 3, 'AUTORIZACAO_SUPERVISOR_CONCEDIDA', 'Autorização concedida para: Operadora Maria Santos por: Supervisora Ana Costa', '', NULL, NULL),
(419, '2025-11-14 20:39:05', 3, 'COMPROVATIVO_SAIDA_GERADO', 'Comprovativo salvo: comprovativos_saida/saida_Operadora_Maria_Santos_20251114_203904.txt', '', NULL, NULL),
(420, '2025-11-14 20:39:05', 3, 'SAIDA_OPERADOR', 'Saída do operador: Operadora Maria Santos', '', NULL, NULL),
(421, '2025-11-14 21:13:54', 3, 'LOGIN', 'Login no PDV 2', '', NULL, NULL),
(422, '2025-11-14 21:14:20', 3, 'AUTORIZACAO_SUPERVISOR', 'Autorização concedida para operação por Operadora Maria Santos', '', NULL, NULL),
(423, '2025-11-14 21:21:46', 4, 'LOGIN', 'Login no sistema via display', '', NULL, NULL),
(424, '2025-11-14 21:24:17', 4, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(425, '2025-11-14 21:24:54', 4, 'LOGIN', 'Login no sistema', '', NULL, NULL),
(426, '2025-11-14 21:46:15', 4, 'LOGIN', 'Login no PDV 1', '', NULL, NULL),
(427, '2025-11-14 21:55:48', 4, 'LOGIN', 'Login no PDV 1', '', NULL, NULL),
(428, '2025-11-14 23:22:56', 4, 'LOGIN', 'Login no PDV 1', '', NULL, NULL),
(429, '2025-11-14 23:33:29', 4, 'LOGIN', 'Login no PDV 1', '', NULL, NULL),
(430, '2025-11-14 23:49:19', 4, 'LOGIN', 'Login no PDV 1', '', NULL, NULL);

-- --------------------------------------------------------

--
-- Estrutura da tabela `caixa`
--

DROP TABLE IF EXISTS `caixa`;
CREATE TABLE IF NOT EXISTS `caixa` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ponto_venda_id` int NOT NULL,
  `data_abertura` datetime NOT NULL,
  `data_fecho` datetime DEFAULT NULL,
  `operador_id` int NOT NULL,
  `supervisor_abertura_id` int DEFAULT NULL,
  `supervisor_fecho_id` int DEFAULT NULL,
  `saldo_inicial` decimal(10,2) NOT NULL,
  `saldo_final` decimal(10,2) DEFAULT NULL,
  `total_vendas` decimal(10,2) DEFAULT '0.00',
  `total_entradas` decimal(10,2) DEFAULT '0.00',
  `total_saidas` decimal(10,2) DEFAULT '0.00',
  `status` enum('ABERTO','FECHADO') DEFAULT 'ABERTO',
  `observacoes` text,
  PRIMARY KEY (`id`),
  KEY `operador_id` (`operador_id`),
  KEY `supervisor_abertura_id` (`supervisor_abertura_id`),
  KEY `supervisor_fecho_id` (`supervisor_fecho_id`),
  KEY `ponto_venda_id` (`ponto_venda_id`)
) ENGINE=MyISAM AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Extraindo dados da tabela `caixa`
--

INSERT INTO `caixa` (`id`, `ponto_venda_id`, `data_abertura`, `data_fecho`, `operador_id`, `supervisor_abertura_id`, `supervisor_fecho_id`, `saldo_inicial`, `saldo_final`, `total_vendas`, `total_entradas`, `total_saidas`, `status`, `observacoes`) VALUES
(1, 0, '2025-11-03 21:40:24', '2025-11-11 22:11:35', 1, 1, NULL, 10000.00, 10000.00, 228.08, 0.00, 0.00, 'FECHADO', NULL),
(2, 0, '2025-11-03 23:58:37', '2025-11-10 21:47:18', 3, 2, NULL, 0.00, 21.00, 449.50, 21.00, 0.00, 'FECHADO', NULL),
(3, 0, '2025-11-04 00:10:33', '2025-11-10 21:27:57', 1, 1, NULL, 0.00, 11455105.40, 428.90, 11455105.40, 0.00, 'FECHADO', NULL),
(4, 0, '2025-11-10 21:47:30', '2025-11-11 17:19:05', 1, 1, NULL, 0.00, 408.50, 228.08, 408.50, 0.00, 'FECHADO', NULL),
(5, 0, '2025-11-11 22:14:49', '2025-11-13 20:46:13', 3, 5, NULL, 100.00, 1700.00, 1334.92, 1657.10, 0.00, 'FECHADO', NULL),
(6, 0, '2025-11-13 21:48:41', '2025-11-13 22:00:48', 3, 5, NULL, 0.00, 0.30, 1377.62, 43.00, 42.70, 'FECHADO', NULL),
(7, 0, '2025-11-13 22:01:04', '2025-11-14 00:29:41', 4, 5, NULL, 100.00, -65.40, 0.00, 1047.30, 1212.70, 'FECHADO', NULL),
(8, 0, '2025-11-14 20:28:20', NULL, 4, 5, NULL, 0.00, NULL, 0.00, 0.00, 0.00, 'ABERTO', NULL),
(9, 0, '2025-11-14 20:28:42', NULL, 3, 5, NULL, 0.00, NULL, 0.00, 0.00, 0.00, 'ABERTO', NULL);

-- --------------------------------------------------------

--
-- Estrutura da tabela `cartoes_cliente`
--

DROP TABLE IF EXISTS `cartoes_cliente`;
CREATE TABLE IF NOT EXISTS `cartoes_cliente` (
  `id` int NOT NULL AUTO_INCREMENT,
  `numero_cartao` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `cliente_id` int NOT NULL,
  `senha_hash` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `saldo` decimal(10,2) DEFAULT '0.00',
  `data_emissao` datetime DEFAULT CURRENT_TIMESTAMP,
  `data_validade` date DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id`),
  UNIQUE KEY `numero_cartao` (`numero_cartao`),
  KEY `cliente_id` (`cliente_id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `cartoes_cliente`
--

INSERT INTO `cartoes_cliente` (`id`, `numero_cartao`, `cliente_id`, `senha_hash`, `saldo`, `data_emissao`, `data_validade`, `ativo`) VALUES
(1, '0654251128461173', 4, '03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4', 199511.50, '2025-11-10 20:59:49', '2027-11-10', 1);

-- --------------------------------------------------------

--
-- Estrutura da tabela `categorias`
--

DROP TABLE IF EXISTS `categorias`;
CREATE TABLE IF NOT EXISTS `categorias` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `descricao` text,
  `ativo` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Extraindo dados da tabela `categorias`
--

INSERT INTO `categorias` (`id`, `nome`, `descricao`, `ativo`) VALUES
(1, 'Alimentos', NULL, 1),
(2, 'Bebidas', NULL, 1),
(3, 'Limpeza', NULL, 1),
(4, 'Higiene', NULL, 1),
(5, 'Outros', NULL, 1),
(6, 'Alimentos', 'Produtos alimentícios em geral', 1),
(7, 'Bebidas', 'Bebidas diversas', 1),
(8, 'Limpeza', 'Produtos de limpeza', 1),
(9, 'Higiene', 'Produtos de higiene pessoal', 1),
(10, 'Padaria', 'Pães, bolos e salgados', 1),
(11, 'Frios', 'Queijos, presuntos e frios', 1),
(12, 'Hortifruti', 'Frutas, verduras e legumes', 1),
(13, 'Bazar', 'Produtos diversos para casa', 1),
(14, 'Carnes', 'Carnes bovinas, suínas e aves', 1),
(15, 'Laticínios', 'Leite, iogurte e derivados', 1);

-- --------------------------------------------------------

--
-- Estrutura da tabela `clientes`
--

DROP TABLE IF EXISTS `clientes`;
CREATE TABLE IF NOT EXISTS `clientes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `endereco` text,
  `data_cadastro` datetime DEFAULT CURRENT_TIMESTAMP,
  `cadastrado_por` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `cadastrado_por` (`cadastrado_por`)
) ENGINE=MyISAM AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Extraindo dados da tabela `clientes`
--

INSERT INTO `clientes` (`id`, `nome`, `telefone`, `email`, `endereco`, `data_cadastro`, `cadastrado_por`) VALUES
(1, 'João da Silva', '(11) 99999-1111', 'joao.silva@email.com', 'Rua A, 123 - Centro', '2025-11-03 23:36:56', 1),
(2, 'Maria Oliveira', '(11) 99999-2222', 'maria.oliveira@email.com', 'Av. B, 456 - Jardim', '2025-11-03 23:36:56', 1),
(3, 'Pedro Santos', '(11) 99999-3333', 'pedro.santos@email.com', 'Rua C, 789 - Vila Nova', '2025-11-03 23:36:56', 1),
(4, 'Ana Costa', '(11) 99999-4444', 'ana.costa@email.com', 'Alameda D, 321 - Centro', '2025-11-03 23:36:56', 1),
(5, 'Carlos Pereira', '(11) 99999-5555', 'carlos.pereira@email.com', 'Rua E, 654 - Parque', '2025-11-03 23:36:56', 1),
(6, 'Fernanda Lima', '(11) 99999-6666', 'fernanda.lima@email.com', 'Av. F, 987 - Jardim', '2025-11-03 23:36:56', 1),
(7, 'Roberto Alves', '(11) 99999-7777', 'roberto.alves@email.com', 'Rua G, 147 - Centro', '2025-11-03 23:36:56', 1),
(8, 'Juliana Martins', '(11) 99999-8888', 'juliana.martins@email.com', 'Alameda H, 258 - Vila', '2025-11-03 23:36:56', 1),
(9, 'Luiz Ferreira', '(11) 99999-9999', 'luiz.ferreira@email.com', 'Rua I, 369 - Parque', '2025-11-03 23:36:56', 1),
(10, 'Sofia Rodrigues', '(11) 99999-0000', 'sofia.rodrigues@email.com', 'Av. J, 753 - Centro', '2025-11-03 23:36:56', 1),
(11, 'loo', '9876543', NULL, NULL, '2025-11-11 00:00:00', NULL),
(12, 'tes1111', '888999', NULL, NULL, '2025-11-11 00:00:00', NULL),
(13, 'uii', '444555', 'rrr@gmail', 'luanda', '2025-11-11 15:23:03', 1);

-- --------------------------------------------------------

--
-- Estrutura da tabela `fornecedores`
--

DROP TABLE IF EXISTS `fornecedores`;
CREATE TABLE IF NOT EXISTS `fornecedores` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `endereco` text,
  `ativo` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Extraindo dados da tabela `fornecedores`
--

INSERT INTO `fornecedores` (`id`, `nome`, `telefone`, `email`, `endereco`, `ativo`) VALUES
(1, 'Distribuidora Alimentícia Ltda', '(11) 3333-4444', 'vendas@distralim.com.br', 'Rua das Indústrias, 100 - SP', 1),
(2, 'Bebidas do Brasil S.A.', '(11) 5555-6666', 'contato@bebidasbrasil.com', 'Av. das Nações, 500 - SP', 1),
(3, 'Limpeza Total Indústria', '(11) 7777-8888', 'vendas@limpezatotal.com', 'Rua da Limpeza, 250 - SP', 1),
(4, 'Higiene Pura Ltda', '(11) 9999-0000', 'contato@higienepura.com', 'Alameda da Saúde, 75 - SP', 1),
(5, 'Padaria Pão Quente', '(11) 2222-3333', 'paoquente@padaria.com', 'Rua dos Padeiros, 33 - SP', 1);

-- --------------------------------------------------------

--
-- Estrutura da tabela `itens_venda`
--

DROP TABLE IF EXISTS `itens_venda`;
CREATE TABLE IF NOT EXISTS `itens_venda` (
  `id` int NOT NULL AUTO_INCREMENT,
  `venda_id` int NOT NULL,
  `produto_id` int NOT NULL,
  `quantidade` int NOT NULL,
  `preco_unitario` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `cancelado` tinyint(1) DEFAULT '0',
  `motivo_cancelamento` text,
  `cancelado_por` int DEFAULT NULL,
  `data_cancelamento` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `venda_id` (`venda_id`),
  KEY `produto_id` (`produto_id`),
  KEY `cancelado_por` (`cancelado_por`)
) ENGINE=MyISAM AUTO_INCREMENT=282 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Extraindo dados da tabela `itens_venda`
--

INSERT INTO `itens_venda` (`id`, `venda_id`, `produto_id`, `quantidade`, `preco_unitario`, `subtotal`, `cancelado`, `motivo_cancelamento`, `cancelado_por`, `data_cancelamento`) VALUES
(1, 1, 31, 1, 5.90, 5.90, 0, NULL, NULL, NULL),
(2, 1, 3, 1, 4.20, 4.20, 0, NULL, NULL, NULL),
(3, 2, 31, 1, 5.90, 5.90, 0, NULL, NULL, NULL),
(4, 2, 3, 1, 4.20, 4.20, 0, NULL, NULL, NULL),
(5, 3, 31, 1, 5.90, 5.90, 0, NULL, NULL, NULL),
(28, 10, 17, 1, 4.50, 4.50, 0, NULL, NULL, NULL),
(103, 29, 10, 1, 40.50, 32.63, 0, NULL, NULL, NULL),
(104, 29, 31, 1, 5.90, 5.04, 0, NULL, NULL, NULL),
(105, 30, 4, 1, 18.90, 14.46, 0, NULL, NULL, NULL),
(106, 30, 24, 1, 6.90, 6.21, 0, NULL, NULL, NULL),
(107, 30, 25, 1, 3.90, 3.51, 0, NULL, NULL, NULL),
(108, 30, 48, 1, 12.90, 11.61, 0, NULL, NULL, NULL),
(109, 30, 10, 1, 40.50, 36.45, 0, NULL, NULL, NULL),
(110, 30, 10, 1, 40.50, 36.45, 0, NULL, NULL, NULL),
(111, 30, 10, 1, 40.50, 36.45, 0, NULL, NULL, NULL),
(112, 30, 10, 1, 40.50, 36.45, 0, NULL, NULL, NULL),
(113, 30, 25, 1, 3.90, 3.51, 0, NULL, NULL, NULL),
(114, 31, 15, 1, 15.90, 14.31, 0, NULL, NULL, NULL),
(115, 31, 25, 1, 3.90, 3.51, 0, NULL, NULL, NULL),
(116, 31, 33, 1, 4.90, 4.41, 0, NULL, NULL, NULL),
(117, 31, 1, 1, 22.90, 17.52, 0, NULL, NULL, NULL),
(118, 32, 10, 1, 40.50, 36.45, 0, NULL, NULL, NULL),
(119, 32, 10, 1, 40.50, 36.45, 0, NULL, NULL, NULL),
(120, 33, 1, 1, 22.90, 17.52, 0, NULL, NULL, NULL),
(121, 34, 10, 3, 40.50, 121.50, 0, NULL, NULL, NULL),
(122, 34, 3, 1, 4.20, 4.20, 0, NULL, NULL, NULL),
(123, 34, 15, 2, 15.90, 31.80, 0, NULL, NULL, NULL),
(124, 34, 32, 1, 3.90, 3.90, 0, NULL, NULL, NULL),
(125, 34, 1, 4, 22.90, 91.60, 0, NULL, NULL, NULL),
(126, 34, 31, 3, 5.90, 17.70, 0, NULL, NULL, NULL),
(127, 34, 48, 1, 12.90, 12.90, 0, NULL, NULL, NULL),
(128, 34, 43, 6, 7.90, 47.40, 0, NULL, NULL, NULL),
(129, 34, 21, 1, 12.90, 12.90, 0, NULL, NULL, NULL),
(130, 34, 7, 1, 3.50, 3.50, 0, NULL, NULL, NULL),
(131, 35, 17, 1, 4.50, 4.50, 0, NULL, NULL, NULL),
(132, 35, 1, 1, 22.90, 22.90, 0, NULL, NULL, NULL),
(133, 35, 4, 1, 18.90, 18.90, 0, NULL, NULL, NULL),
(134, 35, 15, 1, 15.90, 15.90, 0, NULL, NULL, NULL),
(135, 35, 10, 3, 40.50, 121.50, 0, NULL, NULL, NULL),
(136, 36, 48, 1, 12.90, 12.90, 0, NULL, NULL, NULL),
(137, 36, 25, 3, 3.90, 11.70, 0, NULL, NULL, NULL),
(138, 37, 10, 1, 40.50, 36.45, 0, NULL, NULL, NULL),
(139, 37, 1, 1, 22.90, 17.52, 0, NULL, NULL, NULL),
(140, 37, 15, 1, 15.90, 14.31, 0, NULL, NULL, NULL),
(141, 37, 4, 1, 18.90, 14.46, 0, NULL, NULL, NULL),
(142, 37, 47, 1, 9.90, 7.57, 0, NULL, NULL, NULL),
(143, 38, 31, 1, 5.90, 5.90, 0, NULL, NULL, NULL),
(144, 38, 48, 1, 12.90, 12.90, 0, NULL, NULL, NULL),
(145, 38, 15, 1, 15.90, 15.90, 0, NULL, NULL, NULL),
(146, 38, 32, 1, 3.90, 3.90, 0, NULL, NULL, NULL),
(147, 38, 37, 1, 49.90, 49.90, 0, NULL, NULL, NULL),
(148, 38, 33, 1, 4.90, 4.90, 0, NULL, NULL, NULL),
(149, 38, 22, 1, 14.90, 14.90, 0, NULL, NULL, NULL),
(150, 39, 2, 4, 8.50, 26.00, 0, NULL, NULL, NULL),
(151, 40, 2, 3, 8.50, 19.50, 0, NULL, NULL, NULL),
(152, 40, 25, 3, 3.90, 11.70, 0, NULL, NULL, NULL),
(153, 40, 15, 1, 15.90, 15.90, 0, NULL, NULL, NULL),
(154, 40, 11, 1, 4.90, 4.90, 0, NULL, NULL, NULL),
(155, 40, 17, 1, 4.50, 4.50, 0, NULL, NULL, NULL),
(156, 41, 1, 1, 22.90, 22.90, 0, NULL, NULL, NULL),
(157, 41, 15, 2, 15.90, 31.80, 0, NULL, NULL, NULL),
(158, 42, 48, 1, 12.90, 12.90, 0, NULL, NULL, NULL),
(159, 42, 25, 2, 3.90, 7.80, 0, NULL, NULL, NULL),
(160, 43, 15, 2, 15.90, 31.80, 0, NULL, NULL, NULL),
(161, 44, 31, 1, 5.90, 5.90, 0, NULL, NULL, NULL),
(162, 44, 24, 1, 6.90, 6.90, 0, NULL, NULL, NULL),
(163, 44, 25, 1, 3.90, 3.90, 0, NULL, NULL, NULL),
(164, 45, 17, 1, 4.50, 4.50, 0, NULL, NULL, NULL),
(165, 45, 1, 1, 22.90, 22.90, 0, NULL, NULL, NULL),
(166, 46, 24, 1, 6.90, 6.90, 0, NULL, NULL, NULL),
(167, 46, 1, 1, 22.90, 22.90, 0, NULL, NULL, NULL),
(168, 46, 32, 1, 3.90, 3.90, 0, NULL, NULL, NULL),
(169, 47, 3, 2, 4.20, 8.40, 0, NULL, NULL, NULL),
(170, 47, 32, 2, 3.90, 7.80, 0, NULL, NULL, NULL),
(171, 47, 2, 2, 8.50, 13.00, 0, NULL, NULL, NULL),
(172, 48, 1, 1, 22.90, 22.90, 0, NULL, NULL, NULL),
(173, 48, 15, 1, 15.90, 15.90, 0, NULL, NULL, NULL),
(174, 48, 46, 1, 6.90, 6.90, 0, NULL, NULL, NULL),
(175, 48, 47, 1, 9.90, 9.90, 0, NULL, NULL, NULL),
(176, 48, 2, 4, 8.50, 26.00, 0, NULL, NULL, NULL),
(177, 49, 2, 1, 8.50, 6.50, 0, NULL, NULL, NULL),
(178, 49, 16, 1, 6.90, 6.90, 0, NULL, NULL, NULL),
(179, 50, 47, 1, 9.90, 9.90, 0, NULL, NULL, NULL),
(180, 50, 10, 1, 40.50, 40.50, 0, NULL, NULL, NULL),
(181, 50, 2, 3, 8.50, 19.50, 0, NULL, NULL, NULL),
(182, 51, 10, 1, 40.50, 40.50, 0, NULL, NULL, NULL),
(183, 51, 3, 1, 4.20, 4.20, 0, NULL, NULL, NULL),
(184, 51, 2, 1, 8.50, 6.50, 0, NULL, NULL, NULL),
(185, 51, 16, 1, 6.90, 6.90, 0, NULL, NULL, NULL),
(186, 52, 1, 1, 22.90, 22.90, 0, NULL, NULL, NULL),
(187, 52, 15, 1, 15.90, 15.90, 0, NULL, NULL, NULL),
(188, 52, 24, 1, 6.90, 6.90, 0, NULL, NULL, NULL),
(189, 53, 31, 1, 5.90, 5.90, 0, NULL, NULL, NULL),
(190, 53, 1, 1, 22.90, 22.90, 0, NULL, NULL, NULL),
(191, 53, 15, 1, 15.90, 15.90, 0, NULL, NULL, NULL),
(192, 54, 17, 1, 4.50, 4.50, 0, NULL, NULL, NULL),
(193, 54, 1, 1, 22.90, 22.90, 0, NULL, NULL, NULL),
(194, 54, 24, 1, 6.90, 6.90, 0, NULL, NULL, NULL),
(195, 55, 25, 1, 3.90, 3.90, 0, NULL, NULL, NULL),
(196, 55, 15, 1, 15.90, 15.90, 0, NULL, NULL, NULL),
(197, 55, 1, 1, 22.90, 22.90, 0, NULL, NULL, NULL),
(198, 56, 47, 1, 9.90, 9.90, 0, NULL, NULL, NULL),
(199, 56, 3, 1, 4.20, 4.20, 0, NULL, NULL, NULL),
(200, 56, 15, 2, 15.90, 31.80, 0, NULL, NULL, NULL),
(201, 56, 24, 2, 6.90, 13.80, 0, NULL, NULL, NULL),
(202, 56, 17, 1, 4.50, 4.50, 0, NULL, NULL, NULL),
(203, 56, 31, 1, 5.90, 5.90, 0, NULL, NULL, NULL),
(204, 56, 25, 1, 3.90, 3.90, 0, NULL, NULL, NULL),
(205, 56, 46, 2, 6.90, 13.80, 0, NULL, NULL, NULL),
(206, 57, 31, 1, 5.90, 5.90, 0, NULL, NULL, NULL),
(207, 57, 25, 1, 3.90, 3.90, 0, NULL, NULL, NULL),
(208, 57, 32, 2, 3.90, 7.80, 0, NULL, NULL, NULL),
(209, 57, 3, 1, 4.20, 4.20, 0, NULL, NULL, NULL),
(210, 57, 33, 1, 4.90, 4.90, 0, NULL, NULL, NULL),
(211, 57, 37, 1, 49.90, 49.90, 0, NULL, NULL, NULL),
(212, 58, 31, 1, 5.90, 5.90, 0, NULL, NULL, NULL),
(213, 58, 24, 1, 6.90, 6.90, 0, NULL, NULL, NULL),
(214, 58, 15, 1, 15.90, 15.90, 0, NULL, NULL, NULL),
(215, 58, 22, 1, 14.90, 14.90, 0, NULL, NULL, NULL),
(216, 58, 16, 1, 6.90, 6.90, 0, NULL, NULL, NULL),
(217, 58, 20, 1, 4.90, 4.90, 0, NULL, NULL, NULL),
(218, 58, 32, 1, 3.90, 3.90, 0, NULL, NULL, NULL),
(219, 58, 47, 1, 9.90, 9.90, 0, NULL, NULL, NULL),
(220, 58, 10, 1, 40.50, 40.50, 0, NULL, NULL, NULL),
(221, 59, 4, 1, 18.90, 18.90, 0, NULL, NULL, NULL),
(222, 59, 24, 1, 6.90, 6.90, 0, NULL, NULL, NULL),
(223, 59, 25, 1, 3.90, 3.90, 0, NULL, NULL, NULL),
(224, 59, 47, 1, 9.90, 9.90, 0, NULL, NULL, NULL),
(225, 59, 10, 1, 40.50, 40.50, 0, NULL, NULL, NULL),
(226, 59, 17, 1, 4.50, 4.50, 0, NULL, NULL, NULL),
(227, 59, 31, 1, 5.90, 5.90, 0, NULL, NULL, NULL),
(228, 60, 15, 1, 15.90, 15.90, 0, NULL, NULL, NULL),
(229, 60, 37, 1, 49.90, 49.90, 0, NULL, NULL, NULL),
(230, 60, 16, 1, 6.90, 6.90, 0, NULL, NULL, NULL),
(231, 60, 4, 1, 18.90, 18.90, 0, NULL, NULL, NULL),
(232, 60, 11, 1, 4.90, 4.90, 0, NULL, NULL, NULL),
(233, 60, 48, 1, 12.90, 12.90, 0, NULL, NULL, NULL),
(234, 61, 31, 1, 5.90, 5.90, 0, NULL, NULL, NULL),
(235, 61, 48, 1, 12.90, 12.90, 0, NULL, NULL, NULL),
(236, 61, 33, 1, 4.90, 4.90, 0, NULL, NULL, NULL),
(237, 61, 25, 1, 3.90, 3.90, 0, NULL, NULL, NULL),
(238, 62, 31, 1, 5.90, 5.90, 0, NULL, NULL, NULL),
(239, 62, 1, 1, 22.90, 22.90, 0, NULL, NULL, NULL),
(240, 62, 15, 1, 15.90, 15.90, 0, NULL, NULL, NULL),
(241, 62, 25, 1, 3.90, 3.90, 0, NULL, NULL, NULL),
(242, 63, 31, 1, 5.90, 5.90, 0, NULL, NULL, NULL),
(243, 63, 33, 1, 4.90, 4.90, 0, NULL, NULL, NULL),
(244, 63, 32, 2, 3.90, 7.80, 0, NULL, NULL, NULL),
(245, 64, 24, 3, 6.90, 20.70, 0, NULL, NULL, NULL),
(246, 64, 25, 3, 3.90, 11.70, 0, NULL, NULL, NULL),
(247, 64, 15, 2, 15.90, 31.80, 0, NULL, NULL, NULL),
(248, 64, 32, 3, 3.90, 11.70, 0, NULL, NULL, NULL),
(249, 64, 3, 5, 4.20, 21.00, 0, NULL, NULL, NULL),
(250, 64, 31, 1, 5.90, 5.90, 0, NULL, NULL, NULL),
(251, 64, 17, 2, 4.50, 9.00, 0, NULL, NULL, NULL),
(252, 64, 22, 1, 14.90, 14.90, 0, NULL, NULL, NULL),
(253, 64, 16, 1, 6.90, 6.90, 0, NULL, NULL, NULL),
(254, 64, 2, 1, 8.50, 6.50, 0, NULL, NULL, NULL),
(255, 64, 6, 1, 5.90, 5.90, 0, NULL, NULL, NULL),
(256, 64, 26, 1, 4.50, 4.50, 0, NULL, NULL, NULL),
(257, 64, 37, 1, 49.90, 49.90, 0, NULL, NULL, NULL),
(258, 64, 1, 1, 22.90, 22.90, 0, NULL, NULL, NULL),
(259, 64, 11, 1, 4.90, 4.90, 0, NULL, NULL, NULL),
(260, 64, 47, 1, 9.90, 9.90, 0, NULL, NULL, NULL),
(261, 65, 31, 1, 5.90, 5.90, 0, NULL, NULL, NULL),
(262, 65, 25, 1, 3.90, 3.90, 0, NULL, NULL, NULL),
(263, 65, 15, 2, 15.90, 31.80, 0, NULL, NULL, NULL),
(264, 65, 3, 1, 4.20, 4.20, 0, NULL, NULL, NULL),
(265, 65, 47, 1, 9.90, 9.90, 0, NULL, NULL, NULL),
(266, 65, 46, 1, 6.90, 6.90, 0, NULL, NULL, NULL),
(267, 65, 37, 1, 49.90, 49.90, 0, NULL, NULL, NULL),
(268, 65, 33, 1, 4.90, 4.90, 0, NULL, NULL, NULL),
(269, 65, 10, 3, 40.50, 121.50, 0, NULL, NULL, NULL),
(270, 66, 24, 1, 6.90, 6.90, 0, NULL, NULL, NULL),
(271, 66, 25, 1, 3.90, 3.90, 0, NULL, NULL, NULL),
(272, 66, 33, 2, 4.90, 9.80, 0, NULL, NULL, NULL),
(273, 67, 24, 1, 6.90, 6.90, 0, NULL, NULL, NULL),
(274, 67, 32, 2, 3.90, 7.80, 0, NULL, NULL, NULL),
(275, 67, 47, 1, 9.90, 9.90, 0, NULL, NULL, NULL),
(276, 68, 15, 1, 15.90, 15.90, 0, NULL, NULL, NULL),
(277, 68, 32, 1, 3.90, 3.90, 0, NULL, NULL, NULL),
(278, 68, 47, 1, 9.90, 9.90, 0, NULL, NULL, NULL),
(279, 69, 4, 1, 18.90, 18.90, 0, NULL, NULL, NULL),
(280, 69, 24, 1, 6.90, 6.90, 0, NULL, NULL, NULL),
(281, 69, 33, 1, 4.90, 4.90, 0, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estrutura da tabela `movimentos_caixa`
--

DROP TABLE IF EXISTS `movimentos_caixa`;
CREATE TABLE IF NOT EXISTS `movimentos_caixa` (
  `id` int NOT NULL AUTO_INCREMENT,
  `caixa_id` int NOT NULL,
  `data_hora` datetime NOT NULL,
  `tipo` enum('ENTRADA','SAIDA','OBSERVACAO') NOT NULL,
  `descricao` varchar(200) DEFAULT NULL,
  `valor` decimal(10,2) NOT NULL,
  `forma_pagamento` varchar(50) DEFAULT NULL,
  `autorizado_por` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `caixa_id` (`caixa_id`),
  KEY `autorizado_por` (`autorizado_por`)
) ENGINE=MyISAM AUTO_INCREMENT=88 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Extraindo dados da tabela `movimentos_caixa`
--

INSERT INTO `movimentos_caixa` (`id`, `caixa_id`, `data_hora`, `tipo`, `descricao`, `valor`, `forma_pagamento`, `autorizado_por`) VALUES
(1, 3, '2025-11-04 14:55:48', 'ENTRADA', 'VENDA #000001', 11.00, 'DINHEIRO', NULL),
(2, 3, '2025-11-04 14:56:06', 'ENTRADA', 'VENDA #000002', 10.10, 'CARTÃO DÉBITO', NULL),
(3, 3, '2025-11-04 14:59:15', 'ENTRADA', 'VENDA #000003', 11254153.00, 'CARTÃO DÉBITO', NULL),
(4, 3, '2025-11-04 15:30:20', 'ENTRADA', 'VENDA #000004', 28.00, 'DINHEIRO', NULL),
(5, 3, '2025-11-04 15:31:45', 'ENTRADA', 'VENDA #000005', 45.80, 'CARTÃO DÉBITO', NULL),
(6, 3, '2025-11-04 19:41:14', 'ENTRADA', 'VENDA #000006', 50.00, 'DINHEIRO', NULL),
(7, 3, '2025-11-04 20:29:05', 'ENTRADA', 'VENDA #000007', 214.30, 'CARTÃO DÉBITO', NULL),
(8, 3, '2025-11-05 12:32:25', 'ENTRADA', 'VENDA #000008', 39.00, 'DINHEIRO', NULL),
(30, 4, '2025-11-11 12:24:11', 'ENTRADA', 'VENDA #000027', 2.00, 'DINHEIRO', NULL),
(31, 4, '2025-11-11 15:00:59', 'ENTRADA', 'VENDA #000028', 20.00, 'DINHEIRO', NULL),
(32, 4, '2025-11-11 15:57:20', 'ENTRADA', 'VENDA #000029', 39.00, 'DINHEIRO', NULL),
(33, 5, '2025-11-12 23:39:42', 'ENTRADA', 'VENDA #000030', 176.00, 'DINHEIRO', NULL),
(34, 5, '2025-11-12 23:40:46', 'ENTRADA', 'VENDA #000031', 30.00, 'DINHEIRO', NULL),
(35, 5, '2025-11-12 23:41:38', 'ENTRADA', 'VENDA #000032', 70.00, 'DINHEIRO', NULL),
(36, 5, '2025-11-12 23:42:53', 'ENTRADA', 'VENDA #000033', 8.00, 'DINHEIRO', NULL),
(37, 5, '2025-11-13 00:14:47', 'ENTRADA', 'VENDA #000034', 340.00, 'DINHEIRO', NULL),
(38, 5, '2025-11-13 00:17:32', 'ENTRADA', 'VENDA #000035', 200.00, 'DINHEIRO', NULL),
(39, 5, '2025-11-13 00:19:41', 'ENTRADA', 'VENDA #000036', 24.60, 'CARTÃO CLIENTE', NULL),
(40, 5, '2025-11-13 00:24:43', 'ENTRADA', 'VENDA #000037', 80.00, 'DINHEIRO', NULL),
(41, 5, '2025-11-13 00:37:05', 'ENTRADA', 'VENDA #000038', 109.00, 'DINHEIRO', NULL),
(42, 5, '2025-11-13 00:39:58', 'ENTRADA', 'VENDA #000039', 18.00, 'DINHEIRO', NULL),
(43, 5, '2025-11-13 00:52:38', 'ENTRADA', 'VENDA #000040', 50.50, 'CARTÃO CLIENTE', NULL),
(44, 5, '2025-11-13 00:53:26', 'ENTRADA', 'VENDA #000041', 60.00, 'DINHEIRO', NULL),
(45, 5, '2025-11-13 00:54:40', 'ENTRADA', 'VENDA #000042', 21.00, 'DINHEIRO', NULL),
(46, 5, '2025-11-13 00:55:21', 'ENTRADA', 'VENDA #000043', 32.00, 'DINHEIRO', NULL),
(47, 5, '2025-11-13 00:57:55', 'ENTRADA', 'VENDA #000044', 17.00, 'DINHEIRO', NULL),
(48, 5, '2025-11-13 00:58:25', 'ENTRADA', 'VENDA #000045', 28.00, 'DINHEIRO', NULL),
(49, 5, '2025-11-13 01:00:58', 'ENTRADA', 'VENDA #000046', 34.00, 'DINHEIRO', NULL),
(50, 5, '2025-11-13 01:01:56', 'ENTRADA', 'VENDA #000047', 26.00, 'DINHEIRO', NULL),
(51, 5, '2025-11-13 18:57:20', 'ENTRADA', 'VENDA #000048', 74.00, 'DINHEIRO', NULL),
(52, 5, '2025-11-13 18:58:14', 'ENTRADA', 'VENDA #000049', 12.00, 'DINHEIRO', NULL),
(53, 5, '2025-11-13 19:00:35', 'ENTRADA', 'VENDA #000050', 63.90, 'CARTÃO CLIENTE', NULL),
(54, 5, '2025-11-13 19:02:03', 'ENTRADA', 'VENDA #000051', 56.10, 'CARTÃO CLIENTE', NULL),
(55, 5, '2025-11-13 19:39:48', 'ENTRADA', 'VENDA #000052', 46.00, 'DINHEIRO', NULL),
(56, 5, '2025-11-13 20:17:18', 'ENTRADA', 'VENDA #000053', 46.00, 'DINHEIRO', NULL),
(57, 5, '2025-11-13 20:40:06', 'ENTRADA', 'VENDA #000054', 35.00, 'DINHEIRO', NULL),
(58, 6, '2025-11-13 21:48:56', 'ENTRADA', 'VENDA #000055', 43.00, 'DINHEIRO', NULL),
(59, 6, '2025-11-13 21:51:49', 'SAIDA', 'SANGRIA - DINHEIRO', 42.70, 'DINHEIRO', NULL),
(60, 7, '2025-11-13 22:01:32', 'ENTRADA', 'VENDA #000056', 88.00, 'DINHEIRO', NULL),
(61, 7, '2025-11-13 22:01:54', 'ENTRADA', 'VENDA #000057', 76.60, 'CARTÃO DÉBITO', NULL),
(62, 7, '2025-11-13 22:02:29', 'ENTRADA', 'VENDA #000058', 109.70, 'CARTÃO CLIENTE', NULL),
(63, 7, '2025-11-13 22:03:48', 'ENTRADA', 'VENDA #000059', 50.00, 'DINHEIRO', NULL),
(64, 7, '2025-11-13 22:03:48', 'ENTRADA', 'VENDA #000059', 40.50, 'CARTÃO DÉBITO', NULL),
(65, 7, '2025-11-13 22:10:23', 'SAIDA', 'din', 139.00, 'DINHEIRO', NULL),
(66, 7, '2025-11-13 23:04:36', 'ENTRADA', 'VENDA #000060', 110.00, 'DINHEIRO', NULL),
(67, 7, '2025-11-13 23:05:16', 'ENTRADA', 'VENDA #000061', 27.60, 'CARTÃO DÉBITO', NULL),
(68, 7, '2025-11-13 23:08:30', 'SAIDA', 'SANGRIA - DINHEIRO', 100.00, 'DINHEIRO', NULL),
(69, 7, '2025-11-13 23:10:07', 'SAIDA', 'SANGRIA - CARTÃO DÉBITO', 20.00, 'CARTÃO DÉBITO', NULL),
(70, 7, '2025-11-13 23:15:07', 'ENTRADA', 'VENDA #000062', 50.00, 'DINHEIRO', NULL),
(71, 7, '2025-11-13 23:16:27', 'SAIDA', 'SANGRIA - DINHEIRO', 102.00, 'DINHEIRO', NULL),
(72, 7, '2025-11-13 23:16:54', 'SAIDA', 'SANGRIA - CARTÃO DÉBITO', 58.00, 'CARTÃO DÉBITO', NULL),
(73, 7, '2025-11-13 23:18:32', 'SAIDA', 'SANGRIA - CARTÃO CLIENTE', 109.70, 'CARTÃO CLIENTE', NULL),
(74, 7, '2025-11-13 23:48:16', 'ENTRADA', 'VENDA #000063', 19.00, 'DINHEIRO', NULL),
(75, 7, '2025-11-13 23:49:01', 'ENTRADA', 'VENDA #000064', 237.00, 'DINHEIRO', NULL),
(76, 7, '2025-11-13 23:49:51', 'ENTRADA', 'VENDA #000065', 238.90, 'CARTÃO DÉBITO', NULL),
(77, 7, '2025-11-13 23:51:14', 'SAIDA', 'SANGRIA - DINHEIRO', 120.00, 'DINHEIRO', NULL),
(78, 7, '2025-11-13 23:51:56', 'SAIDA', 'SANGRIA - CARTÃO DÉBITO', 120.00, 'CARTÃO DÉBITO', NULL),
(79, 7, '2025-11-13 23:52:56', 'SAIDA', 'SANGRIA - CARTÃO DÉBITO', 200.00, 'CARTÃO DÉBITO', NULL),
(80, 7, '2025-11-13 23:55:22', 'SAIDA', 'SANGRIA - DINHEIRO', 244.00, 'DINHEIRO', NULL),
(81, 9, '2025-11-14 20:28:50', 'ENTRADA', 'VENDA #000066', 21.00, 'DINHEIRO', NULL),
(82, 8, '2025-11-14 20:29:19', 'ENTRADA', 'VENDA #000067', 24.60, 'CARTÃO DÉBITO', NULL),
(83, 8, '2025-11-14 20:29:41', 'ENTRADA', 'VENDA #000068', 30.00, 'DINHEIRO', NULL),
(84, 9, '2025-11-14 20:30:05', 'ENTRADA', 'VENDA #000069', 31.00, 'DINHEIRO', NULL),
(85, 8, '2025-11-14 20:34:42', 'SAIDA', 'SANGRIA - DINHEIRO', 29.00, 'DINHEIRO', NULL),
(86, 8, '2025-11-14 20:35:01', 'SAIDA', 'SANGRIA - CARTÃO DÉBITO', 24.60, 'CARTÃO DÉBITO', NULL),
(87, 9, '2025-11-14 20:38:10', 'SAIDA', 'SANGRIA - DINHEIRO', 50.00, 'DINHEIRO', NULL);

-- --------------------------------------------------------

--
-- Estrutura da tabela `movimentos_cartao`
--

DROP TABLE IF EXISTS `movimentos_cartao`;
CREATE TABLE IF NOT EXISTS `movimentos_cartao` (
  `id` int NOT NULL AUTO_INCREMENT,
  `cartao_id` int NOT NULL,
  `data_hora` datetime NOT NULL,
  `tipo` enum('CARREGAMENTO','PAGAMENTO','CONSULTA') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `descricao` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `valor` decimal(10,2) NOT NULL,
  `saldo_anterior` decimal(10,2) DEFAULT NULL,
  `saldo_posterior` decimal(10,2) DEFAULT NULL,
  `operador_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `cartao_id` (`cartao_id`),
  KEY `operador_id` (`operador_id`)
) ENGINE=MyISAM AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `movimentos_cartao`
--

INSERT INTO `movimentos_cartao` (`id`, `cartao_id`, `data_hora`, `tipo`, `descricao`, `valor`, `saldo_anterior`, `saldo_posterior`, `operador_id`) VALUES
(1, 1, '2025-11-10 21:01:25', 'CARREGAMENTO', 'Carregamento via caixa', 200000.00, 0.00, 200000.00, 1),
(2, 1, '2025-11-10 21:02:42', 'CONSULTA', 'Consulta de saldo', 0.00, 200000.00, 200000.00, NULL),
(3, 1, '2025-11-10 21:04:21', 'PAGAMENTO', 'Pagamento de compra', 89.40, 200000.00, 199910.60, 1),
(9, 1, '2025-11-10 22:48:55', 'CONSULTA', 'Consulta de saldo', 0.00, 199816.30, 199816.30, NULL),
(10, 1, '2025-11-13 00:18:24', 'CONSULTA', 'Consulta de saldo', 0.00, 199816.30, 199816.30, NULL),
(11, 1, '2025-11-13 00:19:32', 'PAGAMENTO', 'Pagamento de compra', 24.60, 199816.30, 199791.70, 3),
(12, 1, '2025-11-13 00:52:37', 'PAGAMENTO', 'Pagamento de compra', 50.50, 199791.70, 199741.20, 3),
(13, 1, '2025-11-13 19:00:33', 'PAGAMENTO', 'Pagamento de compra', 63.90, 199741.20, 199677.30, 3),
(14, 1, '2025-11-13 19:02:01', 'PAGAMENTO', 'Pagamento de compra', 56.10, 199677.30, 199621.20, 3),
(15, 1, '2025-11-13 22:02:28', 'PAGAMENTO', 'Pagamento de compra', 109.70, 199621.20, 199511.50, 4);

-- --------------------------------------------------------

--
-- Estrutura da tabela `pontos_venda`
--

DROP TABLE IF EXISTS `pontos_venda`;
CREATE TABLE IF NOT EXISTS `pontos_venda` (
  `id` int NOT NULL AUTO_INCREMENT,
  `numero_caixa` int NOT NULL,
  `descricao_caixa` varchar(100) NOT NULL,
  `localizacao` varchar(200) DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT '1',
  `data_cadastro` datetime DEFAULT CURRENT_TIMESTAMP,
  `cadastrado_por` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `numero_caixa` (`numero_caixa`),
  KEY `cadastrado_por` (`cadastrado_por`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Extraindo dados da tabela `pontos_venda`
--

INSERT INTO `pontos_venda` (`id`, `numero_caixa`, `descricao_caixa`, `localizacao`, `ativo`, `data_cadastro`, `cadastrado_por`) VALUES
(1, 1, 'Caixa Principal', 'Loja Centro', 1, '2025-11-14 20:19:39', NULL);

-- --------------------------------------------------------

--
-- Estrutura da tabela `produtos`
--

DROP TABLE IF EXISTS `produtos`;
CREATE TABLE IF NOT EXISTS `produtos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `codigo` varchar(50) NOT NULL,
  `nome` varchar(200) NOT NULL,
  `descricao` text,
  `preco` decimal(10,2) NOT NULL,
  `preco_custo` decimal(10,2) DEFAULT NULL,
  `estoque` int DEFAULT '0',
  `estoque_minimo` int DEFAULT '5',
  `categoria_id` int DEFAULT NULL,
  `fornecedor_id` int DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT '1',
  `data_cadastro` datetime DEFAULT CURRENT_TIMESTAMP,
  `cadastrado_por` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  KEY `categoria_id` (`categoria_id`),
  KEY `fornecedor_id` (`fornecedor_id`),
  KEY `cadastrado_por` (`cadastrado_por`)
) ENGINE=MyISAM AUTO_INCREMENT=49 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Extraindo dados da tabela `produtos`
--

INSERT INTO `produtos` (`id`, `codigo`, `nome`, `descricao`, `preco`, `preco_custo`, `estoque`, `estoque_minimo`, `categoria_id`, `fornecedor_id`, `ativo`, `data_cadastro`, `cadastrado_por`) VALUES
(1, 'ARROZ001', 'Arroz Branco 5kg', 'Arroz tipo 1, pacote 5kg', 22.90, 15.50, 61, 10, 1, 1, 1, '2025-11-03 23:36:56', 1),
(2, 'FEIJAO001', 'Feijão Carioca 1kg', 'Feijão carioca tipo 1', 8.50, 5.20, 131, 20, 1, 1, 1, '2025-11-03 23:36:56', 1),
(3, 'ACUCAR001', 'Açúcar Refinado 1kg', 'Açúcar cristal refinado', 4.20, 2.50, 184, 30, 1, 1, 1, '2025-11-03 23:36:56', 1),
(4, 'CAFE001', 'Café em Pó 500g', 'Café torrado e moído', 18.90, 12.00, 70, 15, 1, 1, 1, '2025-11-03 23:36:56', 1),
(5, 'OLEO001', 'Óleo de Soja 900ml', 'Óleo de soja refinado', 7.80, 4.50, 120, 25, 1, 1, 1, '2025-11-03 23:36:56', 1),
(6, 'FARINHA001', 'Farinha de Trigo 1kg', 'Farinha de trigo especial', 5.90, 3.20, 88, 20, 1, 1, 1, '2025-11-03 23:36:56', 1),
(7, 'SAL001', 'Sal Refinado 1kg', 'Sal refinado iodado', 3.50, 1.80, 179, 40, 1, 1, 1, '2025-11-03 23:36:56', 1),
(8, 'REFRIG001', 'Refrigerante Cola 2L', 'Refrigerante sabor cola', 8.90, 5.00, 59, 15, 2, 2, 1, '2025-11-03 23:36:56', 1),
(9, 'SUCO001', 'Suco de Laranja 1L', 'Suco integral de laranja', 9.50, 6.00, 44, 10, 2, 2, 1, '2025-11-03 23:36:56', 1),
(10, '4897057900065', 'Água Mineral 500ml', 'Água mineral sem gás', 40.50, 1.20, 194, 50, 2, 2, 1, '2025-11-03 23:36:56', 1),
(11, 'CERVEJA001', 'Cerveja Pilsen 350ml', 'Cerveja pilsen lata', 4.90, 3.00, 105, 30, 2, 2, 1, '2025-11-03 23:36:56', 1),
(12, 'VINHO001', 'Vinho Tinto Seco 750ml', 'Vinho tinto seco', 35.90, 22.00, 25, 5, 2, 2, 1, '2025-11-03 23:36:56', 1),
(13, 'DETERG001', 'Detergente Líquido 500ml', 'Detergente neutro', 2.90, 1.50, 150, 30, 3, 3, 1, '2025-11-03 23:36:56', 1),
(14, 'SABAO001', 'Sabão em Pó 1kg', 'Sabão em pó para roupas', 12.90, 8.00, 69, 15, 3, 3, 1, '2025-11-03 23:36:56', 1),
(15, 'AMACIANTE001', 'Amaciante 2L', 'Amaciante concentrado', 15.90, 9.50, 19, 10, 3, 3, 1, '2025-11-03 23:36:56', 1),
(16, 'DESINF001', 'Desinfetante 1L', 'Desinfetante pinho', 6.90, 3.80, 73, 20, 3, 3, 1, '2025-11-03 23:36:56', 1),
(17, 'AGUASAN001', 'Água Sanitária 1L', 'Água sanitária', 4.50, 2.20, 86, 25, 3, 3, 1, '2025-11-03 23:36:56', 1),
(18, 'SABONETE001', 'Sabonete Líquido 200ml', 'Sabonete líquido neutro', 8.90, 5.00, 89, 20, 4, 4, 1, '2025-11-03 23:36:56', 1),
(19, 'SHAMPOO001', 'Shampoo 300ml', 'Shampoo para todos os tipos', 15.90, 9.00, 60, 15, 4, 4, 1, '2025-11-03 23:36:56', 1),
(20, 'CREMEDENT001', 'Creme Dental 90g', 'Creme dental com flúor', 4.90, 2.50, 119, 30, 4, 4, 1, '2025-11-03 23:36:56', 1),
(21, 'PAPELHIG001', 'Papel Higiênico 30m', 'Papel higiênico 4 rolos', 12.90, 7.50, 79, 20, 4, 4, 1, '2025-11-03 23:36:56', 1),
(22, 'DESODOR001', 'Desodorante Aerosol 150ml', 'Desodorante antitranspirante', 14.90, 8.50, 41, 10, 4, 4, 1, '2025-11-03 23:36:56', 1),
(23, 'PAO001', 'Pão Francês', 'Pão francês unidade', 0.90, 0.35, 200, 50, 5, 5, 1, '2025-11-03 23:36:56', 1),
(24, 'BOLO001', 'Bolo de Chocolate', 'Bolo de chocolate fatia', 6.90, 3.50, 1, 10, 5, 5, 1, '2025-11-03 23:36:56', 1),
(25, 'BISCOITO001', 'Biscoito Recheado 130g', 'Biscoito recheado chocolate', 3.90, 2.00, 69, 25, 5, 5, 1, '2025-11-03 23:36:56', 1),
(26, 'SALGADO001', 'Coxinha', 'Salgado coxinha unidade', 4.50, 2.00, 46, 15, 5, 5, 1, '2025-11-03 23:36:56', 1),
(27, 'QUEIJO001', 'Queijo Mussarela kg', 'Queijo mussarela fatiado', 38.90, 25.00, 25, 5, 6, 1, 1, '2025-11-03 23:36:56', 1),
(28, 'PRESUNTO001', 'Presunto kg', 'Presunto cozido fatiado', 32.90, 20.00, 20, 5, 6, 1, 1, '2025-11-03 23:36:56', 1),
(29, 'MORTADELA001', 'Mortadela kg', 'Mortadela premium', 18.90, 12.00, 30, 8, 6, 1, 1, '2025-11-03 23:36:56', 1),
(30, 'TOMATE001', 'Tomate kg', 'Tomate vermelho', 7.90, 4.50, 39, 10, 7, 1, 1, '2025-11-03 23:36:56', 1),
(31, 'BANANA001', 'Banana Prata kg', 'Banana prata', 5.90, 3.00, 34, 15, 7, 1, 1, '2025-11-03 23:36:56', 1),
(32, 'ALFACE001', 'Alface Americana un', 'Alface crespa unidade', 3.90, 1.80, 16, 10, 7, 1, 1, '2025-11-03 23:36:56', 1),
(33, 'CENOURA001', 'Cenoura kg', 'Cenoura lavada', 4.90, 2.50, 34, 12, 7, 1, 1, '2025-11-03 23:36:56', 1),
(34, 'LARANJA001', 'Laranja Pera kg', 'Laranja pera', 6.90, 3.80, 54, 15, 7, 1, 1, '2025-11-03 23:36:56', 1),
(35, 'VELA001', 'Vela Aromática', 'Vela aromática decorativa', 12.90, 7.00, 24, 5, 8, 3, 1, '2025-11-03 23:36:56', 1),
(36, 'SACOLA001', 'Sacola Plástica', 'Sacola plástica resistente', 0.50, 0.15, 499, 100, 8, 3, 1, '2025-11-03 23:36:56', 1),
(37, 'CARNE001', 'Carne Bovina kg', 'Contrafilé bovino', 49.90, 35.00, 10, 5, 9, 1, 1, '2025-11-03 23:36:56', 1),
(38, 'FRANGO001', 'Frango kg', 'Frango inteiro', 15.90, 10.00, 25, 8, 9, 1, 1, '2025-11-03 23:36:56', 1),
(39, 'PEIXE001', 'Filé de Peixe kg', 'Filé de tilápia', 29.90, 18.00, 12, 3, 9, 1, 1, '2025-11-03 23:36:56', 1),
(40, 'LEITE001', 'Leite Integral 1L', 'Leite integral UHT', 5.90, 3.50, 80, 20, 10, 1, 1, '2025-11-03 23:36:56', 1),
(41, 'IOGURTE001', 'Iogurte Natural 500g', 'Iogurte natural', 8.90, 5.50, 40, 10, 10, 1, 1, '2025-11-03 23:36:56', 1),
(42, 'MANTEIGA001', 'Manteiga 200g', 'Manteiga com sal', 9.90, 6.00, 30, 8, 10, 1, 1, '2025-11-03 23:36:56', 1),
(43, 'REQUEIJAO001', 'Requeijão 200g', 'Requeijão cremoso', 7.90, 4.50, 29, 10, 10, 1, 1, '2025-11-03 23:36:56', 1),
(44, 'MOLHO001', 'Molho de Tomate 340g', 'Molho de tomate tradicional', 3.90, 2.00, 70, 15, 1, 1, 1, '2025-11-03 23:36:56', 1),
(45, 'MASSAS001', 'Macarrão Espaguete 500g', 'Massa espaguete', 4.90, 2.50, 84, 20, 1, 1, 1, '2025-11-03 23:36:56', 1),
(46, 'BISCOITO002', 'Biscoito Cream Cracker 400g', 'Biscoito cream cracker', 6.90, 3.80, 55, 15, 1, 1, 1, '2025-11-03 23:36:56', 1),
(47, 'ACHOC001', 'Achocolatado 400g', 'Achocolatado em pó', 9.90, 6.00, 31, 10, 1, 1, 1, '2025-11-03 23:36:56', 1),
(48, 'CERVEJA002', 'Cerveja IPA 350ml', 'Cerveja artesanal IPA', 12.90, 8.00, 8, 8, 2, 2, 1, '2025-11-03 23:36:56', 1);

-- --------------------------------------------------------

--
-- Estrutura da tabela `promocoes`
--

DROP TABLE IF EXISTS `promocoes`;
CREATE TABLE IF NOT EXISTS `promocoes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `descricao` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `tipo` enum('PERCENTUAL','VALOR_FIXO','COMPRE_X_LEVE_Y','DESCONTO_POR_QUANTIDADE') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor` decimal(10,2) DEFAULT NULL,
  `produto_alvo_id` int DEFAULT NULL,
  `categoria_alvo_id` int DEFAULT NULL,
  `produtos_aplicaveis` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `data_inicio` date NOT NULL,
  `data_fim` date NOT NULL,
  `ativo` tinyint(1) DEFAULT '1',
  `quantidade_x` int DEFAULT '1',
  `quantidade_y` int DEFAULT '1',
  `quantidade_minima` int DEFAULT '1',
  `criado_por` int DEFAULT NULL,
  `data_criacao` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `produto_alvo_id` (`produto_alvo_id`),
  KEY `categoria_alvo_id` (`categoria_alvo_id`),
  KEY `criado_por` (`criado_por`)
) ENGINE=MyISAM AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `promocoes`
--

INSERT INTO `promocoes` (`id`, `nome`, `descricao`, `tipo`, `valor`, `produto_alvo_id`, `categoria_alvo_id`, `produtos_aplicaveis`, `data_inicio`, `data_fim`, `ativo`, `quantidade_x`, `quantidade_y`, `quantidade_minima`, `criado_por`, `data_criacao`) VALUES
(1, 'test', 'test', 'PERCENTUAL', 10.00, 2, 2, NULL, '0000-00-00', '0000-00-00', 0, 1, 1, 1, NULL, '2025-11-10 23:03:30'),
(2, 'Promoção Geral 10% OFF', 'Desconto de 10% em todos os produtos da loja', 'PERCENTUAL', 10.00, NULL, NULL, NULL, '2025-11-10', '2025-12-10', 0, 1, 1, 1, 1, '2025-11-10 23:04:37'),
(11, 'Desconto Produto B', 'Promoção especial', 'VALOR_FIXO', 2.00, 2, NULL, NULL, '2025-11-10', '2025-12-10', 1, 1, 1, 1, 1, '2025-11-10 23:12:39'),
(12, 'Promoção Categoria X', 'Desconto na categoria', 'PERCENTUAL', 15.00, NULL, 1, NULL, '2025-11-10', '2025-12-10', 0, 1, 1, 1, 1, '2025-11-10 23:12:39'),
(13, 'Leve 2 Pague 1', 'Promoção compre 2 leve 1', 'COMPRE_X_LEVE_Y', NULL, 3, NULL, NULL, '2025-11-10', '2025-12-10', 0, 2, 1, 1, 1, '2025-11-10 23:12:40'),
(14, 'Leve 3 Pague 2', 'Promoção compre 3 leve 2', 'COMPRE_X_LEVE_Y', NULL, 4, NULL, NULL, '2025-11-10', '2025-12-10', 0, 3, 2, 1, 1, '2025-11-10 23:12:40');

-- --------------------------------------------------------

--
-- Estrutura da tabela `promocoes_aplicadas`
--

DROP TABLE IF EXISTS `promocoes_aplicadas`;
CREATE TABLE IF NOT EXISTS `promocoes_aplicadas` (
  `id` int NOT NULL AUTO_INCREMENT,
  `venda_id` int NOT NULL,
  `promocao_id` int NOT NULL,
  `produto_id` int NOT NULL,
  `valor_desconto` decimal(10,2) NOT NULL,
  `quantidade` int NOT NULL,
  `data_aplicacao` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `venda_id` (`venda_id`),
  KEY `promocao_id` (`promocao_id`),
  KEY `produto_id` (`produto_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
CREATE TABLE IF NOT EXISTS `usuarios` (
  `id` int NOT NULL AUTO_INCREMENT,
  `numero_trabalhador` varchar(20) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `senha_hash` varchar(255) NOT NULL,
  `nivel_acesso` enum('OPERADOR','SUPERVISOR','ADMIN') DEFAULT 'OPERADOR',
  `ativo` tinyint(1) DEFAULT '1',
  `data_cadastro` datetime DEFAULT CURRENT_TIMESTAMP,
  `ultimo_login` datetime DEFAULT NULL,
  `criado_por` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `numero_trabalhador` (`numero_trabalhador`),
  KEY `criado_por` (`criado_por`)
) ENGINE=MyISAM AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Extraindo dados da tabela `usuarios`
--

INSERT INTO `usuarios` (`id`, `numero_trabalhador`, `nome`, `senha_hash`, `nivel_acesso`, `ativo`, `data_cadastro`, `ultimo_login`, `criado_por`) VALUES
(1, '00001', 'Administrador', '5994471abb01112afcc18159f6cc74b4f511b99806da59b3caf5a9c173cacfc5', 'ADMIN', 1, '2025-11-03 21:12:19', '2025-11-14 20:05:38', NULL),
(2, '00002', 'Supervisor João Silva', '5994471abb01112afcc18159f6cc74b4f511b99806da59b3caf5a9c173cacfc5', 'SUPERVISOR', 1, '2025-11-03 23:36:56', NULL, NULL),
(3, '00003', 'Operadora Maria Santos', '5994471abb01112afcc18159f6cc74b4f511b99806da59b3caf5a9c173cacfc5', 'OPERADOR', 1, '2025-11-03 23:36:56', '2025-11-14 21:13:54', NULL),
(4, '00004', 'Operador Pedro Oliveira', '5994471abb01112afcc18159f6cc74b4f511b99806da59b3caf5a9c173cacfc5', 'OPERADOR', 1, '2025-11-03 23:36:56', '2025-11-14 23:49:19', NULL),
(5, '00005', 'Supervisora Ana Costa', '5994471abb01112afcc18159f6cc74b4f511b99806da59b3caf5a9c173cacfc5', 'SUPERVISOR', 1, '2025-11-03 23:36:56', NULL, NULL),
(6, '00007', 'Paulo', '03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4', 'OPERADOR', 1, '2025-11-12 00:35:11', NULL, 1),
(7, '00006', 'Miguel ant', '03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4', 'SUPERVISOR', 1, '2025-11-12 00:35:41', NULL, 1),
(8, '00009', 'santos', '12345', 'SUPERVISOR', 1, '2025-11-13 19:52:18', NULL, NULL);

-- --------------------------------------------------------

--
-- Estrutura da tabela `vendas`
--

DROP TABLE IF EXISTS `vendas`;
CREATE TABLE IF NOT EXISTS `vendas` (
  `id` int NOT NULL AUTO_INCREMENT,
  `data_hora` datetime NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `forma_pagamento` text,
  `valor_pago` decimal(10,2) DEFAULT NULL,
  `troco` decimal(10,2) DEFAULT NULL,
  `operador_id` int NOT NULL,
  `supervisor_id` int DEFAULT NULL,
  `cliente_id` int DEFAULT NULL,
  `desconto` decimal(10,2) DEFAULT '0.00',
  `status` enum('FINALIZADA','CANCELADA','PENDENTE') DEFAULT 'FINALIZADA',
  `motivo_cancelamento` text,
  `cancelado_por` int DEFAULT NULL,
  `data_cancelamento` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `operador_id` (`operador_id`),
  KEY `supervisor_id` (`supervisor_id`),
  KEY `cliente_id` (`cliente_id`),
  KEY `cancelado_por` (`cancelado_por`)
) ENGINE=MyISAM AUTO_INCREMENT=70 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Extraindo dados da tabela `vendas`
--

INSERT INTO `vendas` (`id`, `data_hora`, `total`, `forma_pagamento`, `valor_pago`, `troco`, `operador_id`, `supervisor_id`, `cliente_id`, `desconto`, `status`, `motivo_cancelamento`, `cancelado_por`, `data_cancelamento`) VALUES
(1, '2025-11-04 14:55:48', 10.10, 'DINHEIRO: R$ 11.00', 11.00, 0.90, 1, NULL, NULL, 0.00, 'CANCELADA', 'erro', 1, '2025-11-04 14:58:36'),
(2, '2025-11-04 14:56:06', 10.10, 'CARTÃO DÉBITO: R$ 10.10', 10.10, 0.00, 1, NULL, NULL, 0.00, 'FINALIZADA', NULL, NULL, NULL),
(3, '2025-11-04 14:59:15', 21.90, 'CARTÃO DÉBITO: R$ 11254153.00', 11254153.00, 0.00, 1, NULL, NULL, 0.00, 'FINALIZADA', NULL, NULL, NULL),
(27, '2025-11-11 12:24:11', 1.66, 'DINHEIRO: R$ 2.00', 2.00, 0.34, 1, NULL, NULL, 1.42, 'FINALIZADA', NULL, NULL, NULL),
(28, '2025-11-11 15:00:59', 17.54, 'DINHEIRO: R$ 20.00', 20.00, 2.46, 1, NULL, 0, 3.58, 'FINALIZADA', NULL, NULL, NULL),
(29, '2025-11-11 15:57:20', 29.83, 'DINHEIRO: R$ 39.00', 39.00, 9.17, 1, NULL, NULL, 19.74, 'FINALIZADA', NULL, NULL, NULL),
(30, '2025-11-12 23:39:42', 175.10, 'DINHEIRO: R$ 176.00', 176.00, 0.90, 3, NULL, NULL, 10.00, 'FINALIZADA', NULL, NULL, NULL),
(31, '2025-11-12 23:40:46', 29.75, 'DINHEIRO: R$ 30.00', 30.00, 0.25, 3, NULL, NULL, 10.00, 'FINALIZADA', NULL, NULL, NULL),
(32, '2025-11-12 23:41:38', 68.10, 'DINHEIRO: R$ 70.00', 70.00, 1.90, 3, NULL, NULL, 4.80, 'FINALIZADA', NULL, NULL, NULL),
(33, '2025-11-12 23:42:53', 7.52, 'DINHEIRO: R$ 8.00', 8.00, 0.48, 3, NULL, NULL, 10.00, 'FINALIZADA', NULL, NULL, NULL),
(34, '2025-11-13 00:14:47', 337.40, 'DINHEIRO: R$ 340.00', 340.00, 2.60, 3, NULL, NULL, 10.00, 'FINALIZADA', NULL, NULL, NULL),
(35, '2025-11-13 00:17:32', 183.70, 'DINHEIRO: R$ 200.00', 200.00, 16.30, 3, NULL, NULL, 0.00, 'FINALIZADA', NULL, NULL, NULL),
(36, '2025-11-13 00:19:41', 24.60, 'CARTÃO CLIENTE: R$ 24.60', 24.60, 0.00, 3, NULL, NULL, 0.00, 'FINALIZADA', NULL, NULL, NULL),
(37, '2025-11-13 00:24:43', 72.52, 'DINHEIRO: R$ 80.00', 80.00, 7.48, 3, NULL, NULL, 17.79, 'FINALIZADA', NULL, NULL, NULL),
(38, '2025-11-13 00:37:05', 108.30, 'DINHEIRO: R$ 109.00', 109.00, 0.70, 3, NULL, NULL, 0.00, 'FINALIZADA', NULL, NULL, NULL),
(39, '2025-11-13 00:39:58', 18.00, 'DINHEIRO: R$ 18.00', 18.00, 0.00, 3, NULL, NULL, 8.00, 'FINALIZADA', NULL, NULL, NULL),
(40, '2025-11-13 00:52:38', 50.50, 'CARTÃO CLIENTE: R$ 50.50', 50.50, 0.00, 3, NULL, NULL, 6.00, 'FINALIZADA', NULL, NULL, NULL),
(41, '2025-11-13 00:53:26', 54.70, 'DINHEIRO: R$ 60.00', 60.00, 5.30, 3, NULL, NULL, 0.00, 'FINALIZADA', NULL, NULL, NULL),
(42, '2025-11-13 00:54:40', 20.70, 'DINHEIRO: R$ 21.00', 21.00, 0.30, 3, NULL, NULL, 0.00, 'FINALIZADA', NULL, NULL, NULL),
(43, '2025-11-13 00:55:21', 31.80, 'DINHEIRO: R$ 32.00', 32.00, 0.20, 3, NULL, NULL, 0.00, 'FINALIZADA', NULL, NULL, NULL),
(44, '2025-11-13 00:57:55', 16.70, 'DINHEIRO: R$ 17.00', 17.00, 0.30, 3, NULL, NULL, 0.00, 'FINALIZADA', NULL, NULL, NULL),
(45, '2025-11-13 00:58:25', 27.40, 'DINHEIRO: R$ 28.00', 28.00, 0.60, 3, NULL, NULL, 0.00, 'FINALIZADA', NULL, NULL, NULL),
(46, '2025-11-13 01:00:58', 33.70, 'DINHEIRO: R$ 34.00', 34.00, 0.30, 3, NULL, NULL, 0.00, 'FINALIZADA', NULL, NULL, NULL),
(47, '2025-11-13 01:01:56', 25.20, 'DINHEIRO: R$ 26.00', 26.00, 0.80, 3, NULL, NULL, 4.00, 'FINALIZADA', NULL, NULL, NULL),
(48, '2025-11-13 18:57:20', 73.60, 'DINHEIRO: R$ 74.00', 74.00, 0.40, 3, NULL, NULL, 8.00, 'FINALIZADA', NULL, NULL, NULL),
(49, '2025-11-13 18:58:14', 11.40, 'DINHEIRO: R$ 12.00', 12.00, 0.60, 3, NULL, NULL, 2.00, 'FINALIZADA', NULL, NULL, NULL),
(50, '2025-11-13 19:00:35', 63.90, 'CARTÃO CLIENTE: R$ 63.90', 63.90, 0.00, 3, NULL, NULL, 6.00, 'FINALIZADA', NULL, NULL, NULL),
(51, '2025-11-13 19:02:03', 56.10, 'CARTÃO CLIENTE: R$ 56.10', 56.10, 0.00, 3, NULL, NULL, 2.00, 'FINALIZADA', NULL, NULL, NULL),
(52, '2025-11-13 19:39:48', 45.70, 'DINHEIRO: R$ 46.00', 46.00, 0.30, 3, NULL, NULL, 0.00, 'FINALIZADA', NULL, NULL, NULL),
(53, '2025-11-13 20:17:18', 44.70, 'DINHEIRO: R$ 46.00', 46.00, 1.30, 3, NULL, NULL, 0.00, 'FINALIZADA', NULL, NULL, NULL),
(54, '2025-11-13 20:40:06', 34.30, 'DINHEIRO: R$ 35.00', 35.00, 0.70, 3, NULL, NULL, 0.00, 'FINALIZADA', NULL, NULL, NULL),
(55, '2025-11-13 21:48:56', 42.70, 'DINHEIRO: R$ 43.00', 43.00, 0.30, 3, NULL, NULL, 0.00, 'FINALIZADA', NULL, NULL, NULL),
(56, '2025-11-13 22:01:32', 87.80, 'DINHEIRO: R$ 88.00', 88.00, 0.20, 4, NULL, NULL, 0.00, 'FINALIZADA', NULL, NULL, NULL),
(57, '2025-11-13 22:01:54', 76.60, 'CARTÃO DÉBITO: R$ 76.60', 76.60, 0.00, 4, NULL, NULL, 0.00, 'FINALIZADA', NULL, NULL, NULL),
(58, '2025-11-13 22:02:29', 109.70, 'CARTÃO CLIENTE: R$ 109.70', 109.70, 0.00, 4, NULL, NULL, 0.00, 'FINALIZADA', NULL, NULL, NULL),
(59, '2025-11-13 22:03:48', 90.50, 'DINHEIRO: R$ 50.00, CARTÃO DÉBITO: R$ 40.50', 90.50, 0.00, 4, NULL, NULL, 0.00, 'FINALIZADA', NULL, NULL, NULL),
(60, '2025-11-13 23:04:36', 109.40, 'DINHEIRO: R$ 110.00', 110.00, 0.60, 4, NULL, NULL, 0.00, 'FINALIZADA', NULL, NULL, NULL),
(61, '2025-11-13 23:05:16', 27.60, 'CARTÃO DÉBITO: R$ 27.60', 27.60, 0.00, 4, NULL, NULL, 0.00, 'FINALIZADA', NULL, NULL, NULL),
(62, '2025-11-13 23:15:07', 48.60, 'DINHEIRO: R$ 50.00', 50.00, 1.40, 4, NULL, NULL, 0.00, 'FINALIZADA', NULL, NULL, NULL),
(63, '2025-11-13 23:48:16', 18.60, 'DINHEIRO: R$ 19.00', 19.00, 0.40, 4, NULL, NULL, 0.00, 'FINALIZADA', NULL, NULL, NULL),
(64, '2025-11-13 23:49:01', 236.10, 'DINHEIRO: R$ 237.00', 237.00, 0.90, 4, NULL, NULL, 2.00, 'FINALIZADA', NULL, NULL, NULL),
(65, '2025-11-13 23:49:51', 238.90, 'CARTÃO DÉBITO: R$ 238.90', 238.90, 0.00, 4, NULL, NULL, 0.00, 'FINALIZADA', NULL, NULL, NULL),
(66, '2025-11-14 20:28:50', 20.60, 'DINHEIRO: R$ 21.00', 21.00, 0.40, 3, NULL, NULL, 0.00, 'FINALIZADA', NULL, NULL, NULL),
(67, '2025-11-14 20:29:19', 24.60, 'CARTÃO DÉBITO: R$ 24.60', 24.60, 0.00, 4, NULL, NULL, 0.00, 'FINALIZADA', NULL, NULL, NULL),
(68, '2025-11-14 20:29:41', 29.70, 'DINHEIRO: R$ 30.00', 30.00, 0.30, 4, NULL, NULL, 0.00, 'FINALIZADA', NULL, NULL, NULL),
(69, '2025-11-14 20:30:05', 30.70, 'DINHEIRO: R$ 31.00', 31.00, 0.30, 3, NULL, NULL, 0.00, 'FINALIZADA', NULL, NULL, NULL);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
