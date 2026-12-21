# Grava as falas novas da versao 6 (voz Lucas, ElevenLabs) e renderiza o filme inteiro.
#   powershell -ExecutionPolicy Bypass -File .\rodar_v6_windows.ps1            -> grava e renderiza
#   powershell -ExecutionPolicy Bypass -File .\rodar_v6_windows.ps1 -SoRender  -> so renderiza (falas ja gravadas)
param([switch]$SoRender)
Set-Location $PSScriptRoot
$env:PYTHONUTF8 = '1'
if (-not $env:NODE_OPTIONS) { $env:NODE_OPTIONS = '--use-system-ca' }   # redes que inspecionam HTTPS
$inicio = Get-Date
if (-not $SoRender) {
  Write-Host "== Gravando as falas novas =="
  node projetos/oleno6-serie/gravar_v6.mjs
  if ($LASTEXITCODE -ne 0) { Write-Host "A gravacao falhou. Confira o .env e a internet e rode de novo."; exit 1 }
}
Write-Host "`n== Renderizando o filme (leva perto de uma hora) =="
node projetos/oleno6-serie/filme.mjs
if ($LASTEXITCODE -ne 0) { Write-Host "O render falhou. Copie as ultimas linhas acima para o Claude."; exit 1 }
$mp4 = 'entregas\oleno_v6_serie_completa_16x9.mp4'
if (Test-Path $mp4) { $d = ffprobe -v error -show_entries format=duration -of csv=p=0 $mp4; Write-Host ("`nPronto: $mp4  ({0:N1} min, levou {1:N0} min)" -f ([double]$d/60), ((Get-Date)-$inicio).TotalMinutes) }
