<#
.SYNOPSIS
    Gera as quantizacoes do Gemma 2 2B no llama.cpp a partir do mesmo modelo base (F16)
    e exibe a tabela de tamanhos reais (MB, GB e % de reducao) pronta para a planilha.

.EXAMPLE
    .\quantizar_gemma2_2b.ps1 -LlamaQuantize "C:\llama.cpp\llama-quantize.exe" -BaseModel "C:\modelos\gemma-2-2b-it-f16.gguf" -OutDir "C:\modelos\gemma2_2b_quants"
#>

param(
    [Parameter(Mandatory = $true)]
    [string]$LlamaQuantize,

    [Parameter(Mandatory = $true)]
    [string]$BaseModel,

    [string]$OutDir = ".\modelos_gguf",

    [string[]]$Levels = @("Q8_0", "Q5_K_M", "Q4_K_M", "Q3_K_M", "Q2_K")
)

$ErrorActionPreference = 'Stop'

if (-not (Test-Path $LlamaQuantize)) { throw "llama-quantize nao encontrado em: $LlamaQuantize" }
if (-not (Test-Path $BaseModel))     { throw "Modelo base F16 nao encontrado em: $BaseModel" }

New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

$baseInfo  = Get-Item $BaseModel
$baseBytes = $baseInfo.Length
$baseName  = "gemma-2-2b-it"

$results = New-Object System.Collections.Generic.List[object]
$results.Add([PSCustomObject]@{
    Nivel         = "F16 (Base)"
    Arquivo       = $baseInfo.Name
    Tamanho_MB    = [math]::Round($baseBytes / 1MB, 1)
    Tamanho_GB    = [math]::Round($baseBytes / 1GB, 2)
    Reducao_Pct   = "0%"
})

foreach ($lvl in $Levels) {
    $outFile = Join-Path $OutDir "$baseName-$lvl.gguf"
    Write-Host "`n>>> Quantizando $lvl -> $outFile ..." -ForegroundColor Cyan
    & $LlamaQuantize $BaseModel $outFile $lvl
    if ($LASTEXITCODE -ne 0) { throw "Falha ao quantizar $lvl (exit code $LASTEXITCODE)" }

    $fInfo = Get-Item $outFile
    $red   = [math]::Round((1 - ($fInfo.Length / $baseBytes)) * 100, 1)
    $results.Add([PSCustomObject]@{
        Nivel         = $lvl
        Arquivo       = $fInfo.Name
        Tamanho_MB    = [math]::Round($fInfo.Length / 1MB, 1)
        Tamanho_GB    = [math]::Round($fInfo.Length / 1GB, 2)
        Reducao_Pct   = "$red%"
    })
}

Write-Host "`n=== RESUMO DE TAMANHOS (copie para a aba 'B2 - Tamanho e Carregamento') ===" -ForegroundColor Green
$results | Format-Table -AutoSize
