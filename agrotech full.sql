
-- =====================================================
-- PREPARACAO DA BASE
-- =====================================================

create database agropecuaria_db;
use agropecuaria_db;

create table tb_vendas_agro (
	id int primary key,
    produto varchar(100),
    categoria varchar(50),
    fornecedor varchar(100),
    estado varchar(50),
    quantidade int,
    valor_unitario decimal(10,2),
    data_venda date,
    estoque boolean
);

insert into tb_vendas_agro
(id, produto, categoria, fornecedor, estado, quantidade, valor_unitario, data_venda, estoque)
values
(1, 'Milho Safrinha', 'Grãos', 'AgroSul', 'PR', 120, 89.90, '2025-01-10', true),
(2, 'Soja Premium', 'Grãos', 'Campo Verde', 'MT', 200, 145.50, '2025-01-15', true),
(3, 'Ração Bovina 25kg', 'Rações', 'NutriCampo', 'SC', 80, 110.00, '2025-01-18', true),
(4, 'Fertilizante NPK', 'Fertilizantes', 'AgroMax', 'GO', 50, 320.75, '2025-01-22', false),
(5, 'Herbicida ForteMax', 'Defensivos', 'BioPlant', 'MS', 30, 450.00, '2025-01-25', true),
(6, 'Calcário Agrícola', 'Minerais', 'Solo Forte', 'PR', 300, 45.90, '2025-01-27', true),
(7, 'Semente de Trigo', 'Sementes', 'AgroSul', 'RS', 90, 99.99, '2025-02-01', false),
(8, 'Inseticida Power', 'Defensivos', 'Campo Verde', 'MT', 25, 599.00, '2025-02-03', true),
(9, 'Farelo de Soja', 'Rações', 'NutriCampo', 'SC', 110, 76.50, '2025-02-05', true),
(10, 'Adubo Orgânico', 'Fertilizantes', 'BioPlant', 'SP', 60, 180.00, '2025-02-08', true),
(11, 'Milheto', 'Sementes', 'AgroSul', 'GO', 70, 88.80, '2025-02-10', false),
(12, 'Sal Mineral Bovino', 'Minerais', 'NutriCampo', 'MG', 95, 67.40, '2025-02-12', true),
(13, 'Soja Convencional', 'Grãos', 'Campo Verde', 'MT', 180, 139.00, '2025-02-15', true),
(14, 'Ração Suína 20kg', 'Rações', 'NutriCampo', 'SC', 55, 98.00, '2025-02-17', false),
(15, 'Fungicida Max', 'Defensivos', 'AgroMax', 'PR', 22, 799.90, '2025-02-20', true),
(16, 'Semente de Aveia', 'Sementes', 'AgroSul', 'RS', 65, 72.30, '2025-02-22', true),
(17, 'Ureia Agrícola', 'Fertilizantes', 'Solo Forte', 'GO', 140, 210.00, '2025-02-25', true),
(18, 'Milho Híbrido', 'Grãos', 'Campo Verde', 'MS', 210, 155.90, '2025-03-01', false),
(19, 'Ração Equina', 'Rações', 'NutriCampo', 'SP', 40, 132.75, '2025-03-04', true),
(20, 'Herbicida Select', 'Defensivos', 'BioPlant', 'MT', 28, 499.90, '2025-03-06', true),
(21, 'Calcário Premium', 'Minerais', 'Solo Forte', 'PR', 310, 55.50, '2025-03-08', true),
(22, 'Semente de Pastagem', 'Sementes', 'AgroSul', 'GO', 85, 120.00, '2025-03-10', false),
(23, 'Soja Exportação', 'Grãos', 'Campo Verde', 'MT', 260, 160.00, '2025-03-12', true),
(24, 'Fertilizante Potássico', 'Fertilizantes', 'AgroMax', 'MS', 48, 420.00, '2025-03-14', true),
(25, 'Inseticida Ultra', 'Defensivos', 'BioPlant', 'SP', 18, 890.00, '2025-03-16', false),
(26, 'Ração Avícola', 'Rações', 'NutriCampo', 'SC', 130, 89.50, '2025-03-18', true),
(27, 'Milho Orgânico', 'Grãos', 'AgroSul', 'PR', 95, 110.00, '2025-03-20', true),
(28, 'Adubo Nitrogenado', 'Fertilizantes', 'Solo Forte', 'GO', 75, 275.00, '2025-03-22', true),
(29, 'Semente de Arroz', 'Sementes', 'Campo Verde', 'RS', 60, 140.00, '2025-03-24', false),
(30, 'Fungicida Premium', 'Defensivos', 'AgroMax', 'MT', 15, 950.00, '2025-03-26', true),
(31, 'Farelo Bovino', 'Rações', 'NutriCampo', 'MG', 120, 82.30, '2025-03-28', true),
(32, 'Soja Safra 2025', 'Grãos', 'Campo Verde', 'MS', 230, 150.00, '2025-03-30', false),
(33, 'Calcário Fino', 'Minerais', 'Solo Forte', 'PR', 340, 42.00, '2025-04-01', true),
(34, 'Herbicida AgroPlus', 'Defensivos', 'BioPlant', 'GO', 26, 620.00, '2025-04-03', true),
(35, 'Ração Premium Bovina', 'Rações', 'NutriCampo', 'SC', 88, 145.00, '2025-04-05', false),
(36, 'Semente de Feijão', 'Sementes', 'AgroSul', 'PR', 77, 115.90, '2025-04-07', true),
(37, 'Milho Tradicional', 'Grãos', 'Campo Verde', 'MT', 170, 100.00, '2025-04-10', true),
(38, 'Fertilizante Especial', 'Fertilizantes', 'AgroMax', 'SP', 54, 380.00, '2025-04-12', true),
(39, 'Inseticida Verde', 'Defensivos', 'BioPlant', 'MS', 19, 720.00, '2025-04-15', false),
(40, 'Sal Mineral Premium', 'Minerais', 'Solo Forte', 'MG', 105, 92.00, '2025-04-18', true),
(41, 'Ração Ovina', 'Rações', 'NutriCampo', 'RS', 66, 118.00, '2025-04-20', true),
(42, 'Soja Natural', 'Grãos', 'Campo Verde', 'GO', 190, 148.00, '2025-04-22', false),
(43, 'Semente Especial', 'Sementes', 'AgroSul', 'PR', 59, 132.50, '2025-04-24', true),
(44, 'Fungicida Rural', 'Defensivos', 'AgroMax', 'MT', 24, 845.00, '2025-04-26', true),
(45, 'Adubo Premium', 'Fertilizantes', 'Solo Forte', 'SC', 81, 299.90, '2025-04-28', false),
(46, 'Milho Exportação', 'Grãos', 'Campo Verde', 'MS', 250, 170.00, '2025-05-01', true),
(47, 'Ração Campo Forte', 'Rações', 'NutriCampo', 'GO', 74, 136.40, '2025-05-03', true),
(48, 'Calcário Rural', 'Minerais', 'Solo Forte', 'PR', 330, 48.90, '2025-05-05', false),
(49, 'Herbicida Platinum', 'Defensivos', 'BioPlant', 'SP', 17, 980.00, '2025-05-07', true),
(50, 'Semente Premium', 'Sementes', 'AgroSul', 'RS', 68, 155.00, '2025-05-10', true),
(51, 'Milho Safrinha', 'Grãos', 'AgroSul', 'PR', 120, 89.90, '2025-05-12', true),
(52, 'Soja Premium', 'Grãos', 'Campo Verde', 'MT', 200, 145.50, '2025-05-12', true),
(53, 'Ração Bovina 25kg', 'Rações', 'NutriCampo', 'SC', 80, 110.00, '2025-05-12', true),
(54, 'Milhho Safrinha', 'Grãos', 'AgroSul', 'PR', 95, 88.00, '2025-05-13', true),
(55, 'Sojjja Premium', 'Grãos', 'Campo Verde', 'MT', 180, 140.00, '2025-05-13', true),
(56, 'Racão Bovina 25kg', 'Rações', 'NutriCampo', 'SC', 70, 105.00, '2025-05-13', true),
(57, 'Fertilizanti NPK', 'Fertilizantes', 'AgroMax', 'GO', 45, 310.00, '2025-05-13', false),
(58, 'Insetcida Power', 'Defensivos', 'Campo Verde', 'MT', 20, 580.00, '2025-05-13', true),
(59, 'Milho Híbrido', 'Grãos', 'Campo Vrede', 'MS', 190, 150.00, '2025-05-14', true),
(60, 'Ração Equina', 'Rações', 'NutriCamp', 'SP', 38, 130.00, '2025-05-14', true),
(61, 'Herbicida Select', 'Defensivos', 'Bio Planti', 'MT', 27, 495.00, '2025-05-14', true),
(62, 'Soja Exportação', 'Grãos', 'Campo Verde', 'MT', 250, 1.99, '2025-05-15', true),
(63, 'Fungicida Premium', 'Defensivos', 'AgroMax', 'MT', 12, 99999.99, '2025-05-15', true),
(64, 'Calcário Premium', 'Minerais', 'Solo Forte', 'PR', 300, -45.00, '2025-05-15', true),
(65, 'Adubo Nitrogenado', 'Fertilizantes', 'Solo Forte', 'GO', 70, 0.00, '2025-05-15', true),
(66, 'Milho Tradicional', 'Grãos', 'Campo Verde', 'MT', -10, 100.00, '2025-05-16', true),
(67, 'Ração Ovina', 'Rações', 'NutriCampo', 'RS', 0, 118.00, '2025-05-16', true),
(68, 'Semente Especial', 'Sementes', 'AgroSul', 'PARANA', 59, 132.50, '2025-05-16', true),
(69, 'Herbicida Platinum', 'Defensivos', 'BioPlant', 'SÃO PAULO', 17, 980.00, '2025-05-16', true),
(70, 'Milho Exportação', 'Graos', 'Campo Verde', 'MS', 250, 170.00, '2025-05-17', true),
(71, 'Ração Campo Forte', 'Racao', 'NutriCampo', 'GO', 74, 136.40, '2025-05-17', true),
(72, 'Calcário Rural', 'Minerais', 'Solo Forte', 'PR', 330, 48.90, '2035-01-01', false),
(73, 'Semente Premium', 'Sementes', 'AgroSul', 'RS', 68, 155.00, '2028-12-30', true),
(74, 'XXXXX', 'ERRO', 'DESCONHECIDO', 'XX', -999, -500.00, '2040-01-01', false),
(75, 'TESTE PRODUTO', 'TESTE', 'TESTE', 'TT', 99999, 999999.99, '2099-01-01', true);

