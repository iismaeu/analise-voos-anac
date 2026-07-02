# Análise de Eficiência Operacional — Companhias Aéreas Brasileiras

![SQL](https://img.shields.io/badge/SQL-SQLite-blue)
![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-yellow)
![Status](https://img.shields.io/badge/Status-Concluído-green)
![Dados](https://img.shields.io/badge/Dados-ANAC%20Abril%2F2026-orange)

## Problema de negócio
Companhias aéreas e aeroportos precisam identificar onde estão ocorrendo
ineficiências operacionais — cancelamentos e gargalos logísticos —
para melhorar a qualidade do serviço e reduzir custos.

## Perguntas respondidas
- Qual companhia possui maior índice de pontualidade (OTP)?
- Quais empresas cancelam mais voos proporcionalmente?
- Existe relação entre volume de operações e cancelamentos?
- Quais aeroportos concentram mais problemas operacionais?

## Dataset
- **Fonte:** ANAC — dados.anac.gov.br (VRA - Voos Regulares Ativos)
- **Período:** Abril/2026
- **Volume:** 80.384 registros
- **Situações:** REALIZADO e CANCELADO

## Tecnologias
| Ferramenta   | Uso                                      |
|--------------|------------------------------------------|
| SQLite       | Banco de dados e análise exploratória    |
| DB Browser   | Interface SQL                            |
| Power BI     | Dashboard e visualizações                |
| Power Query  | ETL e transformação dos dados            |
| VS Code      | Editor de código                         |
| Git/GitHub   | Versionamento                            |

## ETL
Os dados brutos foram tratados via VIEW no SQLite e Power Query no Power BI:
- Padronização dos nomes das colunas
- Criação da coluna `Categoria` (REALIZADO / CANCELADO)
- Filtragem de registros sem empresa identificada

## Dashboard
![Dashboard](prints/dashboard_overview.gif)

## Processo de análise
### 1. Estrutura do banco de dados
![Banco](prints/processo/01_banco_estrutura.png)

### 2. Reconhecimento dos dados
![Reconhecimento](prints/processo/02_reconhecimento.png)

### 3. VIEW de limpeza criada
![View](prints/processo/03_view_criada.png)

### 4. OTP% por empresa
![OTP](prints/processo/04_otp_empresas.png)

### 5. Taxa de cancelamento
![Cancelamentos](prints/processo/05_cancelamentos.png)

### 6. Volume vs cancelamentos
![Volume](prints/processo/06_volume_operacoes.png)

### 7. Aeroportos críticos
![Aeroportos](prints/processo/07_aeroportos.png)

### 8. Rotas críticas
![Rotas](prints/processo/08_rotas_criticas.png)

## Principais insights
1. **OTP médio:** 97,02% — KLM, CMP e ACA lideram com 100% de pontualidade
2. **Maior cancelamento:** DWI com 71,9% seguida de IBE com 62,7%
3. **Volume alto ≠ mais cancelamento:** TAM opera 23.731 voos com apenas 1,6% de cancelamento
4. **Aeroporto crítico:** MDPC com 66% de cancelamento em 147 voos
5. **9 rotas com 100% de cancelamento** — concentradas em rotas internacionais

## Como reproduzir
```bash
git clone https://github.com/iismaeu/analise-voos-anac
```
1. Importe o CSV em `data/` no DB Browser como tabela `voos` (separador: ponto e vírgula)
2. Execute os scripts em `/sql` na ordem numérica
3. Abra `powerbi/analise_voos_anac.pbix` no Power BI Desktop

## Autor
**Ismael Gomes** — Tecnólogo em Banco de Dados (em andamento) · Descomplica  
Designer com 8 anos de experiência · Graduado em Design Digital pela FAM  
Combinando análise de dados com visão de design para criar dashboards.

[Behance](https://behance.net/ismaelgomes5) · [GitHub](https://github.com/iismaeu) · [LinkedIn](https://www.linkedin.com/in/ismael-gomes-b2491914b/)