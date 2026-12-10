# =====================================================================
#  RamsoHubStudio | Empacotador de Plugins (.rlp)
#  Suporta pacotes grandMA2 (template + xml) e Resolume / Copy (items)
# =====================================================================
param([string]$TargetPath)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression, System.IO.Compression.FileSystem

$Root   = $PSScriptRoot
$OutDir = Join-Path $Root 'pacotes'
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

Write-Host '============================================================' -ForegroundColor DarkGray
Write-Host '  RAMSOHUBSTUDIO | EMPACOTADOR DE PLUGINS (.rlp)' -ForegroundColor White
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
        $itype = 'gma2-plugin'
        if ($meta.installType) { $itype = ([string]$meta.installType).ToLowerInvariant() }

        $missing = @()
        if ($itype -eq 'copy') {
            if (-not $meta.files -or -not $meta.files.items -or $meta.files.items.Count -eq 0) {
                throw 'plugin.json (installType=copy) sem files.items.'
            }
            foreach ($it in $meta.files.items) {
                $srcPath = Join-Path $d.FullName $it.src
                if (-not (Test-Path $srcPath)) { $missing += $it.src }
            }
        } else {
            $tpl = Join-Path $d.FullName $meta.files.template
            $xml = Join-Path $d.FullName $meta.files.xml
            if (-not (Test-Path $tpl)) { $missing += $meta.files.template }
            if (-not (Test-Path $xml)) { $missing += $meta.files.xml }
        }

        if ($missing.Count -gt 0) {
            Write-Host ("[ERRO] {0}: faltando {1}" -f $d.Name, ($missing -join ', ')) -ForegroundColor Red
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
