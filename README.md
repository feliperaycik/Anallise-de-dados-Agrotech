# AgroTech Solutions | Auditoria e indicadores comerciais

## Visão geral

O projeto audita a base comercial da AgroTech Solutions e usa SQL para analisar disponibilidade, quantidade, preços e concentração do portfólio. A base tratada tem **68 registros**, de janeiro a maio de 2025.

**Integrantes:** [preencher com os nomes do grupo].

1. **Parte 1 — Tratamento dos dados.** Identificação de inconsistências, padronização de cadastros, correção de preços e quantidades, exclusão de registros inválidos e aplicação da regra de bloqueio comercial de defensivos.
2. **Parte 2 — Relatório gerencial.** Consultas sobre disponibilidade, concentração de registros, preços, quantidades e valor potencial do estoque.
3. **Parte 3 — Indicadores.** Cálculo e interpretação de dez KPIs sobre a base tratada.

## Como executar

Use **MySQL Server 8.0 ou superior**, uma conexão pelo **MySQL Workbench** ou cliente equivalente e um usuário com permissão para criar o banco e a tabela, inserir, consultar, atualizar e excluir registros nesse banco.

1. Abra o arquivo **`agrotech full.sql`**, em UTF-8. Ele cria o banco `agropecuaria_db` e a tabela, insere os 75 registros originais, aplica o tratamento e executa o relatório gerencial e os dez KPIs.
2. Use um ambiente de trabalho em que o banco ainda possa ser criado. Na primeira execução, substitua a instrução inicial `CREATE DATABASE agropecuaria_db;` pela versão abaixo. Ela fixa uma comparação de texto sensível a acentos, necessária para reproduzir o tratamento usado nos resultados.

