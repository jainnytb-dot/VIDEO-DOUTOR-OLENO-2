# Prepara este harness para gravar e renderizar a versao 6 no Windows.
# No PowerShell, dentro da pasta do harness:
#   powershell -ExecutionPolicy Bypass -File .\instalar_windows.ps1
$ErrorActionPreference = 'Continue'
Set-Location $PSScriptRoot
$env:PYTHONUTF8 = '1'
$ok = $true
function Tem($cmd) { return [bool](Get-Command $cmd -ErrorAction SilentlyContinue) }

Write-Host "== Conferindo programas =="
if (Tem node) { $v = (node -v); Write-Host "ok  Node $v"; if ([int]($v.TrimStart('v').Split('.')[0]) -lt 20) { Write-Host "FALTA Node 20 ou mais novo:  winget install OpenJS.NodeJS.LTS"; $ok = $false } }
else { Write-Host "FALTA Node:     winget install OpenJS.NodeJS.LTS"; $ok = $false }
if (Tem python) { Write-Host "ok  $(python -V 2>&1)" } else { Write-Host "FALTA Python:   winget install Python.Python.3.12"; $ok = $false }
if ((Tem ffmpeg) -and (Tem ffprobe)) { Write-Host "ok  ffmpeg e ffprobe" } else { Write-Host "FALTA ffmpeg:   winget install Gyan.FFmpeg   (depois feche e abra o PowerShell)"; $ok = $false }
if (-not $ok) { Write-Host "`nInstale o que falta, FECHE e ABRA o PowerShell de novo e rode este script outra vez."; exit 1 }

Write-Host "`n== Dependencias do Node =="
npm install --no-audit --no-fund
Write-Host "`n== Navegador do render (Chromium do Playwright) =="
npx playwright install chromium-headless-shell
if ($LASTEXITCODE -ne 0) { Write-Host "Nao consegui baixar o Chromium. Se tiver o Google Chrome instalado, antes do render rode:"; Write-Host '  $env:MOTOR_CHROMIUM="C:\Program Files\Google\Chrome\Application\chrome.exe"' }

Write-Host "`n== Arquivos gerados (dados.js) =="
Get-ChildItem projetos -Directory -Filter 'oleno6-ep*' | ForEach-Object { if (-not (Test-Path "$($_.FullName)\dados.js")) { python motor\dados.py $_.FullName | Out-Null; Write-Host "gerado $($_.Name)" } }

Write-Host "`n== Chave do ElevenLabs =="
if ((Test-Path .env) -and (Select-String -Path .env -Pattern '^ELEVENLABS_API_KEY=.+' -Quiet)) { Write-Host "ok  .env com a chave" }
else { if (-not (Test-Path .env)) { Copy-Item .env.exemplo .env }; Write-Host "FALTA a chave: abra o .env (notepad .env) e cole a chave depois de ELEVENLABS_API_KEY= . Nao cole a chave em nenhum chat." }

Write-Host "`nPronto. Para gravar e renderizar:  powershell -ExecutionPolicy Bypass -File .\rodar_v6_windows.ps1"
