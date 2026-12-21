# Versão 6 do filme de prestação de contas (20/12/2026)

Copiada da versão 5 (`projetos/oleno5-*`), que fica intacta. Saída: `entregas/oleno_v6_serie_completa_16x9.mp4`.

## O que mudou
- **Saíram** a Defensoria Solidária (2024, 2025 e 2026), o Papai Noel dos Correios (2023 a 2026) e a Corrida da Defensoria (2025).
  Os áudios dessas falas ficaram em `audio/removidas_v6/` de cada episódio.
- **Resumo de 2025:** o trecho "mais de três mil atendimentos na Defensoria Solidária" foi cortado da própria gravação do Lucas
  (original em `oleno6-ep3-2025/audio/removidas_v6/29_placar_original_v5.wav`), e o cartão saiu da tela.
- **Mutirão Previdenciário (2025):** nova fala, "em parceria com a Defensoria Pública da União, a Receita Federal e o INSS";
  na tela, "em parceria com" e os três parceiros, cada um entrando quando a voz diz o nome. **A fala ainda precisa ser gravada** (abaixo).
- **Sem música de fundo, só efeitos sonoros suaves** (estilo `efeitos`, padrão do `filme.mjs` da v6; pedido de 20/12/2026).
  No lugar dos sinos: toque macio de piano elétrico, toque de madeira abafado, sopro discreto na troca de cena e um chiado
  baixo que sobe nos números. `OLENO_EFEITOS=.5` deixa os efeitos mais baixos. Outras opções guardadas: `OLENO_ESTILO=suave`
  (música suave feita no mesmo dia, antes do pedido de tirar a música) e `OLENO_ESTILO=alegre` (a da v5).
- **Condege numa parte só** (pedido de 20/12/2026): as 15 falas e cenas do Condege que estavam em 2023, 2024, 2025 e na parte final
  agora formam a parte `oleno6-ep7-condege` ("Condege · atuação nacional", 2:09), em ordem cronológica, logo depois de 2026 e antes
  dos comparativos (2023 × 2026). Ordem do filme: abertura, 2023, 2024, 2025, 2026, Condege, Itinerante e projetos sociais, comparativo 2023 × 2026.
  Cinco falas do Condege ganharam texto novo, porque fora do ano perdiam a referência ("Também em maio", "Ainda em junho",
  "No cenário nacional"): 01_eleicao, 02_convenio, 03_reuniao, 07_sede e 09_conselho. Até serem gravadas, o filme usa a gravação antiga.
- **O filme termina no comparativo 2023 × 2026** (pedido de 20/12/2026): a parte da Itinerante e projetos sociais vem antes dele.
  O encerramento ("Uma Defensoria maior…") e a assinatura com o logo passaram para o fim do comparativo
  (`oleno6-ep6-comparativo/12_encerramento` e `13_assinatura`, mesma gravação); as contas do TCE ficaram no fim da parte da Itinerante.
- **Comparativo 2023 × 2026 ampliado** (PDFs da Gestão de Pessoas de 20/12/2026): gráficos novos do vencimento inicial dos efetivos por nível
  (jan/2023 × dez/2026, +46,19%), dos nove cargos em comissão (DCA-1 a DCA-9, +27,92%, e 284 → 337 cargos), do auxílio-alimentação
  dos servidores (R$ 1.250,20 → R$ 1.827,66), do subsídio dos membros por categoria (mesma fala, agora em gráfico), do auxílio-alimentação
  dos membros (R$ 1.957,49 → R$ 2.265,93 por mês, valor mais frequente) e das parcelas pagas aos membros (média por quem recebeu,
  2026 × 2023, com as que caíram também; ATS e acervo pagos desde 2025). As falas 04 e 05 antigas (+38,2% e +20,9%, base já reajustada
  de 2023) foram trocadas pelas dos PDFs (base janeiro de 2023). Cinco falas novas, hoje com silêncio provisório.
- **Comparativo mais longo** (pedido de 20/12/2026, "quero que tenha mais minutos"): mais cinco cenas, só com números que já estavam
  no vídeo ou nos PDFs: orçamento ano a ano (inicial × final, 2023–2026), quanto a mais por mês para os efetivos por nível, quanto a mais
  por mês em cada cargo em comissão, o reajuste de 2026 no auxílio dos servidores (R$ 1.740,62 → R$ 1.827,66) e as quatro revisões
  gerais acumuladas (+21,82%, conta composta). E mais respiro entre as cenas do comparativo (`--respiro 2.0`, o `gravar_v6.mjs` já usa).
- **SSO (2026):** duas falas e cenas depois do Tucuna (16b_sso e 16c_sso_ganhos), com trechos do vídeo de apresentação do SSO.
  No `falas.txt` a sigla está escrita "ésse ésse ó", para a voz ler as letras; o roteiro mostra "SSO".
- **Aplicativo oficial (2026):** a fala curta "E o aplicativo oficial…" (17_app) virou três falas e três cenas, depois da Residência
  Jurídica (setembro): 20b_app (lançamento em 28 de setembro, transformação digital), 20c_app_servicos (agendar, acompanhar processos,
  enviar documentos, Dona Defa com inteligência artificial, com a tela real do app) e 20d_app_alcance (acesso, autonomia, municípios
  distantes, "na palma da sua mão"). **Até serem gravadas, essas três cenas têm silêncio no lugar da voz**, com tempos de palavra
  estimados; a gravação mede os tempos de verdade.
- Duração: cerca de 25 min antes de gravar as falas novas (a v5 tinha 25:52).

## Gravar as falas novas e fechar o filme (na máquina com a chave do ElevenLabs)
São vinte e uma falas: a do Mutirão Previdenciário (2025), as cinco do Condege, as três do aplicativo e as duas do SSO (2026) e as dez novas do comparativo. Na raiz do harness, com o `.env`
(`ELEVENLABS_API_KEY=...`) no lugar:

    node projetos/oleno6-serie/gravar_v6.mjs
    node projetos/oleno6-serie/filme.mjs

O primeiro grava as vinte e uma falas com a voz do Lucas (mesmo modelo e mesma marcação de entonação das outras) e refaz os tempos;
o segundo renderiza o filme em `entregas/oleno_v6_serie_completa_16x9.mp4`. Para regravar só uma: `node projetos/oleno6-serie/gravar_v6.mjs 07_sede`.
Se der "self-signed certificate", rode a gravação com `NODE_OPTIONS=--use-system-ca` (no PowerShell: `$env:NODE_OPTIONS="--use-system-ca"`).
Não desligue a verificação de certificado. Não rode `voz_elevenlabs.mjs` sem o nome da fala na parte do Condege: as duas falas
do Dr. Oleno são trechos do vídeo do Condege e não podem ser regravadas pela voz sintética.