```sql
CREATE DATABASE agropecuaria_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_0900_as_ci;
```

   A comparação com `utf8mb4_0900_ai_ci` pode igualar `Racão Bovina 25kg` e `Ração Bovina 25kg`. Nesse caso, o ID 56 pode ser excluído antes da correção do nome, deixando 67 registros. [Convenções de collation do MySQL](https://dev.mysql.com/doc/refman/8.0/en/charset-collation-names.html)
3. Execute o arquivo inteiro, do início ao fim. A primeira contagem deve retornar **75**. Após a limpeza, confira se a consulta abaixo retorna **68 registros**. Se a base já estiver tratada, execute apenas as consultas das Partes 2 e 3 para rever os resultados.

```sql
SELECT COUNT(*) AS total_tratado
FROM agropecuaria_db.tb_vendas_agro;
```

## Dicionário de dados

A tabela `tb_vendas_agro` reúne os registros comerciais do portfólio. Cada linha registra um produto, sua categoria, fornecedor e estado, a quantidade associada, o preço unitário, a data e a situação de disponibilidade comercial. Um mesmo produto pode aparecer em várias linhas.

As regras de padronização e validação abaixo pertencem ao tratamento. O DDL declara `id` como chave primária e permite `NULL` nas demais colunas.

| Coluna | Tipo no MySQL | Descrição e regra | Exemplo da base tratada |
|---|---|---|---|
| `id` | `INT` | Identificador único da linha. Chave primária; valor obrigatório. | `63` |
| `produto` | `VARCHAR(100)` | Nome do produto. O tratamento corrige grafias identificadas na auditoria. | `Fungicida Premium` |
| `categoria` | `VARCHAR(50)` | Grupo do produto. A base tratada usa Defensivos, Fertilizantes, Grãos, Minerais, Rações e Sementes. | `Defensivos` |
| `fornecedor` | `VARCHAR(100)` | Empresa fornecedora. Variações de grafia identificadas foram padronizadas. | `AgroMax` |
| `estado` | `VARCHAR(50)` | UF do registro. A base tratada usa siglas de duas letras. | `MT` |
| `quantidade` | `INT` | Número de unidades associadas à linha. Os casos identificados de quantidade negativa e zero foram corrigidos. | `12` unidades |
| `valor_unitario` | `DECIMAL(10,2)` | Preço por unidade, em reais. O tratamento corrige os preços inválidos ou atípicos identificados. | `950.00` (R$ 950,00) |
| `data_venda` | `DATE` | Data associada ao registro comercial, no formato `AAAA-MM-DD`. O tratamento exclui datas posteriores a 31/12/2025. | `2025-05-15` |
| `estoque` | `BOOLEAN` | Disponibilidade comercial. `TRUE` (1) indica disponível; `FALSE` (0), indisponível. A regra do projeto marca defensivos acima de R$ 800 por unidade como indisponíveis. | `FALSE` |

No exemplo do ID 63, há **12 unidades registradas** em **15/05/2025**. Como o produto é um defensivo com preço unitário de R$ 950,00, sua disponibilidade é `FALSE`. As 12 unidades entram no volume total registrado e ficam fora do volume disponível. A presença de uma `data_venda` indica a data da linha comercial. Para afirmar que houve uma venda efetiva, seria preciso uma informação de confirmação da operação.

## Resultados do tratamento e do relatório gerencial

### Parte 1 — Tratamento

- A carga passou de **75 para 68 registros**. A primeira limpeza removeu **3 duplicidades identificadas** (IDs 51 a 53), preservando o menor ID entre os registros comparados. O filtro de datas incompatíveis retirou **4 registros** (IDs 72 a 75), incluindo os dois registros de teste.
- A padronização corrigiu grafias de produtos, fornecedores, estados e categorias. Exemplos incluem `Campo Vrede` → `Campo Verde`, `PARANA` → `PR` e `Graos` → `Grãos`.
- Foram corrigidos **4 preços unitários** e **2 quantidades**. O Fungicida Premium do ID 63 passou de R$ 99.999,99 para R$ 950,00. A quantidade do Milho Tradicional do ID 66 passou de −10 para 170.
- A regra comercial alcançou **6 defensivos** acima de R$ 800 por unidade. Cinco passaram de disponíveis a indisponíveis e um já estava indisponível.

### Parte 2 — Relatório gerencial

| Consulta do relatório | Resultado na base tratada |
|---|---|
| Disponibilidade comercial | **48 registros disponíveis** e **20 indisponíveis**. |
| Registros por fornecedor | Campo Verde **16**, NutriCampo **14**, AgroSul **11**, Solo Forte **10**, BioPlant **9** e AgroMax **8**. Campo Verde e NutriCampo somam **30 de 68 registros**. |
| Registros por estado | MT **14**, PR **12**, GO **11**, MS **8**, SC **7**, SP **7**, RS **6** e MG **3**. Mato Grosso lidera em número de registros. |
| Maiores valores unitários | Herbicida Platinum **R$ 980,00** e Fungicida Premium **R$ 950,00**. |
| Valor unitário médio por categoria | Defensivos tiveram a maior média simples, **R$ 739,91**. Minerais tiveram a menor, **R$ 58,17**. |
| Sementes e grãos disponíveis | **18 registros** atendem aos dois filtros da consulta. |
| Quantidades acima de 200 unidades | **11 registros**. O maior tem **340 unidades** de Calcário Fino, no PR. |
| Valor potencial do estoque disponível | **R$ 769.784,00**. |
| Indisponíveis por categoria | Defensivos **7**, sementes **4**, grãos **3**, fertilizantes **3**, rações **2** e minerais **1**. |
| Registros datados de março a maio | **51 registros** nesse intervalo. |

## Catálogo e resultados dos 10 KPIs

Todos os indicadores consultam a tabela tratada `tb_vendas_agro`. A expressão **valor potencial do estoque** corresponde a `quantidade × valor_unitario` por linha. Os totais somam esse produto para as linhas que atendem aos filtros.

**Divisão por zero.** As consultas de percentual usam diretamente o operador `/`, sem proteção explícita. Em um `SELECT` do MySQL, a divisão por zero devolve `NULL` e pode gerar aviso conforme o modo SQL. Quando um indicador agrupado fica sem linhas após o filtro, a consulta devolve zero linhas. Nos resultados abaixo, os percentuais são exibidos com duas casas decimais. [Modos SQL do MySQL](https://dev.mysql.com/doc/refman/8.0/en/sql-mode.html#sqlmode_error_for_division_by_zero)

### KPI 01 - Taxa de disponibilidade comercial (%)

- **Objetivo** — Medir a parcela dos registros liberada para comercialização.
- **Colunas** — `estoque`. O total usa `COUNT(*)`.
- **Regra de cálculo** — Numerador: 48 registros com `estoque = TRUE`. Denominador: 68 registros da tabela. Divide o numerador pelo denominador e multiplica por 100.
- **Filtros e agrupamento** — `estoque = TRUE` apenas no numerador.
- **Unidade** — % de registros.
- **Resultado** — **70,59%**.
- **Interpretação gerencial** — Cerca de sete em cada dez registros estavam liberados para comercialização.

### KPI 02 - Volume total disponível

- **Objetivo** — Quantificar as unidades liberadas para comercialização.
- **Colunas** — `quantidade`, `estoque`.
- **Regra de cálculo** — Soma de `quantidade` das linhas selecionadas.
- **Filtros e agrupamento** — `estoque = TRUE`.
- **Unidade** — Unidades.
- **Resultado** — **5.681 unidades**.
- **Interpretação gerencial** — Mostra o volume disponível para planejamento comercial.

### KPI 03 - Valor potencial indisponível

- **Objetivo** — Dimensionar o valor potencial do estoque associado aos registros indisponíveis.
- **Colunas** — `quantidade`, `valor_unitario`, `estoque`.
- **Regra de cálculo** — Soma do valor potencial do estoque de cada linha, calculado por `quantidade × valor_unitario`.
- **Filtros e agrupamento** — `estoque = FALSE`.
- **Unidade** — Reais (R$).
- **Resultado** — **R$ 326.690,50**.
- **Interpretação gerencial** — Quantifica o valor potencial a investigar ao revisar a indisponibilidade comercial.

### KPI 04 - Preço médio ponderado dos produtos disponíveis

- **Objetivo** — Estimar o preço médio por unidade disponível, ponderado pela quantidade.
- **Colunas** — `quantidade`, `valor_unitario`, `estoque`.
- **Regra de cálculo** — Soma do valor potencial do estoque disponível (R$ 769.784,00) dividida pelo volume disponível (5.681 unidades). Um denominador igual a zero devolve `NULL`.
- **Filtros e agrupamento** — `estoque = TRUE` em ambas as somas.
- **Unidade** — Reais por unidade.
- **Resultado** — **R$ 135,50 por unidade**.
- **Interpretação gerencial** — Oferece uma referência de preço que leva em conta o volume de cada registro.

### KPI 05 - Participação financeira por fornecedor (%)

- **Objetivo** — Identificar a concentração do valor potencial do estoque disponível por fornecedor.
- **Colunas** — `fornecedor`, `quantidade`, `valor_unitario`, `estoque`.
- **Regra de cálculo** — Numerador: soma do valor potencial do estoque disponível de cada fornecedor. Denominador: soma do valor potencial do estoque disponível de todos os fornecedores (R$ 769.784,00). Divide e multiplica por 100.
- **Filtros e agrupamento** — `estoque = TRUE` nas duas somas. A consulta externa agrupa por fornecedor.
- **Unidade** — % do valor potencial do estoque disponível.
- **Resultado** — Campo Verde **43,52%**, Solo Forte **18,30%**, NutriCampo **12,79%**, AgroSul **9,02%**, BioPlant **8,81%**, AgroMax **7,57%**.
- **Interpretação gerencial** — Campo Verde concentra mais de dois quintos do valor potencial do estoque disponível.

### KPI 06 - Participação regional no volume disponível (%)

- **Objetivo** — Identificar os estados com maior participação no volume disponível.
- **Colunas** — `estado`, `quantidade`, `estoque`.
- **Regra de cálculo** — Numerador: unidades disponíveis de cada estado. Denominador: total de unidades disponíveis em todos os estados (5.681). Divide e multiplica por 100.
- **Filtros e agrupamento** — `estoque = TRUE` nas duas somas. A consulta externa agrupa por estado.
- **Unidade** — % das unidades disponíveis.
- **Resultado** — PR **31,28%**, MT **26,58%**, MS **13,52%**, GO **8,08%**, SC **6,86%**, MG **5,63%**, RS **4,66%**, SP **3,38%**.
- **Interpretação gerencial** — Paraná e Mato Grosso concentram mais da metade do volume disponível.

### KPI 07 - Taxa de indisponibilidade por categoria (%)

- **Objetivo** — Comparar a proporção de registros indisponíveis dentro de cada categoria.
- **Colunas** — `categoria`, `estoque`.
- **Regra de cálculo** — Numerador: registros com `estoque = FALSE` em cada categoria. Denominador: todos os registros da mesma categoria. Divide e multiplica por 100.
- **Filtros e agrupamento** — Agrupa por categoria. A condição de indisponibilidade se aplica só ao numerador.
- **Unidade** — % dos registros da categoria.
- **Resultado** — Defensivos **50,00%** (7/14), sementes **44,44%** (4/9), fertilizantes **33,33%** (3/9), grãos **18,75%** (3/16), rações **15,38%** (2/13), minerais **14,29%** (1/7).
- **Interpretação gerencial** — Defensivos e sementes são as categorias com maior proporção de registros indisponíveis.

### KPI 08 - Diversidade de produtos por fornecedor

- **Objetivo** — Medir a variedade de produtos registrada por fornecedor.
- **Colunas** — `fornecedor`, `produto`.
- **Regra de cálculo** — Agrupa primeiro por fornecedor e produto. Depois conta os nomes de produtos de cada fornecedor com `COUNT(produto)`.
- **Filtros e agrupamento** — Inclui todas as situações de estoque. Nomes nulos ficam fora da contagem.
- **Unidade** — Produtos distintos por fornecedor.
- **Resultado** — Campo Verde **10**, NutriCampo **10**, AgroSul **9**, Solo Forte **8**, BioPlant **7**, AgroMax **6**.
- **Interpretação gerencial** — Campo Verde e NutriCampo têm os portfólios mais variados segundo os nomes registrados.

### KPI 09 - Taxa de bloqueio comercial dos defensivos (%)

- **Objetivo** — Medir a proporção dos defensivos enquadrados na regra comercial.
- **Colunas** — `categoria`, `valor_unitario`, `estoque`.
- **Regra de cálculo** — Numerador: 6 registros de defensivos acima de R$ 800 por unidade com `estoque = FALSE`. Denominador: 14 registros de defensivos. Divide e multiplica por 100.
- **Filtros e agrupamento** — `categoria = 'Defensivos'` nas duas contagens. `valor_unitario > 800` e `estoque = FALSE` apenas no numerador.
- **Unidade** — % dos registros de defensivos.
- **Resultado** — **42,86%**.
- **Interpretação gerencial** — Seis dos sete registros de defensivos indisponíveis se enquadram na regra de preço.

### KPI 10 - Volume total registrado (jan-mai de 2025)

- **Objetivo** — Medir todas as unidades registradas no período.
- **Colunas** — `quantidade`, `data_venda`.
- **Regra de cálculo** — Soma de `quantidade` para os registros no intervalo.
- **Filtros e agrupamento** — `data_venda BETWEEN '2025-01-01' AND '2025-05-31'`, incluindo as duas datas e todas as situações de estoque.
- **Unidade** — Unidades.
- **Resultado** — **7.387 unidades**.
- **Interpretação gerencial** — A diferença para as 5.681 unidades disponíveis é de **1.706 unidades indisponíveis** na base tratada.

## Conclusão gerencial

| KPI prioritário | Por que importa | Decisão que pode apoiar |
|---|---|---|
| **KPI 01 — Taxa de disponibilidade comercial** | Só **48 dos 68 registros** estavam disponíveis, o equivalente a **70,59%**. | Acompanhar a taxa e usar o recorte por categoria para priorizar a investigação dos registros indisponíveis. |
| **KPI 05 — Participação financeira por fornecedor** | Campo Verde responde por **43,52%** do valor potencial do estoque disponível. Com Solo Forte, as duas chegam a **61,81%** antes do arredondamento individual. | Monitorar a disponibilidade dos principais fornecedores e mapear fornecedores alternativos para os produtos com maior concentração. |
| **KPI 09 — Taxa de bloqueio comercial dos defensivos** | **6 de 14 registros** de defensivos (**42,86%**) estavam acima de R$ 800 e indisponíveis. | Conferir a aplicação da regra de preço e investigar separadamente o registro indisponível que não se enquadra na regra. |
