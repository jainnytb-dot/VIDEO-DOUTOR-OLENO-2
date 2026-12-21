// Grava (voz Lucas, ElevenLabs) só as falas novas da versão 6 e refaz tempos e dados das partes que mudaram.
//   node projetos/oleno6-serie/gravar_v6.mjs            -> grava todas as da lista
//   node projetos/oleno6-serie/gravar_v6.mjs 07_sede    -> grava só essa
// Depois: node projetos/oleno6-serie/filme.mjs  (filme inteiro em entregas/oleno_v6_serie_completa_16x9.mp4)
// O comparativo usa --respiro 2.0 (mais tempo para ler os gráficos); as outras partes, 1.0.
// Precisa do .env com ELEVENLABS_API_KEY=... na raiz. Na rede que inspeciona TLS, rode com NODE_OPTIONS=--use-system-ca.
import { execFileSync } from 'node:child_process';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
const RAIZ = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..', '..');
const FALAS = [['oleno6-ep3-2025', '17_previdenciario'], ['oleno6-ep7-condege', '01_eleicao'], ['oleno6-ep7-condege', '02_convenio'],
  ['oleno6-ep7-condege', '03_reuniao'], ['oleno6-ep7-condege', '07_sede'], ['oleno6-ep7-condege', '09_conselho'],
  ['oleno6-ep4-2026', '20b_app'], ['oleno6-ep4-2026', '20c_app_servicos'], ['oleno6-ep4-2026', '20d_app_alcance'],
  ['oleno6-ep4-2026', '16b_sso'], ['oleno6-ep4-2026', '16c_sso_ganhos'],
  ['oleno6-ep6-comparativo', '04_efetivos'], ['oleno6-ep6-comparativo', '05_comissionados'], ['oleno6-ep6-comparativo', '05b_aux_servidores'],
  ['oleno6-ep6-comparativo', '07b_aux_membros'], ['oleno6-ep6-comparativo', '07c_parcelas_membros'],
  ['oleno6-ep6-comparativo', '02b_orcamento_anos'], ['oleno6-ep6-comparativo', '04b_efetivos_acrescimo'], ['oleno6-ep6-comparativo', '05a_dca_acrescimo'],
  ['oleno6-ep6-comparativo', '05c_aux_reajuste'], ['oleno6-ep6-comparativo', '08c_revisoes_acumuladas']];   // app, SSO e comparativo: hoje com silêncio provisório
const so = process.argv[2], run = (cmd, a) => execFileSync(cmd, a, { cwd: RAIZ, stdio: 'inherit' });
const py = process.platform === 'win32' ? 'python' : 'python3', eps = new Set();
for (const [ep, f] of FALAS) { if (so && f !== so) continue; run('node', ['motor/voz_elevenlabs.mjs', `projetos/${ep}`, f]); eps.add(ep); }
for (const ep of eps) { const d = `projetos/${ep}`;
  run('node', ['motor/tempo.mjs', d, '--respiro', ep === 'oleno6-ep6-comparativo' ? '2.0' : '1.0', '--cauda', '3.5']); run(py, ['projetos/oleno6-serie/vinheta.py', d]); run(py, ['motor/dados.py', d]); }
console.log('gravado:', [...eps].join(', '), '\nagora: node projetos/oleno6-serie/filme.mjs');
