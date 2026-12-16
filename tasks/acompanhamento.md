# Acompanhamento da Pesquisa (B1 e B2)

- **Planilha geral (Google Sheets — e-mail institucional):** [Abrir planilha unificada](https://docs.google.com/spreadsheets/d/1W1R1ykZYDRNlO5wLQt4SGkid2ol_-sCu-slEy5YrcDQ/edit?usp=sharing) ([cópia local `.xlsx`](../consolidado/planilha_unificada_B1_B2.xlsx))
- **Início B1 (Filipe):** 16/11/2026 | **Início B2 (Marcos):** 23/11/2026

---

## Alinhamento da Reunião (02/12/2026)
- **Divisão de foco:** Filipe em **B1 (seleção de modelos)** e Marcos em **B2 (quantização)**.
- **Modelos fechados descartados:** foco exclusivo em modelos *open-weights* (custo e limitações).
- **Artigos *open-access*:** base enxugada removendo PDFs pagos/restritos do IEEE.
- **Quantização predominante:** `Q4_K_M` confirmada como padrão principal na literatura.
- **Próximos passos conjuntos:** cruzar B1 × B2 na planilha única e revisar cenários de uso (incluindo execução local/móvel e geração de questões).

---

## Checklist — B2: Quantização (Marcos)

### Etapa 1 — Levantamento e Organização (27/11 e 02/12)
- [x] Enxugar base de artigos de B2 para 4 artigos 100% *open-access* (`B2-A1` a `B2-A4`)
- [x] Salvar PDFs completos de B2 em `b2_quantizacao/artigos/`
- [x] Preencher abas de B2 na planilha única (artigos, 7 métricas priorizadas e tabela de frequência do `llama.cpp`)

### Etapa 2 — Execução Prática: Gemma 2 2B (Prazo 11/12)
- [x] Preparar script de quantização (`b2_quantizacao/quantizar_gemma2_2b.ps1`) e aba `B2 - Tamanho e Carregamento` na planilha
- [x] Gerar as versões do **Gemma 2 2B** (`Q8_0`, `Q5_K_M`, `Q4_K_M`, `Q3_K_M`, `Q2_K`) via `llama-quantize` (`b13358`) a partir do mesmo modelo base (`F16` — `4,88 GB`)
- [x] Registrar o tamanho real (MB/GB e % de redução) e validar carregamento local no `llama.cpp` (6/6 arquivos OK)
- [ ] Testar carregamento de cada versão no aparelho móvel e preencher a coluna `Carregou no Aparelho?`
- [x] Subir os arquivos `.gguf` por nível no [Google Drive](https://drive.google.com/drive/folders/1B_bZORqyA38Lumgd9B9Z3koJOtF9GGxr?usp=sharing) e vincular na aba `B2 - Tamanho e Carregamento`
- [ ] Ajudar B1 (Filipe) na medição compartilhada do Gemma 2 2B (modelo exemplo)

### Etapa 3 — Cruzamento Conjunto
- [ ] Cruzar B2 com o ranking de até 10 modelos do Filipe (`Cruzamento B1 x B2`)
- [ ] Revisar `Cenários de Uso` junto com Filipe

---

## Checklist — B1: Modelos Comparados (Filipe)
- [ ] Salvar PDFs de B1 em `b1_modelos/artigos/` e adicionar na aba `Artigos (Acesso Aberto)`
- [ ] Preencher `B1 - Critérios Priorizados` e `B1 - Ranking (10 Modelos)` na planilha única
- [ ] Revisar `Cruzamento B1 x B2` e `Cenários de Uso` junto com Marcos

---

## Notas Rápidas (B2)
- **`Q4_K_M`** aparece em 100% dos estudos *open-access* específicos de `llama.cpp`/GGUF (`B2-A2`, `B2-A3`, `B2-A4`), reduzindo ~70% do tamanho vs. `FP16` com perda mínima.
- **Escada priorizada para o Gemma 2 2B:** `F16` (base), `Q8_0` (referência quase sem perda), `Q5_K_M` (alta fidelidade), `Q4_K_M` (principal), `Q3_K_M` e `Q2_K` (limite de degradação).
- **Arquivos `.gguf`:** ignorados no `.gitignore` para não sobrecarregar o Git; armazenar no Google Drive institucional ou Hugging Face e colar os links na planilha.
