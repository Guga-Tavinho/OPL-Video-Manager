# Envia o repositorio para o GitHub um commit por vez.
#
# O GitHub recusa um push maior que 2 GB, e os videos somam ~11,5 GB. Por isso eles ja estao divididos em
# commits de ate ~1 GB, e este script empurra um por vez. Se a internet cair, rode de novo: ele continua de
# onde parou.
#
# uso (na raiz do repositorio):
#   powershell -ExecutionPolicy Bypass -File scripts\enviar.ps1 https://github.com/Guga-Tavinho/Tavinho-PS2-Videos.git
# (o endereco so e necessario na primeira vez)
param([string]$Url)
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
Set-Location $root
$branch = 'main'

$remotes = @(git remote)
if ($remotes -notcontains 'origin') {
    if (-not $Url) { throw 'Informe o endereco do repositorio, ex.: scripts\enviar.ps1 https://github.com/USUARIO/REPOSITORIO.git' }
    git remote add origin $Url
} elseif ($Url) {
    git remote set-url origin $Url
}
Write-Host "Destino: $(git remote get-url origin)"

# o que ja esta no GitHub
$remoteHead = (git ls-remote origin "refs/heads/$branch") -split '\s+' | Select-Object -First 1
$commits = @(git rev-list --reverse $branch)
$start = 0
if ($remoteHead) {
    $idx = [array]::IndexOf($commits, $remoteHead)
    if ($idx -lt 0) { throw "O branch $branch no GitHub tem commits que nao existem aqui. Crie o repositorio VAZIO (sem README)." }
    $start = $idx + 1
}
if ($start -ge $commits.Count) { Write-Host 'Tudo ja esta no GitHub.'; exit 0 }

for ($i = $start; $i -lt $commits.Count; $i++) {
    $c = $commits[$i]
    $msg = git log -1 --format=%s $c
    Write-Host ("[{0}/{1}] {2}" -f ($i + 1), $commits.Count, $msg)
    git push origin "${c}:refs/heads/$branch"
    if ($LASTEXITCODE -ne 0) { throw "Falha no envio. Rode o script de novo para continuar." }
}
git branch --set-upstream-to=origin/$branch $branch | Out-Null
Write-Host 'Pronto: tudo enviado.'
