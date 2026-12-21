# Harness completo para Linux (20/12/2026)

Harness de vídeos da DPE-RR com o motor de render, as versões 1 a 6 do filme da prestação de contas, todas as fotos, vídeos,
áudios das falas e o `node_modules`. **Não tem chave de API**: crie o `.env` a partir do `.env.exemplo`.

## Partes do download (extraia todas na mesma pasta)
1. `harness_v6_parte1_motor_v5_v6.tar`: motor, `node_modules`, versões 5 e 6, os outros projetos da DPE, `entregas/`, `docs/`, `.claude/`.
2. `harness_v6_parte2_arquivo_bruto.tar`: `arquivo/` (fotos do WhatsApp, vídeos do Condege e documentos usados).
3. `harness_v6_parte3_versoes_1_a_4.tar`: `projetos/oleno-*`, `oleno2-*`, `oleno3-*` e `oleno4-*`, que não são necessários para a v6.

    mkdir motion-studio && cd motion-studio
    tar -xf ../harness_v6_parte1_motor_v5_v6.tar
    tar -xf ../harness_v6_parte2_arquivo_bruto.tar
    tar -xf ../harness_v6_parte3_versoes_1_a_4.tar
    bash instalar_linux.sh

## Fechar a versão 6
    cp .env.exemplo .env          # e ponha a chave do ElevenLabs
    node projetos/oleno6-serie/gravar_v6.mjs     # grava as 21 falas novas com a voz Lucas
    node projetos/oleno6-serie/filme.mjs         # render do filme inteiro -> entregas/oleno_v6_serie_completa_16x9.mp4
Se usar um Chrome do sistema em vez do Chromium do Playwright: `export MOTOR_CHROMIUM=/usr/bin/google-chrome` antes do render.
Detalhes da v6 em `projetos/oleno6-serie/LEIA_v6.md` e o histórico em `CONTINUAR.md`.

## O que não veio
- `.git` (o histórico está no GitHub: `git clone https://github.com/jainnytb-dot/VIDEO-DOUTOR-OLENO-2`; as pastas `oleno6-*` ainda não estão lá).
- As pastas `out/` (renders intermediários, refeitos pelos scripts) e os mp4 finais das versões anteriores (não estavam no repositório).
- O Chromium do render e o ffmpeg (instale pelo sistema; o `instalar_linux.sh` diz o que falta).
- As fontes Segoe UI e Georgia (são do Windows).
