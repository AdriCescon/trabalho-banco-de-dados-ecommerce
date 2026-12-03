-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Tempo de geração: 04/12/2026 às 06:44
-- Versão do servidor: 10.11.10-MariaDB-log
-- Versão do PHP: 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `adrielle`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `CATEGORIA`
--

CREATE TABLE `CATEGORIA` (
  `id_categoria` int(11) NOT NULL,
  `nome` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `CATEGORIA`
--

INSERT INTO `CATEGORIA` (`id_categoria`, `nome`) VALUES
(3, 'Áudio'),
(4, 'Monitores'),
(2, 'Notebooks'),
(1, 'Smartphones'),
(5, 'Smartwatches'),
(6, 'Tablets');

-- --------------------------------------------------------

--
-- Estrutura para tabela `CLIENTE`
--

CREATE TABLE `CLIENTE` (
  `cpf` char(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `data_nascimento` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `CLIENTE`
--

INSERT INTO `CLIENTE` (`cpf`, `nome`, `email`, `telefone`, `data_nascimento`) VALUES
('11122233344', 'Ana Laura Silva', 'ana@email.com', NULL, '1990-05-14'),
('12312312399', 'Roberto Alves', 'roberto@email.com', NULL, '1993-09-30'),
('22233344455', 'Fernanda Lima', 'fernanda@email.com', NULL, '2001-07-19'),
('44455566677', 'Daniel Oliveira', 'daniel@email.com', NULL, '1979-12-01'),
('45645645688', 'Lucas Pereira', 'lucas@email.com', NULL, '1995-02-25'),
('55566677788', 'Carlos Costa', 'carlos@email.com', NULL, '1985-10-22'),
('78978978977', 'Juliana Castro', 'juliana@email.com', NULL, '1982-08-04'),
('98798798711', 'Camila Martins', 'camila@email.com', NULL, '1988-11-12'),
('99988877766', 'Beatriz Souza', 'beatriz@email.com', NULL, '1998-03-08');

-- --------------------------------------------------------

--
-- Estrutura para tabela `ENDERECO`
--

CREATE TABLE `ENDERECO` (
  `cpf_cliente` char(11) NOT NULL,
  `rotulo` varchar(30) NOT NULL,
  `cep` char(9) NOT NULL,
  `logradouro` varchar(150) NOT NULL,
  `cidade` varchar(80) NOT NULL,
  `uf` char(2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `ENDERECO`
--

INSERT INTO `ENDERECO` (`cpf_cliente`, `rotulo`, `cep`, `logradouro`, `cidade`, `uf`) VALUES
('11122233344', 'Casa', '25800-000', 'Rua das Flores, 123', 'Três Rios', 'RJ'),
('11122233344', 'Trabalho', '25810-000', 'Av. Rio Novo, 500', 'Três Rios', 'RJ'),
('12312312399', 'Apto', '20040-002', 'Av. Rio Branco, 156', 'Rio de Janeiro', 'RJ'),
('22233344455', 'Casa', '90010-001', 'Av. Borges, 800', 'Porto Alegre', 'RS'),
('44455566677', 'Sítio', '80020-310', 'Estr. da Prata, 10', 'Curitiba', 'PR'),
('45645645688', 'Casa', '80240-031', 'Av. Sete, 2000', 'Curitiba', 'PR'),
('55566677788', 'Casa', '01000-000', 'Av. Paulista, 1000', 'São Paulo', 'SP'),
('78978978977', 'Trabalho', '90480-000', 'Av. Carlos Gomes, 400', 'Porto Alegre', 'RS'),
('98798798711', 'Casa', '32210-000', 'Rua Tapajós, 55', 'Contagem', 'MG'),
('99988877766', 'Casa', '30140-071', 'Rua da Bahia, 500', 'Belo Horizonte', 'MG');

-- --------------------------------------------------------

--
-- Estrutura para tabela `ITENS_PEDIDO`
--

CREATE TABLE `ITENS_PEDIDO` (
  `pedido_numero` int(11) NOT NULL,
  `produto_codigo` int(11) NOT NULL,
  `quantidade` int(11) NOT NULL,
  `preco_unitario` decimal(10,2) NOT NULL
) ;

--
-- Despejando dados para a tabela `ITENS_PEDIDO`
--

INSERT INTO `ITENS_PEDIDO` (`pedido_numero`, `produto_codigo`, `quantidade`, `preco_unitario`) VALUES
(1001, 101, 1, 7299.00),
(1002, 201, 1, 15499.00),
(1002, 302, 1, 1099.00),
(1003, 301, 2, 2199.00),
(1004, 502, 1, 9599.00),
(1005, 501, 1, 3299.00),
(1006, 602, 1, 1799.00),
(1006, 605, 2, 2199.00),
(1007, 703, 1, 8199.00),
(1008, 202, 1, 10599.00),
(1008, 705, 1, 14599.00),
(1009, 601, 1, 3999.00),
(1010, 303, 3, 2599.00);

-- --------------------------------------------------------

--
-- Estrutura para tabela `MARCA`
--

CREATE TABLE `MARCA` (
  `id_marca` int(11) NOT NULL,
  `nome` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `MARCA`
--

INSERT INTO `MARCA` (`id_marca`, `nome`) VALUES
(1, 'Apple'),
(3, 'Asus'),
(4, 'Dell'),
(8, 'Garmin'),
(7, 'JBL'),
(5, 'LG'),
(2, 'Samsung'),
(6, 'Sony');

-- --------------------------------------------------------

--
-- Estrutura para tabela `PEDIDO`
--

CREATE TABLE `PEDIDO` (
  `numero` int(11) NOT NULL,
  `data_compra` date NOT NULL,
  `cpf_cliente` char(11) NOT NULL,
  `rotulo_entrega` varchar(30) NOT NULL,
  `situacao` varchar(20) NOT NULL
) ;

--
-- Despejando dados para a tabela `PEDIDO`
--

INSERT INTO `PEDIDO` (`numero`, `data_compra`, `cpf_cliente`, `rotulo_entrega`, `situacao`) VALUES
(1001, '2026-11-01', '11122233344', 'Casa', 'Concluída'),
(1002, '2026-11-02', '55566677788', 'Casa', 'Enviado'),
(1003, '2026-11-03', '99988877766', 'Casa', 'Concluída'),
(1004, '2026-11-03', '44455566677', 'Sítio', 'Pendente'),
(1005, '2026-11-04', '22233344455', 'Casa', 'Concluída'),
(1006, '2026-11-04', '12312312399', 'Apto', 'Enviado'),
(1007, '2026-11-05', '98798798711', 'Casa', 'Concluída'),
(1008, '2026-11-05', '45645645688', 'Casa', 'Processando'),
(1009, '2026-11-06', '78978978977', 'Trabalho', 'Concluída'),
(1010, '2026-11-06', '11122233344', 'Trabalho', 'Pendente');

-- --------------------------------------------------------

--
-- Estrutura para tabela `PRODUTO`
--

CREATE TABLE `PRODUTO` (
  `codigo` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `preco` decimal(10,2) NOT NULL,
  `estoque` int(11) NOT NULL,
  `id_categoria` int(11) NOT NULL,
  `id_marca` int(11) NOT NULL
) ;

--
-- Despejando dados para a tabela `PRODUTO`
--

INSERT INTO `PRODUTO` (`codigo`, `nome`, `preco`, `estoque`, `id_categoria`, `id_marca`) VALUES
(101, 'iPhone 15 Pro', 7299.00, 15, 1, 1),
(102, 'iPhone 14', 4599.00, 20, 1, 1),
(103, 'Galaxy S24 Ultra', 8199.00, 10, 1, 2),
(104, 'Galaxy Z Fold 5', 11999.00, 5, 1, 2),
(105, 'Zenfone 10', 3899.00, 8, 1, 3),
(201, 'MacBook Pro M3', 15499.00, 8, 2, 1),
(202, 'Dell XPS 13', 10599.00, 10, 2, 4),
(203, 'ROG Zephyrus G14', 12999.00, 6, 2, 3),
(204, 'LG Gram 15', 8599.00, 14, 2, 5),
(205, 'Dell Inspiron 15', 3499.00, 30, 2, 4),
(301, 'AirPods Pro 2', 2199.00, 25, 3, 1),
(302, 'Galaxy Buds 2 Pro', 1099.00, 30, 3, 2),
(303, 'Sony WH-1000XM5', 2599.00, 18, 3, 6),
(304, 'JBL Flip 6', 599.00, 40, 3, 7),
(305, 'Charge 5 Essential', 899.00, 28, 3, 7),
(501, 'Monitor UltraSharp 27\"', 3299.00, 12, 4, 4),
(502, 'Odyssey G9', 9599.00, 5, 4, 2),
(503, 'UltraGear 27\" 144Hz', 1899.00, 18, 4, 5),
(504, 'Pro Display XDR', 45999.00, 2, 4, 1),
(505, 'Smart Monitor M8', 2599.00, 15, 4, 2),
(601, 'Apple Watch Series 9', 3999.00, 20, 5, 1),
(602, 'Galaxy Watch 6', 1799.00, 25, 5, 2),
(603, 'Forerunner 265', 3599.00, 12, 5, 8),
(604, 'Fenix 7 Pro', 6599.00, 7, 5, 8),
(605, 'Apple Watch SE', 2199.00, 22, 5, 1),
(701, 'iPad Pro 12.9\"', 9599.00, 10, 6, 1),
(702, 'iPad Air 5', 5499.00, 15, 6, 1),
(703, 'Galaxy Tab S9 Ultra', 8199.00, 8, 6, 2),
(704, 'Galaxy Tab A8', 1299.00, 35, 6, 2),
(705, 'ROG Flow Z13', 14599.00, 4, 6, 3);

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `CATEGORIA`
--
ALTER TABLE `CATEGORIA`
  ADD PRIMARY KEY (`id_categoria`),
  ADD UNIQUE KEY `nome` (`nome`);

--
-- Índices de tabela `CLIENTE`
--
ALTER TABLE `CLIENTE`
  ADD PRIMARY KEY (`cpf`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Índices de tabela `ENDERECO`
--
ALTER TABLE `ENDERECO`
  ADD PRIMARY KEY (`cpf_cliente`,`rotulo`);

--
-- Índices de tabela `ITENS_PEDIDO`
--
ALTER TABLE `ITENS_PEDIDO`
  ADD PRIMARY KEY (`pedido_numero`,`produto_codigo`),
  ADD KEY `fk_itens_produto` (`produto_codigo`);

--
-- Índices de tabela `MARCA`
--
ALTER TABLE `MARCA`
  ADD PRIMARY KEY (`id_marca`),
  ADD UNIQUE KEY `nome` (`nome`);

--
-- Índices de tabela `PEDIDO`
--
ALTER TABLE `PEDIDO`
  ADD PRIMARY KEY (`numero`),
  ADD KEY `fk_pedido_endereco` (`cpf_cliente`,`rotulo_entrega`);

--
-- Índices de tabela `PRODUTO`
--
ALTER TABLE `PRODUTO`
  ADD PRIMARY KEY (`codigo`),
  ADD KEY `fk_produto_categoria` (`id_categoria`),
  ADD KEY `fk_produto_marca` (`id_marca`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `CATEGORIA`
--
ALTER TABLE `CATEGORIA`
  MODIFY `id_categoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `MARCA`
--
ALTER TABLE `MARCA`
  MODIFY `id_marca` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de tabela `PEDIDO`
--
ALTER TABLE `PEDIDO`
  MODIFY `numero` int(11) NOT NULL AUTO_INCREMENT;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `ENDERECO`
--
ALTER TABLE `ENDERECO`
  ADD CONSTRAINT `fk_endereco_cliente` FOREIGN KEY (`cpf_cliente`) REFERENCES `CLIENTE` (`cpf`) ON DELETE CASCADE;

--
-- Restrições para tabelas `ITENS_PEDIDO`
--
ALTER TABLE `ITENS_PEDIDO`
  ADD CONSTRAINT `fk_itens_pedido` FOREIGN KEY (`pedido_numero`) REFERENCES `PEDIDO` (`numero`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_itens_produto` FOREIGN KEY (`produto_codigo`) REFERENCES `PRODUTO` (`codigo`);

--
-- Restrições para tabelas `PEDIDO`
--
ALTER TABLE `PEDIDO`
  ADD CONSTRAINT `fk_pedido_cliente` FOREIGN KEY (`cpf_cliente`) REFERENCES `CLIENTE` (`cpf`),
  ADD CONSTRAINT `fk_pedido_endereco` FOREIGN KEY (`cpf_cliente`,`rotulo_entrega`) REFERENCES `ENDERECO` (`cpf_cliente`, `rotulo`);

--
-- Restrições para tabelas `PRODUTO`
--
ALTER TABLE `PRODUTO`
  ADD CONSTRAINT `fk_produto_categoria` FOREIGN KEY (`id_categoria`) REFERENCES `CATEGORIA` (`id_categoria`),
  ADD CONSTRAINT `fk_produto_marca` FOREIGN KEY (`id_marca`) REFERENCES `MARCA` (`id_marca`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
