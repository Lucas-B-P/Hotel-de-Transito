-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Tempo de geração: 24/07/2023 às 11:06
-- Versão do servidor: 10.5.19-MariaDB-0+deb11u2
-- Versão do PHP: 7.4.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `hto`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `acomodacao`
--

CREATE TABLE `acomodacao` (
  `idacomodacao` int(11) NOT NULL,
  `idtipoacomodacao` int(11) DEFAULT NULL,
  `nome` varchar(255) DEFAULT NULL,
  `numero` int(11) DEFAULT NULL,
  `valor` decimal(11,2) DEFAULT NULL,
  `capacidade` int(11) DEFAULT NULL,
  `descricao` varchar(255) DEFAULT NULL,
  `ativo` enum('s','n') DEFAULT NULL,
  `datag` date DEFAULT NULL,
  `horag` time DEFAULT NULL,
  `cor` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `acomodacao`
--

INSERT INTO `acomodacao` (`idacomodacao`, `idtipoacomodacao`, `nome`, `numero`, `valor`, `capacidade`, `descricao`, `ativo`, `datag`, `horag`, `cor`) VALUES
(1, 2, 'Acomodação-1', 1, 0.00, 4, 'valor diferente', 's', '2023-02-19', '14:31:54', ''),
(2, 2, 'Acomodação-2', 2, 35.00, 4, 'Sem descrição', 's', '2023-02-19', '15:04:43', '');

-- --------------------------------------------------------

--
-- Estrutura para tabela `adicionalconsumo`
--

CREATE TABLE `adicionalconsumo` (
  `idadicional` int(11) NOT NULL,
  `idconsumo` int(11) DEFAULT NULL,
  `motivo` varchar(255) DEFAULT NULL,
  `valor` decimal(11,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `categoriaestoque`
--

CREATE TABLE `categoriaestoque` (
  `idcategoria` int(11) NOT NULL,
  `nome` varchar(255) DEFAULT NULL,
  `ativo` enum('s','n') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `categoriaestoque`
--

INSERT INTO `categoriaestoque` (`idcategoria`, `nome`, `ativo`) VALUES
(1, 'Refrigerante Lata', 's'),
(2, 'Suco', 's'),
(3, 'Salgadinho', 's');

-- --------------------------------------------------------

--
-- Estrutura para tabela `cliente`
--

CREATE TABLE `cliente` (
  `idcliente` int(11) NOT NULL,
  `nome` varchar(255) DEFAULT NULL,
  `nomeg` varchar(30) NOT NULL,
  `pg` varchar(10) NOT NULL,
  `om` varchar(30) NOT NULL,
  `cpf` varchar(255) DEFAULT NULL,
  `idtmil` varchar(255) NOT NULL,
  `dtnasc` date DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `telefone` varchar(255) DEFAULT NULL,
  `estado` varchar(255) DEFAULT NULL,
  `cidade` varchar(255) DEFAULT NULL,
  `datag` date DEFAULT NULL,
  `ativo` enum('s','n') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `cliente`
--

INSERT INTO `cliente` (`idcliente`, `nome`, `nomeg`, `pg`, `om`, `cpf`, `idtmil`, `dtnasc`, `email`, `telefone`, `estado`, `cidade`, `datag`, `ativo`) VALUES
(1, 'Anderson Lucio', 'Lucio', '2º Sgt', 'Esqd Cmdo', '059.161.737-41', '040.201.885-8', '1989-01-20', 'andersonyvy1@gmail.com', '(67) 99999-9999', 'MS', 'Dourados', '2023-02-19', 's');

-- --------------------------------------------------------

--
-- Estrutura para tabela `consumo`
--

CREATE TABLE `consumo` (
  `idconsumo` int(11) NOT NULL,
  `idreserva` int(11) DEFAULT NULL,
  `valorestadia` decimal(11,2) DEFAULT NULL,
  `valoritens` decimal(11,2) DEFAULT NULL,
  `valoradicional` decimal(11,2) DEFAULT NULL,
  `status` enum('pendente','concluido') DEFAULT NULL,
  `datafechamento` date DEFAULT NULL,
  `horafechamento` time DEFAULT NULL,
  `valorfinal` decimal(11,2) DEFAULT NULL,
  `totaldesconto` decimal(11,2) DEFAULT NULL,
  `formapagamento` varchar(255) DEFAULT NULL,
  `comprovantepagamento` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `consumo`
--

INSERT INTO `consumo` (`idconsumo`, `idreserva`, `valorestadia`, `valoritens`, `valoradicional`, `status`, `datafechamento`, `horafechamento`, `valorfinal`, `totaldesconto`, `formapagamento`, `comprovantepagamento`) VALUES
(6, 6, 315.00, NULL, NULL, 'pendente', NULL, NULL, 315.00, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estrutura para tabela `enderecoestabelecimento`
--

CREATE TABLE `enderecoestabelecimento` (
  `idenderecoestabelecimento` int(11) NOT NULL,
  `logradouro` varchar(255) DEFAULT NULL,
  `numero` varchar(255) DEFAULT NULL,
  `complemento` varchar(255) DEFAULT NULL,
  `cidade` varchar(255) DEFAULT NULL,
  `bairro` varchar(255) DEFAULT NULL,
  `cep` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `enderecoestabelecimento`
--

INSERT INTO `enderecoestabelecimento` (`idenderecoestabelecimento`, `logradouro`, `numero`, `complemento`, `cidade`, `bairro`, `cep`) VALUES
(2, 'Avenida Guaicurus', '8000', '', 'Dourados', 'Zona Rural', '79823-490');

-- --------------------------------------------------------

--
-- Estrutura para tabela `estabelecimento`
--

CREATE TABLE `estabelecimento` (
  `idestabelecimento` int(11) NOT NULL,
  `cnpj` varchar(255) DEFAULT NULL,
  `razaosocial` varchar(255) DEFAULT NULL,
  `website` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `telefone` varchar(255) DEFAULT NULL,
  `celular` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `estabelecimento`
--

INSERT INTO `estabelecimento` (`idestabelecimento`, `cnpj`, `razaosocial`, `website`, `email`, `telefone`, `celular`) VALUES
(4, '', 'Hotel de Trânsito Misto Rural  (HTO)', 'https://4bdacmec.eb.mil.br/index.php/pt/hospedagem', 'htr@4bdacmec.eb.mil.br', '(67) 3416-9452', '(67) 99902-8466');

-- --------------------------------------------------------

--
-- Estrutura para tabela `estacionamento`
--

CREATE TABLE `estacionamento` (
  `idvaga` int(11) NOT NULL,
  `idacomodacao` int(11) DEFAULT NULL,
  `numero` int(11) DEFAULT NULL,
  `ativo` enum('s','n') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `estoque`
--

CREATE TABLE `estoque` (
  `iditem` int(11) NOT NULL,
  `item` varchar(255) DEFAULT NULL,
  `categoria` varchar(255) DEFAULT NULL,
  `quantidade` int(11) DEFAULT NULL,
  `valorunitario` decimal(11,2) DEFAULT NULL,
  `ativo` enum('s','n') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `estoque`
--

INSERT INTO `estoque` (`iditem`, `item`, `categoria`, `quantidade`, `valorunitario`, `ativo`) VALUES
(1, 'Coca', 'Refrigerante Lata', 95, 7.00, 's'),
(2, 'Prats', 'Suco', 50, 5.00, 's'),
(3, 'Fandangos', 'Salgadinho', 50, 10.00, 's');

-- --------------------------------------------------------

--
-- Estrutura para tabela `formapagamento`
--

CREATE TABLE `formapagamento` (
  `idformapagamento` int(11) NOT NULL,
  `nome` varchar(255) DEFAULT NULL,
  `ativo` enum('s','n') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `formapagamento`
--

INSERT INTO `formapagamento` (`idformapagamento`, `nome`, `ativo`) VALUES
(1, 'Dinheiro', 's'),
(2, 'Pix', 's'),
(3, 'Cartão', 's'),
(4, 'Chegue ', 's');

-- --------------------------------------------------------

--
-- Estrutura para tabela `frigobar`
--

CREATE TABLE `frigobar` (
  `idfrigobar` int(11) NOT NULL,
  `idacomodacao` int(11) DEFAULT NULL,
  `modelo` varchar(255) DEFAULT NULL,
  `patrimonio` varchar(255) DEFAULT NULL,
  `ativo` enum('s','n') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `frigobar`
--

INSERT INTO `frigobar` (`idfrigobar`, `idacomodacao`, `modelo`, `patrimonio`, `ativo`) VALUES
(1, 1, 'Frigobar', '001', 's');

-- --------------------------------------------------------

--
-- Estrutura para tabela `funcionario`
--

CREATE TABLE `funcionario` (
  `idlogin` int(11) NOT NULL,
  `nome` varchar(255) DEFAULT NULL,
  `login` varchar(255) DEFAULT NULL,
  `senha` varchar(255) DEFAULT NULL,
  `dtnascimento` date DEFAULT NULL,
  `cpf` varchar(255) DEFAULT NULL,
  `nivel` int(11) DEFAULT NULL,
  `ativo` enum('s','n') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `funcionario`
--

INSERT INTO `funcionario` (`idlogin`, `nome`, `login`, `senha`, `dtnascimento`, `cpf`, `nivel`, `ativo`) VALUES
(1, 'Administrador', 'admin', '$2y$10$/67uF2RsL.HfvIobnoecQ.6je/pI9LI/wLvzvp0cv7hq1RwHhlag.', '0000-00-00', '000.000.000-1', 1, 's'),
(2, 'Lincoln Moslaves Aranda', '023.028.221-02', '$2y$10$2UVu7SVMrAXDh5nKbko70uvnh5J511FmArQCk0QphDDxFRNCuR7ga', '1987-10-07', '023.028.221-02', 1, 's'),
(3, ' Leonardo da SIlva Filgueiras', '052.875.507-23', '$2y$10$z7u8TBcPr1JluxlpSegtnesI.ckaRRGCJS1o8zWm4v8CKGRk881Vm', '2023-07-23', '052.875.507-23', 1, 's');

-- --------------------------------------------------------

--
-- Estrutura para tabela `itemfrigobar`
--

CREATE TABLE `itemfrigobar` (
  `iditemfrigobar` int(11) NOT NULL,
  `idfrigobar` int(11) DEFAULT NULL,
  `iditem` int(11) DEFAULT NULL,
  `quantidade` int(11) DEFAULT NULL,
  `ativo` enum('s','n') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `itemfrigobar`
--

INSERT INTO `itemfrigobar` (`iditemfrigobar`, `idfrigobar`, `iditem`, `quantidade`, `ativo`) VALUES
(1, 1, 1, 3, 's');

-- --------------------------------------------------------

--
-- Estrutura para tabela `itensconsumidos`
--

CREATE TABLE `itensconsumidos` (
  `iditemconsumido` int(11) NOT NULL,
  `idconsumo` int(11) DEFAULT NULL,
  `iditem` int(11) DEFAULT NULL,
  `nome` varchar(255) DEFAULT NULL,
  `quantidade` int(11) DEFAULT NULL,
  `valortotal` decimal(11,2) DEFAULT NULL,
  `datag` date DEFAULT NULL,
  `horag` time DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `log`
--

CREATE TABLE `log` (
  `idlog` int(11) NOT NULL,
  `iduser` varchar(255) DEFAULT NULL,
  `acao` varchar(255) DEFAULT NULL,
  `obs` varchar(255) DEFAULT NULL,
  `tabela` varchar(255) DEFAULT NULL,
  `idtabela` varchar(255) DEFAULT NULL,
  `json` varchar(8000) DEFAULT NULL,
  `datag` date DEFAULT NULL,
  `horag` time DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `log`
--

INSERT INTO `log` (`idlog`, `iduser`, `acao`, `obs`, `tabela`, `idtabela`, `json`, `datag`, `horag`) VALUES
(1, '1', 'cadastro', 'Funcionário: <b>admin</b>, cadastrou uma forma de pagamento com nome: <b>Dinheiro</b>, no dia <b>12/05/2022</b> às <b>16:07:35</b>', 'formapagamento', '1', NULL, '2022-05-12', '16:07:35'),
(2, '1', 'cadastro', 'Funcionário: <b>admin</b>, cadastrou uma forma de pagamento com nome: <b>Pix</b>, no dia <b>12/05/2022</b> às <b>16:07:48</b>', 'formapagamento', '2', NULL, '2022-05-12', '16:07:48'),
(3, '1', 'cadastro', 'Funcionário: <b>admin</b>, cadastrou uma forma de pagamento com nome: <b>Cartão</b>, no dia <b>12/05/2022</b> às <b>16:08:00</b>', 'formapagamento', '3', NULL, '2022-05-12', '16:08:00'),
(4, '1', 'cadastro', 'Funcionário: <b>admin</b>, cadastrou uma forma de pagamento com nome: <b>Chegue </b>, no dia <b>12/05/2022</b> às <b>16:08:17</b>', 'formapagamento', '4', NULL, '2022-05-12', '16:08:17'),
(5, '1', 'cadastro', 'Funcionário: <b>admin</b>, cadastrou um tipo de acomodação com nome: <b>Suite</b>, no dia <b>19/02/2023</b> às <b>14:29:33</b>', 'tipoacomodacao', '1', NULL, '2023-02-19', '14:29:33'),
(6, '1', 'cadastro', 'Funcionário: <b>admin</b>, cadastrou um tipo de acomodação com nome: <b>Quarto</b>, no dia <b>19/02/2023</b> às <b>14:29:46</b>', 'tipoacomodacao', '2', NULL, '2023-02-19', '14:29:46'),
(7, '1', 'deletar', 'Funcionário: <b>admin</b>, cadastrou uma acomodação com nome: <b>Acomodação para S Ten/Sgt</b>, no dia <b>19/02/2023</b> às <b>14:31:54</b>', 'estacionamento', '1', NULL, '2023-02-19', '14:31:54'),
(8, '1', 'edição', 'Funcionário: <b>admin</b>, <b>editou</b> a acomodação: <b>Acomodação</b>, no dia <b>19/02/2023</b> às <b>14:34:31</b>', 'acomodacao', '1', NULL, '2023-02-19', '14:34:31'),
(9, '1', 'cadastro', 'Funcionário: <b>admin</b>, cadastrou uma categoria com nome: <b>Refrigerante Lata</b>, no dia <b>19/02/2023</b> às <b>14:35:06</b>', 'categoriaestoque', '1', NULL, '2023-02-19', '14:35:06'),
(10, '1', 'cadastro', 'Funcionário: <b>admin</b>, cadastrou uma categoria com nome: <b>Suco</b>, no dia <b>19/02/2023</b> às <b>14:35:12</b>', 'categoriaestoque', '2', NULL, '2023-02-19', '14:35:12'),
(11, '1', 'cadastro', 'Funcionário: <b>admin</b>, cadastrou uma categoria com nome: <b>Salgadinho</b>, no dia <b>19/02/2023</b> às <b>14:35:27</b>', 'categoriaestoque', '3', NULL, '2023-02-19', '14:35:27'),
(12, '1', 'cadastro', 'Funcionário: <b>admin</b>, cadastrou um item com nome: <b>Coca</b>, no dia <b>19/02/2023</b> às <b>14:36:21</b>', 'estoque', '1', NULL, '2023-02-19', '14:36:21'),
(13, '1', 'cadastro', 'Funcionário: <b>admin</b>, cadastrou um item com nome: <b>Prats</b>, no dia <b>19/02/2023</b> às <b>14:36:21</b>', 'estoque', '2', NULL, '2023-02-19', '14:36:21'),
(14, '1', 'cadastro', 'Funcionário: <b>admin</b>, cadastrou um item com nome: <b>Fandangos</b>, no dia <b>19/02/2023</b> às <b>14:36:21</b>', 'estoque', '3', NULL, '2023-02-19', '14:36:21'),
(15, '1', 'cadastro', 'Funcionário: <b>admin</b>, cadastrou um frigobar com patrimônio: <b>001</b>, no dia <b>19/02/2023</b> às <b>14:37:14</b>', 'frigobar', '1', NULL, '2023-02-19', '14:37:14'),
(16, '1', 'edição', 'Funcionário: <b>admin</b>, <b>editou</b> a acomodação: <b>Acomodação-1</b>, no dia <b>19/02/2023</b> às <b>14:37:25</b>', 'acomodacao', '1', NULL, '2023-02-19', '14:37:25'),
(17, '1', 'adicionar', 'Funcionário: <b>admin</b>, adicionou 2 Coca  ao frigobar Nº1, no dia <b>19/02/2023</b> às <b>14:37:59</b>', 'itemfrigobar', '1', NULL, '2023-02-19', '14:37:59'),
(18, '1', 'cadastro', 'Funcionário: <b>admin</b>, cadastrou o hóspede <b>Nº1</b> com nome: <b>Anderson Lucio</b>, no dia <b>19/02/2023</b> às <b>14:51:40</b>', 'cliente', '1', NULL, '2023-02-19', '14:51:40'),
(19, '1', 'cadastro', 'Funcionário: <b>admin</b>, realizou a reserva de <b>Nº 1</b> para o dia 19/02/2023 até 20/02/2023 na acomodação Nº1, no dia <b>19/02/2023</b> às <b>14:52:25</b>', 'reserva', '1', NULL, '2023-02-19', '14:52:25'),
(20, '1', 'checkin', 'Funcionário: <b>admin</b>, realizou o Check-in na reserva <b>Nº 1</b>, no dia <b>19/02/2023</b> às <b>14:53:49</b>', 'reserva', '1', '{\"idreserva\":\"1\",\"acao\":\"check-in\",\"nomefuncionario\":\"Administrador\",\"datacheckin\":\"2023-02-19\",\"horacheckin\":\"14:53:49\"}', '2023-02-19', '14:53:49'),
(21, '1', 'consumo adicional', 'Funcionário: <b>admin</b>, cadastrou um consumo adicinal à reserva de <b>Nº 1</b> , no dia <b>19/02/2023</b> às <b>14:55:20</b>', 'adicionalconsumo', '1', NULL, '0000-00-00', '14:55:20'),
(22, '1', 'checkout', 'Funcionário: <b>admin</b>, realizou o Check-out na reserva <b>Nº 1</b>, no dia <b>19/02/2023</b> às <b>14:55:32</b>', 'reserva', '1', '{\"idreserva\":\"1\",\"acao\":\"check-out\",\"nomefuncionario\":\"Administrador\",\"datacheckout\":\"2023-02-19\",\"horacheckout\":\"14:55:32\"}', '2023-02-19', '14:55:32'),
(23, '1', 'cadastro', 'Funcionário: <b>admin</b>, realizou a reserva de <b>Nº 2</b> para o dia 19/02/2023 até 21/02/2023 na acomodação Nº1, no dia <b>19/02/2023</b> às <b>14:58:31</b>', 'reserva', '2', NULL, '2023-02-19', '14:58:31'),
(24, '1', 'checkin', 'Funcionário: <b>admin</b>, realizou o Check-in na reserva <b>Nº 2</b>, no dia <b>19/02/2023</b> às <b>14:58:54</b>', 'reserva', '2', '{\"idreserva\":\"2\",\"acao\":\"check-in\",\"nomefuncionario\":\"Administrador\",\"datacheckin\":\"2023-02-19\",\"horacheckin\":\"14:58:54\"}', '2023-02-19', '14:58:54'),
(25, '1', 'consumo adicional', 'Funcionário: <b>admin</b>, cadastrou um consumo adicinal à reserva de <b>Nº 2</b> , no dia <b>19/02/2023</b> às <b>15:00:36</b>', 'adicionalconsumo', '2', NULL, '0000-00-00', '15:00:36'),
(26, '1', 'checkout', 'Funcionário: <b>admin</b>, realizou o Check-out na reserva <b>Nº 2</b>, no dia <b>19/02/2023</b> às <b>15:01:31</b>', 'reserva', '2', '{\"idreserva\":\"2\",\"acao\":\"check-out\",\"nomefuncionario\":\"Administrador\",\"datacheckout\":\"2023-02-19\",\"horacheckout\":\"15:01:31\"}', '2023-02-19', '15:01:31'),
(27, '1', 'deletar', 'Funcionário: <b>admin</b>, cadastrou uma acomodação com nome: <b>Acomodação-2</b>, no dia <b>19/02/2023</b> às <b>15:04:43</b>', 'estacionamento', '2', NULL, '2023-02-19', '15:04:43'),
(28, '1', 'cadastro', 'Funcionário: <b>admin</b>, realizou a reserva de <b>Nº 3</b> para o dia 21/02/2023 até 25/02/2023 na acomodação Nº1, no dia <b>19/02/2023</b> às <b>20:16:36</b>', 'reserva', '3', NULL, '2023-02-19', '20:16:36'),
(29, '1', 'cancelar', 'Funcionário: <b>admin</b>, cancelou a reserva <b>Nº 3</b>, no dia <b>19/02/2023</b> às <b>20:18:16</b>', 'reserva', '3', NULL, '2023-02-19', '20:18:16'),
(30, '1', 'cadastro', 'Funcionário: <b>admin</b>, realizou a reserva de <b>Nº 4</b> para o dia 19/02/2023 até 28/02/2023 na acomodação Nº2, no dia <b>19/02/2023</b> às <b>20:19:18</b>', 'reserva', '4', NULL, '2023-02-19', '20:19:18'),
(31, '1', 'cancelar', 'Funcionário: <b>admin</b>, cancelou a reserva <b>Nº 4</b>, no dia <b>19/02/2023</b> às <b>20:19:39</b>', 'reserva', '4', NULL, '2023-02-19', '20:19:39'),
(32, '1', 'cadastro', 'Funcionário: <b>admin</b>, realizou a reserva de <b>Nº 5</b> para o dia 19/02/2023 até 01/03/2023 na acomodação Nº2, no dia <b>19/02/2023</b> às <b>20:20:17</b>', 'reserva', '5', NULL, '2023-02-19', '20:20:17'),
(33, '1', 'cancelar', 'Funcionário: <b>admin</b>, cancelou a reserva <b>Nº 5</b>, no dia <b>19/02/2023</b> às <b>20:22:59</b>', 'reserva', '5', NULL, '2023-02-19', '20:22:59'),
(34, '1', 'edição de cliente', 'Funcionário: <b>admin</b>, <b>editou</b> a cliente <b>Nº1</b> : <b>Anderson Lucio</b>, no dia <b>19/02/2023</b> às <b>21:03:07</b>', 'cliente', '1', NULL, '2023-02-19', '21:03:07'),
(35, '1', 'cadastro', 'Funcionário: <b>admin</b>, realizou a reserva de <b>Nº 6</b> para o dia 19/02/2023 até 28/02/2023 na acomodação Nº2, no dia <b>19/02/2023</b> às <b>21:06:46</b>', 'reserva', '6', NULL, '2023-02-19', '21:06:46'),
(36, '1', 'checkin', 'Funcionário: <b>admin</b>, realizou o Check-in na reserva <b>Nº 6</b>, no dia <b>19/02/2023</b> às <b>21:06:57</b>', 'reserva', '6', '{\"idreserva\":\"6\",\"acao\":\"check-in\",\"nomefuncionario\":\"Administrador\",\"datacheckin\":\"2023-02-19\",\"horacheckin\":\"21:06:57\"}', '2023-02-19', '21:06:57');

-- --------------------------------------------------------

--
-- Estrutura para tabela `logacesso`
--

CREATE TABLE `logacesso` (
  `idlogacesso` int(11) NOT NULL,
  `idusuario` int(11) DEFAULT NULL,
  `ultimologin` datetime DEFAULT NULL,
  `ip` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `logacesso`
--

INSERT INTO `logacesso` (`idlogacesso`, `idusuario`, `ultimologin`, `ip`) VALUES
(1, 1, '2022-05-12 16:07:10', '187.111.196.232'),
(2, 1, '2023-02-19 14:27:31', '127.0.0.1'),
(3, 1, '2023-02-19 14:48:47', '127.0.0.1'),
(4, 1, '2023-02-19 15:01:43', '127.0.0.1'),
(5, 1, '2023-02-19 20:11:07', '127.0.0.1'),
(6, 1, '2023-02-19 20:39:36', '127.0.0.1'),
(7, 1, '2023-02-22 21:07:36', '127.0.0.1'),
(8, 1, '2023-02-22 21:07:59', '127.0.0.1'),
(9, 1, '2023-02-21 21:09:15', '127.0.0.1'),
(10, 1, '2023-02-25 20:30:26', '127.0.0.1'),
(11, 1, '2023-02-25 20:30:34', '127.0.0.1'),
(12, 1, '2023-03-30 10:56:09', '127.0.0.1'),
(13, 1, '2023-03-30 10:58:20', '127.0.0.1'),
(14, 1, '2023-03-30 11:03:57', '127.0.0.1'),
(15, 1, '2023-03-30 11:04:46', '127.0.0.1'),
(16, 1, '2023-07-24 10:28:58', '10.56.203.198'),
(17, 2, '2023-07-24 10:30:34', '10.56.203.198'),
(18, 2, '2023-07-24 10:54:28', '10.56.203.198'),
(19, 2, '2023-07-24 10:55:30', '10.56.203.198'),
(20, 2, '2023-07-24 10:56:24', '10.56.203.198'),
(21, 2, '2023-07-24 10:59:44', '10.56.203.198');

-- --------------------------------------------------------

--
-- Estrutura para tabela `logo`
--

CREATE TABLE `logo` (
  `idlogo` int(11) NOT NULL,
  `logoserver` varchar(255) DEFAULT NULL,
  `logonome` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `logo`
--

INSERT INTO `logo` (`idlogo`, `logoserver`, `logonome`) VALUES
(1, 'logo.png', 'logo.png');

-- --------------------------------------------------------

--
-- Estrutura para tabela `movestoque`
--

CREATE TABLE `movestoque` (
  `idmov` int(11) NOT NULL,
  `iditem` int(11) DEFAULT NULL,
  `tipo` enum('entrada','saida') DEFAULT NULL,
  `quantidade` int(11) DEFAULT NULL,
  `usuario` varchar(255) DEFAULT NULL,
  `motivo` enum('compra','venda','perda') DEFAULT NULL,
  `datag` date DEFAULT NULL,
  `horag` time DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `movestoque`
--

INSERT INTO `movestoque` (`idmov`, `iditem`, `tipo`, `quantidade`, `usuario`, `motivo`, `datag`, `horag`) VALUES
(1, 1, 'entrada', 100, 'admin', 'compra', '2023-02-19', '14:36:21'),
(2, 2, 'entrada', 50, 'admin', 'compra', '2023-02-19', '14:36:21'),
(3, 3, 'entrada', 50, 'admin', 'compra', '2023-02-19', '14:36:21'),
(4, 1, 'saida', 2, 'admin', 'venda', '2023-02-19', '14:54:33');

-- --------------------------------------------------------

--
-- Estrutura para tabela `reserva`
--

CREATE TABLE `reserva` (
  `idreserva` int(11) NOT NULL,
  `idacomodacao` int(11) DEFAULT NULL,
  `idcliente` int(11) DEFAULT NULL,
  `quantidadehospedes` int(11) DEFAULT NULL,
  `entradaprevista` date DEFAULT NULL,
  `saidaprevista` date DEFAULT NULL,
  `datacheckin` date DEFAULT NULL,
  `horacheckin` time DEFAULT NULL,
  `datacheckout` date DEFAULT NULL,
  `horacheckout` time DEFAULT NULL,
  `datag` date DEFAULT NULL,
  `horag` time DEFAULT NULL,
  `obs` varchar(255) DEFAULT NULL,
  `status` enum('p','c','i','f') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `reserva`
--

INSERT INTO `reserva` (`idreserva`, `idacomodacao`, `idcliente`, `quantidadehospedes`, `entradaprevista`, `saidaprevista`, `datacheckin`, `horacheckin`, `datacheckout`, `horacheckout`, `datag`, `horag`, `obs`, `status`) VALUES
(6, 2, 1, 3, '2023-02-19', '2023-02-28', '2023-02-19', '21:06:57', NULL, NULL, '2023-02-19', '21:06:46', '', 'i');

-- --------------------------------------------------------

--
-- Estrutura para tabela `tipoacomodacao`
--

CREATE TABLE `tipoacomodacao` (
  `idtipoac` int(11) NOT NULL,
  `nome` varchar(255) DEFAULT NULL,
  `ativo` enum('s','n') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `tipoacomodacao`
--

INSERT INTO `tipoacomodacao` (`idtipoac`, `nome`, `ativo`) VALUES
(1, 'Suite', 's'),
(2, 'Quarto', 's');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `acomodacao`
--
ALTER TABLE `acomodacao`
  ADD PRIMARY KEY (`idacomodacao`),
  ADD KEY `idtipoacomodacao` (`idtipoacomodacao`);

--
-- Índices de tabela `adicionalconsumo`
--
ALTER TABLE `adicionalconsumo`
  ADD PRIMARY KEY (`idadicional`),
  ADD KEY `idconsumo` (`idconsumo`);

--
-- Índices de tabela `categoriaestoque`
--
ALTER TABLE `categoriaestoque`
  ADD PRIMARY KEY (`idcategoria`);

--
-- Índices de tabela `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`idcliente`);

--
-- Índices de tabela `consumo`
--
ALTER TABLE `consumo`
  ADD PRIMARY KEY (`idconsumo`),
  ADD KEY `idreserva` (`idreserva`);

--
-- Índices de tabela `enderecoestabelecimento`
--
ALTER TABLE `enderecoestabelecimento`
  ADD PRIMARY KEY (`idenderecoestabelecimento`);

--
-- Índices de tabela `estabelecimento`
--
ALTER TABLE `estabelecimento`
  ADD PRIMARY KEY (`idestabelecimento`);

--
-- Índices de tabela `estacionamento`
--
ALTER TABLE `estacionamento`
  ADD PRIMARY KEY (`idvaga`);

--
-- Índices de tabela `estoque`
--
ALTER TABLE `estoque`
  ADD PRIMARY KEY (`iditem`);

--
-- Índices de tabela `formapagamento`
--
ALTER TABLE `formapagamento`
  ADD PRIMARY KEY (`idformapagamento`);

--
-- Índices de tabela `frigobar`
--
ALTER TABLE `frigobar`
  ADD PRIMARY KEY (`idfrigobar`),
  ADD KEY `idacomodacao` (`idacomodacao`);

--
-- Índices de tabela `funcionario`
--
ALTER TABLE `funcionario`
  ADD PRIMARY KEY (`idlogin`);

--
-- Índices de tabela `itemfrigobar`
--
ALTER TABLE `itemfrigobar`
  ADD PRIMARY KEY (`iditemfrigobar`),
  ADD KEY `idfrigobar` (`idfrigobar`),
  ADD KEY `iditem` (`iditem`);

--
-- Índices de tabela `itensconsumidos`
--
ALTER TABLE `itensconsumidos`
  ADD PRIMARY KEY (`iditemconsumido`),
  ADD KEY `idconsumo` (`idconsumo`);

--
-- Índices de tabela `log`
--
ALTER TABLE `log`
  ADD PRIMARY KEY (`idlog`);

--
-- Índices de tabela `logacesso`
--
ALTER TABLE `logacesso`
  ADD PRIMARY KEY (`idlogacesso`);

--
-- Índices de tabela `logo`
--
ALTER TABLE `logo`
  ADD PRIMARY KEY (`idlogo`);

--
-- Índices de tabela `movestoque`
--
ALTER TABLE `movestoque`
  ADD PRIMARY KEY (`idmov`),
  ADD KEY `iditem` (`iditem`);

--
-- Índices de tabela `reserva`
--
ALTER TABLE `reserva`
  ADD PRIMARY KEY (`idreserva`),
  ADD KEY `idacomodacao` (`idacomodacao`),
  ADD KEY `idcliente` (`idcliente`);

--
-- Índices de tabela `tipoacomodacao`
--
ALTER TABLE `tipoacomodacao`
  ADD PRIMARY KEY (`idtipoac`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `acomodacao`
--
ALTER TABLE `acomodacao`
  MODIFY `idacomodacao` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `adicionalconsumo`
--
ALTER TABLE `adicionalconsumo`
  MODIFY `idadicional` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `categoriaestoque`
--
ALTER TABLE `categoriaestoque`
  MODIFY `idcategoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `cliente`
--
ALTER TABLE `cliente`
  MODIFY `idcliente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `consumo`
--
ALTER TABLE `consumo`
  MODIFY `idconsumo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `enderecoestabelecimento`
--
ALTER TABLE `enderecoestabelecimento`
  MODIFY `idenderecoestabelecimento` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `estabelecimento`
--
ALTER TABLE `estabelecimento`
  MODIFY `idestabelecimento` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `estacionamento`
--
ALTER TABLE `estacionamento`
  MODIFY `idvaga` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `estoque`
--
ALTER TABLE `estoque`
  MODIFY `iditem` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `formapagamento`
--
ALTER TABLE `formapagamento`
  MODIFY `idformapagamento` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `frigobar`
--
ALTER TABLE `frigobar`
  MODIFY `idfrigobar` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `funcionario`
--
ALTER TABLE `funcionario`
  MODIFY `idlogin` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `itemfrigobar`
--
ALTER TABLE `itemfrigobar`
  MODIFY `iditemfrigobar` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `itensconsumidos`
--
ALTER TABLE `itensconsumidos`
  MODIFY `iditemconsumido` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `log`
--
ALTER TABLE `log`
  MODIFY `idlog` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT de tabela `logacesso`
--
ALTER TABLE `logacesso`
  MODIFY `idlogacesso` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT de tabela `logo`
--
ALTER TABLE `logo`
  MODIFY `idlogo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `movestoque`
--
ALTER TABLE `movestoque`
  MODIFY `idmov` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `reserva`
--
ALTER TABLE `reserva`
  MODIFY `idreserva` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `tipoacomodacao`
--
ALTER TABLE `tipoacomodacao`
  MODIFY `idtipoac` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `acomodacao`
--
ALTER TABLE `acomodacao`
  ADD CONSTRAINT `acomodacao_ibfk_1` FOREIGN KEY (`idtipoacomodacao`) REFERENCES `tipoacomodacao` (`idtipoac`);

--
-- Restrições para tabelas `adicionalconsumo`
--
ALTER TABLE `adicionalconsumo`
  ADD CONSTRAINT `adicionalconsumo_ibfk_1` FOREIGN KEY (`idconsumo`) REFERENCES `consumo` (`idconsumo`);

--
-- Restrições para tabelas `consumo`
--
ALTER TABLE `consumo`
  ADD CONSTRAINT `consumo_ibfk_1` FOREIGN KEY (`idreserva`) REFERENCES `reserva` (`idreserva`);

--
-- Restrições para tabelas `frigobar`
--
ALTER TABLE `frigobar`
  ADD CONSTRAINT `frigobar_ibfk_1` FOREIGN KEY (`idacomodacao`) REFERENCES `acomodacao` (`idacomodacao`);

--
-- Restrições para tabelas `itemfrigobar`
--
ALTER TABLE `itemfrigobar`
  ADD CONSTRAINT `itemfrigobar_ibfk_1` FOREIGN KEY (`idfrigobar`) REFERENCES `frigobar` (`idfrigobar`),
  ADD CONSTRAINT `itemfrigobar_ibfk_2` FOREIGN KEY (`iditem`) REFERENCES `estoque` (`iditem`);

--
-- Restrições para tabelas `itensconsumidos`
--
ALTER TABLE `itensconsumidos`
  ADD CONSTRAINT `itensconsumidos_ibfk_1` FOREIGN KEY (`idconsumo`) REFERENCES `consumo` (`idconsumo`);

--
-- Restrições para tabelas `movestoque`
--
ALTER TABLE `movestoque`
  ADD CONSTRAINT `movestoque_ibfk_1` FOREIGN KEY (`iditem`) REFERENCES `estoque` (`iditem`);

--
-- Restrições para tabelas `reserva`
--
ALTER TABLE `reserva`
  ADD CONSTRAINT `reserva_ibfk_1` FOREIGN KEY (`idacomodacao`) REFERENCES `acomodacao` (`idacomodacao`),
  ADD CONSTRAINT `reserva_ibfk_2` FOREIGN KEY (`idcliente`) REFERENCES `cliente` (`idcliente`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
