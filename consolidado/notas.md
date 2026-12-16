# Notas Consolidadas — Pesquisa Unificada (B1 + B2)

## 1. Estado Atual da Planilha e do Repositório
- **B2 — Quantização (Marcos): Preenchida.**
  - Base enxugada para **4 artigos 100% *open-access*** (`B2-A1` a `B2-A4`), removendo artigos com paywall no IEEE.
  - **7 métricas priorizadas** (`M1–M7`) com referências diretas.
  - **Tabela de frequência e prioridade dos níveis do `llama.cpp`** (`Q4_K_M` como principal, presente em 100% dos estudos específicos de GGUF/llama.cpp; seguido por `Q8_0`, `Q5_K_M`, `Q3_K_M`, `Q2_K` e `FP16`).
- **B1 — Modelos Comparados (Filipe): Em branco (template pronto).**
  - `b1_modelos/criterios_priorizados.csv` e `b1_modelos/ranking_10_modelos.csv` aguardam o preenchimento dos dados de B1 pelo Filipe.
- **Cruzamento B1 × B2 e Cenários de Uso: Em branco (templates prontos).**
  - `consolidado/cruzamento_b1_b2.csv` e `consolidado/cenarios_de_uso.csv` serão preenchidos em conjunto assim que B1 estiver consolidado.

## 2. Próximos Passos
1. **Filipe:** preencher `b1_modelos/` e adicionar seus artigos (`B1-A1...`) em `consolidado/artigos_open_access.csv`.
2. **Marcos:** cruzar o ranking de até 10 modelos do Filipe com os níveis de quantização priorizados em `consolidado/cruzamento_b1_b2.csv`.
3. **Ambos:** preencher e revisar `consolidado/cenarios_de_uso.csv` e regenerar a planilha consolidada `.xlsx`.
