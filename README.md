# AgroTech Solutions | Análise comercial com MySQL

Projeto acadêmico de auditoria e análise de uma base comercial do setor agropecuário. O projeto trata inconsistências, gera um relatório gerencial e calcula **10 KPIs** de disponibilidade, volume, preços, participação por fornecedor e concentração regional.

A análise cobre **janeiro a maio de 2025**. Após a limpeza, a base passou de **75 para 68 registros**, com **6 fornecedores** e **8 estados**.

## Arquivos do projeto

| Arquivo | Conteúdo |
| --- | --- |
| [agrotech full.sql](./agrotech%20full.sql) | Criação do banco e da tabela, carga inicial, tratamento, relatório gerencial e consultas dos 10 KPIs. |
| [AgroTech_KPIs_Atualizado.pptx](./AgroTech_KPIs_Atualizado.pptx) | Apresentação gerencial com os resultados dos 10 KPIs e a consulta MySQL do KPI 09 nas notas do slide 11. |

## Como executar

**Requisitos** — MySQL Server 8.0 ou superior, MySQL Workbench ou cliente equivalente e permissão para criar e popular o banco de testes.

1. Abra o arquivo `agrotech full.sql` em UTF-8 e conecte-se ao servidor MySQL.
2. Para reproduzir os números apresentados, fixe a comparação de texto como sensível a acentos. Na primeira execução em um ambiente sem o banco `agropecuaria_db`, use esta instrução no lugar do `CREATE DATABASE` inicial:

   ```sql
   CREATE DATABASE agropecuaria_db
       CHARACTER SET utf8mb4
       COLLATE utf8mb4_0900_as_ci;
   ```

   Isso preserva a diferença entre as grafias de um produto até a etapa de padronização. Uma comparação que ignore acentos pode remover o ID 56 durante a deduplicação.

3. Execute o script completo. A contagem após o INSERT deve indicar **75 registros**. Ao final, confira os **68 registros tratados**:

   ```sql
   SELECT COUNT(*) AS total_tratado
   FROM agropecuaria_db.tb_vendas_agro;
   ```

4. Para consultar novamente uma base já tratada, execute as seções **Parte 2 — Relatório gerencial** e **Parte 3 — KPIs**.

## Modelo de dados

A tabela `tb_vendas_agro` armazena um registro comercial por linha. Um produto pode aparecer em mais de um registro.

| Campo | Tipo | Significado |
| --- | --- | --- |
| `id` | `INT` | Chave primária do registro. |
| `produto` | `VARCHAR(100)` | Nome padronizado do produto. |
| `categoria` | `VARCHAR(50)` | Grupo do produto, como Grãos ou Defensivos. |
| `fornecedor` | `VARCHAR(100)` | Nome padronizado do fornecedor. |
| `estado` | `VARCHAR(50)` | UF associada ao registro, como PR ou MT. |
| `quantidade` | `INT` | Número de unidades associadas ao registro. |
| `valor_unitario` | `DECIMAL(10,2)` | Preço unitário em reais. |
| `data_venda` | `DATE` | Data de referência do registro comercial. |
| `estoque` | `BOOLEAN` | Disponibilidade comercial. `TRUE` indica disponível e `FALSE` indica indisponível. |

O **valor potencial do estoque** de uma linha é calculado por `quantidade × valor_unitario`.

## O que foi feito

- **Parte 1 — Tratamento.** O script exclui três duplicidades e quatro registros com datas incompatíveis, padroniza cadastros, corrige quatro preços e duas quantidades e aplica a regra comercial dos defensivos acima de R$ 800 por unidade.
- **Parte 2 — Relatório gerencial.** A base tratada tem 48 registros disponíveis e 20 indisponíveis. A Campo Verde lidera em número de registros (**16**) e Mato Grosso é a UF com mais registros (**14**). O valor potencial do estoque disponível totaliza **R$ 769.784,00**.
- **Parte 3 — Indicadores.** As consultas medem a disponibilidade comercial, quantificam volumes e valores e identificam concentrações por fornecedor, estado e categoria.

## Resultados dos KPIs

