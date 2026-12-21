#!/usr/bin/env bash
# Prepara este harness para gravar e renderizar a versão 6 num Linux x86_64.   bash instalar_linux.sh
# O pacote traz Node 22 e ffmpeg 7 (ferramentas_linux/bin). Falta só o navegador do render e o python3.
set -u
cd "$(dirname "$0")"
source ferramentas_linux/ativar.sh
ok=1
command -v python3 >/dev/null && echo "ok  python3 ($(python3 -V))" || { echo "FALTA python3 -> sudo apt install python3"; ok=0; }
[ -d node_modules/playwright ] && echo "ok  node_modules (vem no pacote)" || { echo "FALTA node_modules"; ok=0; }
# navegador do render: o Chromium do Playwright, ou um Chrome/Chromium já instalado (MOTOR_CHROMIUM)
if ls ~/.cache/ms-playwright/chromium_headless_shell-* >/dev/null 2>&1; then echo "ok  Chromium do Playwright";
else CH=0
  for c in google-chrome google-chrome-stable chromium chromium-browser; do if command -v $c >/dev/null; then
    echo "ok  navegador do sistema: $(command -v $c). Antes do render: export MOTOR_CHROMIUM=$(command -v $c)"; CH=1; break; fi; done
  if [ $CH = 0 ]; then echo "Baixando o Chromium do Playwright (precisa de internet, uns 100 MB)...";
    node node_modules/playwright/cli.js install --with-deps chromium-headless-shell 2>/dev/null || node node_modules/playwright/cli.js install chromium-headless-shell || ok=0; fi
fi
fc-list 2>/dev/null | grep -qi "georgia" && echo "ok  fonte Georgia" || echo "aviso: sem as fontes Georgia e Segoe UI (do Windows): o render usa fontes parecidas. Para ficar idêntico, copie georgia*.ttf e segoeui*.ttf para ~/.local/share/fonts e rode fc-cache -f"
[ -f .env ] && grep -q "^ELEVENLABS_API_KEY=." .env && echo "ok  .env com a chave do ElevenLabs" || echo "aviso: para gravar as falas, copie .env.exemplo para .env e ponha a sua chave do ElevenLabs"
[ $ok = 1 ] && printf "\nPronto. Em cada terminal novo: source ferramentas_linux/ativar.sh\nDepois: projetos/oleno6-serie/LEIA_v6.md\n" || echo -e "\nResolva o que está marcado como FALTA e rode de novo."