-- conferindo a carga (esperado: 75 registros)
select count(*) as total_registros from tb_vendas_agro;


-- =====================================================
-- PARTE 1 - LIMPEZA E TRATAMENTO DE DADOS
-- =====================================================

-- 01. Remocao de registros duplicados (preserva o menor id de cada produto)
select * from tb_vendas_agro
where produto in ('Milho Safrinha', 'Soja Premium', 'Ração Bovina 25kg')
and id not in (
	select id from (
		select min(id) as id
        from tb_vendas_agro
        where produto in ('Milho Safrinha', 'Soja Premium', 'Ração Bovina 25kg')
        group by produto
	) as t
);

delete from tb_vendas_agro
where produto in ('Milho Safrinha', 'Soja Premium', 'Ração Bovina 25kg')
and id not in (
	select id from (
		select min(id) as id
        from tb_vendas_agro
        where produto in ('Milho Safrinha', 'Soja Premium', 'Ração Bovina 25kg')
        group by produto
	) as t
);

-- 02. Padronizacao dos nomes dos produtos
select * from tb_vendas_agro
where produto in ('Milhho Safrinha', 'Sojjja Premium', 'Racão Bovina 25kg', 'Fertilizanti NPK', 'Insetcida Power');

update tb_vendas_agro
set produto = case produto
	when 'Milhho Safrinha' then 'Milho Safrinha'
    when 'Sojjja Premium' then 'Soja Premium'
    when 'Racão Bovina 25kg' then 'Ração Bovina 25kg'
    when 'Fertilizanti NPK' then 'Fertilizante NPK'
    when 'Insetcida Power' then 'Inseticida Power'
