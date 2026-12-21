// Efeitos da parte do Condege (v6). node projetos/oleno6-ep7-condege/trilha.mjs
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { tocar } from '../oleno6-serie/trilha_base.mjs';
tocar(path.dirname(fileURLToPath(import.meta.url)), { seed: 2407, mioloDe: '02_convenio', mioloAte: '14_oleno_honra',
  hits: ({ q, m }) => { const { bell, tick, sweep, impact } = m;
    bell(q('01_eleicao', 'presidente') - .2, 79, .07, 1.6); bell(q('01_eleicao', 'condege') - .2, 83, .07, 1.6);
    sweep(q('02_convenio', 'cinquenta') - .15, q('02_convenio', 'mil') + .3, 300, 2400, .05);
    bell(q('03_reuniao', 'roraima') - .2, 81, .07, 1.6); bell(q('04_plano_nacional', 'cantos') - .2, 83, .07, 1.6);
    bell(q('06_reeleicao', 'reeleito') - .2, 81, .07, 1.6); bell(q('07_sede', 'definitiva') - .2, 83, .07, 1.6);
    sweep(q('08_cem_milhoes', 'cem') - .3, q('08_cem_milhoes', 'milhoes') + .3, 300, 3000, .06); impact(q('08_cem_milhoes', 'milhoes') + .3, .25);
    ['estatuto', 'cnpj', 'conta', 'financiamento'].forEach((w, i) => tick(q('09_conselho', w) - .3, 2000 + i * 200, .1));
    ['anadep', 'dpu', 'aidef'].forEach((w, i) => tick(q('10_relacoes', w) - .15, 2200 + i * 200, .09));
    sweep(q('11_meu_pai_nacional', 'catorze') - .15, q('11_meu_pai_nacional', 'atendimentos') + .2, 300, 2800, .05);
    bell(q('13_fim', 'dois') - .2, 79, .07, 1.6); } });
