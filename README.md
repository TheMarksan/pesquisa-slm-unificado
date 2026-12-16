# Pesquisa Unificada — SLMs (B1) e Quantização `llama.cpp` (B2)

Repositório unificado para organizar o trabalho conjunto de **Filipe (B1 — Modelos comparados)** e **Marcos (B2 — Quantização)**, estruturado após o alinhamento de **02/12/2026** para evitar conflitos de edição e centralizar o cruzamento B1 × B2.

## Divisão de Responsabilidades
| Área | Responsável | Pasta Principal | Foco |
|---|---|---|---|
| **B1** | Filipe | `b1_modelos/` | Critérios priorizados de seleção de SLM e ranking de até 10 modelos *open-weights* |
| **B2** | Marcos | `b2_quantizacao/` | Níveis de quantização do `llama.cpp`/GGUF, métricas priorizadas e resultados |
| **Consolidado** | Filipe e Marcos | `consolidado/` | Cruzamento B1 × B2, cenários de uso e planilha única `.xlsx` |
| **Acompanhamento** | Filipe e Marcos | `tasks/` | Atas de reunião e checklists semanais |

## Decisões de Escopo (Reunião 02/12/2026)
- **Apenas modelos abertos (*open-weights*):** modelos fechados foram descartados por custos e limitações.
- **Apenas artigos acessíveis (*open-access*):** artigos com paywall no IEEE foram removidos da base principal para garantir acesso integral aos PDFs (7 artigos *open-access* mantidos: arXiv, ACL/EMNLP, ICML/arXiv e MDPI).
- **Foco em execução local / dispositivos móveis e uso educacional:** priorização de memória, latência, compatibilidade GGUF (`llama.cpp`) e benchmarks de raciocínio/geração de questões.

## Estrutura do Repositório
```text
pesquisa-slm-unificado/
├── b1_modelos/
│   ├── artigos/                     # PDFs dos artigos de B1
│   ├── criterios_priorizados.csv    # 6 critérios enxutos e priorizados (P1–P6)
│   └── ranking_10_modelos.csv       # Ranking preliminar de 10 SLMs open-weights
├── b2_quantizacao/
│   ├── artigos/                     # PDFs dos artigos de B2
│   ├── metricas_priorizadas.csv     # 6 métricas essenciais (M1–M6)
│   └── frequencia_quantizacao.csv   # Frequência dos níveis llama.cpp na literatura
├── consolidado/
│   ├── planilha_unificada_B1_B2.xlsx # Planilha única com 7 abas prontas e links clicáveis
│   ├── artigos_open_access.csv       # Base enxuta de 7 artigos open-access (A1–A7)
│   ├── cruzamento_b1_b2.csv          # Matriz 10 modelos × níveis de quantização
│   ├── cenarios_de_uso.csv           # Cenários práticos (mobile, notebook, GPU, educacional)
│   └── notas.md                      # Síntese, decisões de enxugamento e próximos passos
├── tasks/
│   ├── ata_2026_12_02.md
│   ├── B1_filipe.md
│   └── B2_marcos.md
└── README.md
```

## Fluxo sem Conflitos no Git
- Filipe edita em `b1_modelos/` (branch sugerida: `b1-filipe`).
- Marcos edita em `b2_quantizacao/` (branch sugerida: `b2-marcos`).
- Alterações em `consolidado/` e `tasks/` são integradas na `main`/`master` após revisão conjunta.