end
where produto in ('Milhho Safrinha', 'Sojjja Premium', 'Racão Bovina 25kg', 'Fertilizanti NPK', 'Insetcida Power');

-- 03. Padronizacao dos fornecedores
select * from tb_vendas_agro
where fornecedor in ('Campo Vrede', 'NutriCamp', 'Bio Planti');

update tb_vendas_agro
set fornecedor = case fornecedor
	when 'Campo Vrede' then 'Campo Verde'
    when 'NutriCamp' then 'NutriCampo'
    when 'Bio Planti' then 'BioPlant'
end
where fornecedor in ('Campo Vrede', 'NutriCamp', 'Bio Planti');

-- 04. Correcao dos valores unitarios

-- 04.1 Soja Exportacao (valor muito baixo)
select * from tb_vendas_agro
where produto = 'Soja Exportação'
and valor_unitario < 100;

update tb_vendas_agro
set valor_unitario = 160.00
where produto = 'Soja Exportação'
and valor_unitario < 100;

-- 04.2 Fungicida Premium (valor extremamente alto)
select * from tb_vendas_agro
where produto = 'Fungicida Premium'
and valor_unitario > 1000;

update tb_vendas_agro
set valor_unitario = 950.00
where produto = 'Fungicida Premium'
and valor_unitario > 1000;

