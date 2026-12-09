# =====================================================================
#  RamsoLight - Empacotador de Plugins (.rlp)
#  Uso: arraste uma pasta de plugin sobre o .bat ou execute direto
# =====================================================================
param([string]$TargetPath)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression, System.IO.Compression.FileSystem

$Root   = $PSScriptRoot
$OutDir = Join-Path $Root 'pacotes'
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

Write-Host '============================================================' -ForegroundColor DarkGray
Write-Host '  RAMSOLIGHT | EMPACOTADOR DE PLUGINS (.rlp)' -ForegroundColor White
Write-Host '============================================================' -ForegroundColor DarkGray
Write-Host ''

$targets = @()
if ($TargetPath -and (Test-Path $TargetPath -PathType Container)) {
    $targets += (Get-Item $TargetPath)
} else {
    $pDir = Join-Path $Root 'plugins'
    if (-not (Test-Path $pDir)) {
        Write-Host 'Pasta plugins\ nao encontrada.' -ForegroundColor Red
        exit 1
    }
    $dirs = @(Get-ChildItem -Path $pDir -Directory | Sort-Object Name)
    if ($dirs.Count -eq 0) {
        Write-Host 'Nenhuma pasta de plugin encontrada em plugins\.' -ForegroundColor Yellow
        exit 0
    }
    Write-Host 'Pastas encontradas em plugins\:' -ForegroundColor Cyan
    for ($i = 0; $i -lt $dirs.Count; $i++) {
        Write-Host ('  [{0}] {1}' -f ($i + 1), $dirs[$i].Name)
    }
    Write-Host '  [T] Empacotar TODAS'
    Write-Host ''
    $choice = (Read-Host 'Escolha o numero ou T para todas').Trim()
    if ($choice -match '^[tT]$') {
        $targets = $dirs
    } elseif ($choice -match '^\d+$' -and [int]$choice -ge 1 -and [int]$choice -le $dirs.Count) {
        $targets += $dirs[[int]$choice - 1]
    } else {
        Write-Host 'Opcao invalida.' -ForegroundColor Red
        exit 1
    }
}

foreach ($d in $targets) {
    $mf = Join-Path $d.FullName 'plugin.json'
    if (-not (Test-Path $mf)) {
        Write-Host ("[PULAR] {0} (sem plugin.json)" -f $d.Name) -ForegroundColor Yellow
        continue
    }
    try {
        $meta = Get-Content -Raw -Encoding UTF8 -Path $mf | ConvertFrom-Json
        $tpl  = Join-Path $d.FullName $meta.files.template
        $xml  = Join-Path $d.FullName $meta.files.xml
        if (-not (Test-Path $tpl)) {
            Write-Host ("[ERRO] {0}: faltando {1}" -f $d.Name, $meta.files.template) -ForegroundColor Red
            continue
        }
        if (-not (Test-Path $xml)) {
            Write-Host ("[ERRO] {0}: faltando {1}" -f $d.Name, $meta.files.xml) -ForegroundColor Red
            continue
        }
        $outFile = Join-Path $OutDir ($d.Name + '.rlp')
        if (Test-Path $outFile) { Remove-Item -Path $outFile -Force }
        [System.IO.Compression.ZipFile]::CreateFromDirectory(
            $d.FullName,
            $outFile,
            [System.IO.Compression.CompressionLevel]::Optimal,
            $false
        )
        Write-Host ("[OK] Pacote criado: {0}" -f $outFile) -ForegroundColor Green
    } catch {
        Write-Host ("[ERRO] {0}: {1}" -f $d.Name, $_.Exception.Message) -ForegroundColor Red
    }
}

Write-Host ''
Write-Host ("Os pacotes gerados ficam em: {0}" -f $OutDir) -ForegroundColor Cyan
