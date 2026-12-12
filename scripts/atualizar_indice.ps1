# Organiza os videos por letra e gera o indice.txt (lista usada pelo Multi Tools OPL).
#
# uso (na raiz do repositorio):
#   powershell -ExecutionPolicy Bypass -File scripts\atualizar_indice.ps1
#
# - videos soltos em videos\ vao para videos\<letra>\ (numeros e simbolos em videos\0-9\)
# - indice.txt: uma linha por video, "caminho|tamanho em bytes", em ordem alfabetica
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$videos = Join-Path $root 'videos'
$ext = @('.mp4', '.mkv', '.avi', '.mov', '.webm', '.mpg', '.mpeg', '.m4v', '.opv')

# 1) organiza os soltos
$moved = 0
Get-ChildItem $videos -File | Where-Object { $ext -contains $_.Extension.ToLower() } | ForEach-Object {
    $c = $_.Name.Substring(0, 1).ToUpper()
    $dir = if ($c -match '^[A-Z]$') { $c } else { '0-9' }
    $dest = Join-Path $videos $dir
    New-Item -ItemType Directory -Force $dest | Out-Null
    Move-Item $_.FullName (Join-Path $dest $_.Name) -Force
    $moved++
}
if ($moved) { Write-Host "$moved video(s) organizados por letra" }

# 2) indice
$lines = Get-ChildItem $videos -File -Recurse | Where-Object { $ext -contains $_.Extension.ToLower() } | ForEach-Object {
    $rel = $_.FullName.Substring($root.Length + 1).Replace('\', '/')
    "$rel|$($_.Length)"
} | Sort-Object
$text = ($lines -join "`n") + "`n"
[IO.File]::WriteAllText((Join-Path $root 'indice.txt'), $text, (New-Object Text.UTF8Encoding($false)))
$total = ($lines | ForEach-Object { [long]($_.Split('|')[-1]) } | Measure-Object -Sum).Sum
Write-Host ("indice.txt: {0} videos, {1:0.00} GB" -f $lines.Count, ($total / 1GB))