-- 04.3 Calcario Premium (valor negativo)
select * from tb_vendas_agro
where produto = 'Calcário Premium'
and valor_unitario < 0;

update tb_vendas_agro
set valor_unitario = 55.50
where produto = 'Calcário Premium'
and valor_unitario < 0;

-- 04.4 Adubo Nitrogenado (valor zerado)
select * from tb_vendas_agro
where produto = 'Adubo Nitrogenado'
and valor_unitario = 0;

update tb_vendas_agro
set valor_unitario = 275.00
where produto = 'Adubo Nitrogenado'
and valor_unitario = 0;

-- 05. Correcao das quantidades

-- 05.1 Milho Tradicional (-10 para 170)
select * from tb_vendas_agro
where produto = 'Milho Tradicional'
and quantidade = -10;

update tb_vendas_agro
set quantidade = 170
where produto = 'Milho Tradicional'
and quantidade = -10;

-- 05.2 Racao Ovina (0 para 66)
select * from tb_vendas_agro
where produto = 'Ração Ovina'
and quantidade = 0;

update tb_vendas_agro
set quantidade = 66
where produto = 'Ração Ovina'
and quantidade = 0;

-- 06. Padronizacao dos estados
select * from tb_vendas_agro
where estado in ('PARANA', 'SÃO PAULO');

update tb_vendas_agro
set estado = case estado
	when 'PARANA' then 'PR'
    when 'SÃO PAULO' then 'SP'
end
where estado in ('PARANA', 'SÃO PAULO');

-- 07. Padronizacao das categorias
select * from tb_vendas_agro
where categoria in ('Graos', 'Racao');

update tb_vendas_agro
set categoria = case categoria
	when 'Graos' then 'Grãos'
    when 'Racao' then 'Rações'
end
where categoria in ('Graos', 'Racao');

-- 08. Exclusao de datas incompativeis (limite: 31/12/2025)
select * from tb_vendas_agro
where data_venda > '2025-12-31';

delete from tb_vendas_agro
where data_venda > '2025-12-31';

-- 09. Exclusao de registros de teste (esperado: nenhum registro encontrado)
select * from tb_vendas_agro
where produto in ('XXXXX', 'TESTE PRODUTO')
or categoria in ('ERRO', 'TESTE')
or fornecedor in ('DESCONHECIDO', 'TESTE');

delete from tb_vendas_agro
where produto in ('XXXXX', 'TESTE PRODUTO')
or categoria in ('ERRO', 'TESTE')
or fornecedor in ('DESCONHECIDO', 'TESTE');

-- 10. Bloqueio comercial de defensivos de alto valor
select * from tb_vendas_agro
where categoria = 'Defensivos'
and valor_unitario > 800;

update tb_vendas_agro
set estoque = false
where categoria = 'Defensivos'
and valor_unitario > 800;


-- =====================================================
-- PARTE 2 - RELATORIO GERENCIAL
-- =====================================================

-- 01. Produtos disponiveis
select
	count(*) as registros_disponiveis
from tb_vendas_agro
where estoque = true;

-- 02. Participacao dos fornecedores
select
	fornecedor,
    count(*) as qtd_registros
from tb_vendas_agro
group by fornecedor
order by qtd_registros desc, fornecedor asc;

-- 03. Produtos de maior valor unitario
select
	produto,
    categoria,
    valor_unitario,
    estado
from tb_vendas_agro
order by valor_unitario desc
limit 10;

-- 04. Valor medio por categoria
select
	categoria,
    round(avg(valor_unitario), 2) as valor_unitario_medio
from tb_vendas_agro
group by categoria;

-- 05. Distribuicao por estado
select
	estado,
    count(*) as qtd_registros
from tb_vendas_agro
group by estado
order by qtd_registros desc, estado asc;

-- 06. Sementes e graos disponiveis
select
	produto,
    categoria,
    quantidade,
    valor_unitario,
    estado
