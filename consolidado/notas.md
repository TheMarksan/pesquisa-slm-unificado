# Notas Consolidadas — Pesquisa Unificada (B1 + B2)

## 1. Enxugamento Aplicado após a Reunião de 02/12/2026
- **Artigos (de 9 para 7):** removidos os 2 artigos com acesso restrito no IEEE (Zhang et al. 2025 e Sparrenberg et al. 2025) para manter **100% da base em acesso aberto (*open-access*)**, garantindo leitura integral dos PDFs sem depender de assinatura institucional.
- **Critérios de B1 (de 10 para 6 priorizados):** mantidos apenas os critérios de maior impacto direto na escolha dos modelos (`P1–P6`), com **pesos abertos** e **compatibilidade GGUF** como eliminatórios (*obrigatórios*).
- **Modelos (ranking de 10 *open-weights*):** descartados modelos fechados; incluídos **Phi-2** e **Gemma 2** (citados na reunião) ao lado de **Qwen 2.5**, **Llama 3.1/3.2**, **Phi-3.5 Mini** e **SmolLM2**.
- **Métricas de B2 (de 10 para 6 priorizadas):** foco em Acurácia (`M1`), Perplexidade (`M2`), Memória (`M3`), Tamanho/Compressão (`M4`), Throughput de geração (`M5`) e Prefill/TTFT (`M6`).

## 2. Principais Achados para o Cruzamento B1 × B2
- **`Q4_K_M`** segue como padrão dominante (**100%** dos artigos *open-access* específicos de GGUF/llama.cpp: A5, A6, A7), reduzindo em ~70% o tamanho face ao `FP16` com perda mínima.
- **Para dispositivos móveis (geração de questões offline):** modelos entre **1B e 3.8B** em `Q4_K_M` consomem de **0.8 GB a 2.3 GB**, cabendo com folga em smartphones de 4–6 GB de RAM.
- **Para notebooks/GPUs de 8 GB:** modelos de **7B–8B** (Qwen 2.5 7B, Llama 3.1 8B) em `Q4_K_M` (~4.5–4.7 GB) entregam salto de qualidade mantendo espaço para o KV cache.

## 3. Próximos Passos
1. **Filipe:** integrar os 5 artigos específicos levantados por ele em `b1_modelos/artigos/` e revisar a ordem final do ranking de 10 modelos.
2. **Marcos:** baixar os PDFs *open-access* em `b2_quantizacao/artigos/` e rodar os testes-piloto dos níveis priorizados (`Q8_0`, `Q5_K_M`, `Q4_K_M`, `Q3_K_M`, `Q2_K`).
3. **Ambos:** validar os 4 cenários de uso em `consolidado/cenarios_de_uso.csv` na próxima reunião semanal com Mateus.
