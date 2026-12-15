# Coloca uma versao nova do OPL (com videos) na pasta opl\ do repositorio e atualiza o opl\versao.txt,
# que o Multi Tools OPL le para saber se o OPL do pendrive/HD esta atualizado.
#
# uso (na raiz do repositorio):
#   powershell -ExecutionPolicy Bypass -File scripts\publicar_opl.ps1 -Elf ..\build\OPNPS2LD.ELF -Versao 1.1.0-videos
# depois: commit e push (pelo GitHub Desktop ou pelo git)
param(
    [Parameter(Mandatory = $true)][string]$Elf,
    [Parameter(Mandatory = $true)][string]$Versao,
    [string]$Notas = ''
)
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$dir = Join-Path $root 'opl'
New-Item -ItemType Directory -Force $dir | Out-Null
$src = (Resolve-Path $Elf).Path
$bytes = [IO.File]::ReadAllBytes($src)
if ($bytes.Length -lt 4 -or $bytes[0] -ne 0x7F -or $bytes[1] -ne 0x45 -or $bytes[2] -ne 0x4C -or $bytes[3] -ne 0x46) { throw "$src nao e um ELF" }
$dest = Join-Path $dir 'OPNPS2LD.ELF'
Copy-Item $src $dest -Force
$sha = (Get-FileHash $dest -Algorithm SHA256).Hash.ToLower()
$data = (Get-Item $src).LastWriteTime.ToString('yyyy-MM-dd')
$text = @(
    '# OPL com videos: lido pelo Multi Tools OPL (gerado por scripts\publicar_opl.ps1)'
    "versao=$Versao"
    "data=$data"
    'arquivo=OPNPS2LD.ELF'
    "tamanho=$($bytes.Length)"
    "sha256=$sha"
    "notas=$Notas"
) -join "`n"
[IO.File]::WriteAllText((Join-Path $dir 'versao.txt'), $text + "`n", (New-Object Text.UTF8Encoding($false)))
Write-Host "opl\OPNPS2LD.ELF: versao $Versao, $($bytes.Length) bytes, sha256 $sha"