from tb_vendas_agro
where categoria in ('Sementes', 'Grãos')
and estoque = true;

-- 07. Produtos com grande quantidade armazenada
select
	produto,
    quantidade,
    estado
from tb_vendas_agro
where quantidade > 200
order by quantidade desc;

-- 08. Valor potencial do estoque disponivel
select
	round(sum(quantidade * valor_unitario), 2) as valor_potencial_disponivel
from tb_vendas_agro
where estoque = true;

-- 09. Produtos indisponiveis por categoria
select
	categoria,
    count(*) as qtd_indisponiveis
from tb_vendas_agro
where estoque = false
group by categoria
having count(*) >= 1
order by qtd_indisponiveis desc;

-- 10. Vendas entre marco e maio de 2025
select
	produto,
    categoria,
    data_venda,
    valor_unitario,
    estado
from tb_vendas_agro
where data_venda between '2025-03-01' and '2025-05-31'
order by data_venda asc;


-- PARTE 3 - KPIs

USE agropecuaria_db;

 -- KPI 01 - Taxa de disponibilidade comercial (%)
SELECT 100.0 * (
    SELECT COUNT(*)
    FROM tb_vendas_agro
    WHERE estoque = TRUE
) / COUNT(*) AS disponibilidade_pct
FROM tb_vendas_agro;

-- KPI 02 - Volume total disponível
SELECT SUM(quantidade) AS unidades_disponiveis
FROM tb_vendas_agro
WHERE estoque = TRUE;

-- KPI 03 - Valor potencial indisponível
SELECT SUM(quantidade * valor_unitario) AS valor_indisponivel
FROM tb_vendas_agro
WHERE estoque = FALSE;

-- KPI 04 - Preço médio ponderado dos produtos disponíveis
SELECT SUM(quantidade * valor_unitario) / SUM(quantidade)
    AS preco_medio_ponderado
FROM tb_vendas_agro
WHERE estoque = TRUE;

-- KPI 05 - Participação financeira por fornecedor (%)
SELECT fornecedor,
    100.0 * SUM(quantidade * valor_unitario) / (
        SELECT SUM(quantidade * valor_unitario)
        FROM tb_vendas_agro
        WHERE estoque = TRUE
    ) AS participacao_pct
FROM tb_vendas_agro
WHERE estoque = TRUE
GROUP BY fornecedor
ORDER BY participacao_pct DESC;

-- KPI 06 - Participação regional no volume disponível (%)
SELECT estado,
    100.0 * SUM(quantidade) / (
        SELECT SUM(quantidade)
        FROM tb_vendas_agro
        WHERE estoque = TRUE
    ) AS participacao_pct
FROM tb_vendas_agro
WHERE estoque = TRUE
GROUP BY estado
ORDER BY participacao_pct DESC;

-- KPI 07 - Taxa de indisponibilidade por categoria (%)
-- Dentro de SUM, estoque = FALSE vale 1 quando a condição é verdadeira.
SELECT categoria,
    100.0 * SUM(estoque = FALSE) / COUNT(*) AS indisponibilidade_pct
FROM tb_vendas_agro
GROUP BY categoria
ORDER BY indisponibilidade_pct DESC;

-- KPI 08 - Diversidade de produtos por fornecedor
-- A subconsulta agrupa cada par fornecedor/produto uma única vez.
-- Produtos sem nome ficam fora da contagem.
SELECT fornecedor, COUNT(produto) AS produtos_distintos
FROM (
    SELECT fornecedor, produto
    FROM tb_vendas_agro
    GROUP BY fornecedor, produto
) AS produtos_por_fornecedor
GROUP BY fornecedor
ORDER BY produtos_distintos DESC, fornecedor;

-- KPI 09 - Taxa de bloqueio comercial dos defensivos (%)
SELECT 100.0 * (
    SELECT COUNT(*)
    FROM tb_vendas_agro
    WHERE categoria = 'Defensivos'
      AND valor_unitario > 800
      AND estoque = FALSE
) / COUNT(*) AS bloqueio_pct
FROM tb_vendas_agro
WHERE categoria = 'Defensivos';

-- KPI 10 - Volume total registrado (jan-mai de 2025)
-- Soma as quantidades do período, incluindo os registros indisponíveis.
SELECT SUM(quantidade) AS volume_total_registrado
FROM tb_vendas_agro
WHERE data_venda BETWEEN '2025-01-01' AND '2025-05-31';