| Indicador | Como é calculado | Resultado na base tratada |
| --- | --- | --- |
| **KPI 01** — Taxa de disponibilidade comercial | Registros disponíveis ÷ total de registros. | **70,59%** (48 de 68) |
| **KPI 02** — Volume total disponível | Soma das quantidades com `estoque = TRUE`. | **5.681 unidades** |
| **KPI 03** — Valor potencial indisponível | Soma do valor potencial do estoque com `estoque = FALSE`. | **R$ 326.690,50** |
| **KPI 04** — Preço médio ponderado dos produtos disponíveis | Valor potencial do estoque disponível ÷ total de unidades disponíveis. | **R$ 135,50 por unidade** |
| **KPI 05** — Participação financeira por fornecedor | Valor potencial do estoque disponível do fornecedor ÷ total disponível em valor. | Campo Verde lidera com **43,52%** |
| **KPI 06** — Participação regional no volume disponível | Unidades disponíveis do estado ÷ total de unidades disponíveis. | PR **31,28%**, MT **26,58%** |
| **KPI 07** — Taxa de indisponibilidade por categoria | Registros indisponíveis da categoria ÷ total de registros da categoria. | Defensivos **50,00%**, sementes **44,44%** |
| **KPI 08** — Diversidade de produtos por fornecedor | Contagem de nomes distintos de produtos por fornecedor. | Campo Verde e NutriCampo, **10 produtos cada** |
| **KPI 09** — Volume total indisponível | Soma das quantidades com `estoque = FALSE`. | **1.706 unidades** |
| **KPI 10** — Volume total registrado | Soma das quantidades de janeiro a maio de 2025, incluindo todos os status. | **7.387 unidades** |

Os KPIs percentuais multiplicam a razão por 100. Nos KPIs 01 e 07, cada linha conta como um registro. Nos KPIs de volume, soma-se o número de unidades na coluna `quantidade`.

## Consultas MySQL dos KPIs

Execute as consultas após o tratamento da base, com o banco `agropecuaria_db` selecionado.

### KPI 01 — Taxa de disponibilidade comercial (%)

```sql
SELECT 100.0 * (
    SELECT COUNT(*)
    FROM tb_vendas_agro
    WHERE estoque = TRUE
) / COUNT(*) AS disponibilidade_pct
FROM tb_vendas_agro;
```

### KPI 02 — Volume total disponível

```sql
SELECT SUM(quantidade) AS unidades_disponiveis
FROM tb_vendas_agro
WHERE estoque = TRUE;
```

### KPI 03 — Valor potencial indisponível

```sql
SELECT SUM(quantidade * valor_unitario) AS valor_indisponivel
FROM tb_vendas_agro
WHERE estoque = FALSE;
```

### KPI 04 — Preço médio ponderado dos produtos disponíveis

```sql
SELECT SUM(quantidade * valor_unitario) / SUM(quantidade)
    AS preco_medio_ponderado
FROM tb_vendas_agro
WHERE estoque = TRUE;
```

### KPI 05 — Participação financeira por fornecedor (%)

```sql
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
```

### KPI 06 — Participação regional no volume disponível (%)

```sql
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
```

### KPI 07 — Taxa de indisponibilidade por categoria (%)

```sql
-- Dentro de SUM, estoque = FALSE vale 1 quando a condição é verdadeira.
SELECT categoria,
    100.0 * SUM(estoque = FALSE) / COUNT(*) AS indisponibilidade_pct
FROM tb_vendas_agro
GROUP BY categoria
ORDER BY indisponibilidade_pct DESC;
```

### KPI 08 — Diversidade de produtos por fornecedor

```sql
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
```

### KPI 09 — Volume total indisponível

```sql
SELECT SUM(quantidade) AS unidades_indisponiveis
FROM tb_vendas_agro
WHERE estoque = FALSE;
```

O resultado de **1.706 unidades** pode ser conferido pela diferença entre o **KPI 10** (7.387 unidades registradas) e o **KPI 02** (5.681 unidades disponíveis).

### KPI 10 — Volume total registrado (jan–mai de 2025)

```sql
-- Soma as quantidades do período, incluindo os registros indisponíveis.
SELECT SUM(quantidade) AS volume_total_registrado
FROM tb_vendas_agro
WHERE data_venda BETWEEN '2025-01-01' AND '2025-05-31';
```

## Conclusão gerencial

As **1.706 unidades indisponíveis** representam cerca de **23% do volume registrado**. Defensivos é um ponto de partida para investigar as causas da indisponibilidade, pois **50% dos registros da categoria** estavam indisponíveis. Para definir as prioridades, a AgroTech pode cruzar quantidade e valor potencial por produto e verificar quais casos podem ser regularizados para venda.

A Campo Verde concentra **43,52% do valor potencial disponível**. Acompanhar a disponibilidade desse fornecedor ajuda a entender mudanças na oferta comercial.
