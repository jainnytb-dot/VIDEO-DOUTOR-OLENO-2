# Harness completo da versão 6 para Linux (20/12/2026)

Motor de render, versões 5 e 6 do filme da prestação de contas (fotos, quadros de vídeo, áudios das falas, cenas, trilhas, roteiros),
os outros projetos da DPE, `node_modules`, Node 22 e ffmpeg 7 portáteis (`ferramentas_linux/`). **Não tem chave de API.**

## Abrir o ZIP
O envio aceita no máximo 400 MB por arquivo, então o ZIP veio dividido em volumes: `oleno_v6_harness_completo.z01`, `.z02`, … e
`oleno_v6_harness_completo.zip` (o último). Baixe todos na mesma pasta e:

    zip -s 0 oleno_v6_harness_completo.zip --out oleno_v6_inteiro.zip     # junta os volumes num ZIP só
    unzip oleno_v6_inteiro.zip -d motion-studio
    cd motion-studio && bash instalar_linux.sh

(Com o 7-Zip também funciona direto: `7z x oleno_v6_harness_completo.zip`.)

## Fechar a versão 6
    source ferramentas_linux/ativar.sh               # em cada terminal novo: Node e ffmpeg do pacote
    cp .env.exemplo .env                             # e ponha a chave do ElevenLabs
    node projetos/oleno6-serie/gravar_v6.mjs         # grava as 21 falas novas com a voz Lucas
    node projetos/oleno6-serie/filme.mjs             # filme inteiro -> entregas/oleno_v6_serie_completa_16x9.mp4
Com um Chrome do sistema em vez do Chromium do Playwright: `export MOTOR_CHROMIUM=/usr/bin/google-chrome` antes do render.
Detalhes da v6 em `projetos/oleno6-serie/LEIA_v6.md`; histórico em `CONTINUAR.md`.

## O que não veio
- O navegador do render: o `instalar_linux.sh` baixa o Chromium do Playwright (precisa de internet) ou usa um Chrome já instalado.
- `python3` (vem em quase todo Linux) e as fontes Segoe UI e Georgia (são do Windows; sem elas o render usa fontes parecidas).
- `.git`, as pastas `out/` (renders intermediários, refeitos pelos scripts), `arquivo/` (material bruto, não é usado pela v6) e as
  versões 1 a 4 (`projetos/oleno-*`, `oleno2-*`, `oleno3-*`, `oleno4-*`). Estão no GitHub (`jainnytb-dot/VIDEO-DOUTOR-OLENO-2`),
  menos a v6, que só existe neste pacote.
- O `ferramentas_linux/bin/ffprobe` é um substituto que só mede duração (é o que o motor usa). O ffmpeg é o build estático de
  johnvansickle.com (via imageio-ffmpeg); o Node é o binário oficial 22.24.0 (via o pacote npm node-linux-x64).
