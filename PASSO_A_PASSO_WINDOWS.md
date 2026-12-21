# Renderizar o filme v6 no Windows com o Claude Code

## 1. Baixe tudo numa pasta só (por exemplo `C:\v6`)
- `oleno_v6_windows.zip.001`, `.002`, `.003` e `.004`: o harness completo (1,3 GB)
- `SHA256_windows.txt`, para conferir os pedaços
- este `PASSO_A_PASSO_WINDOWS.md`

## 2. Junte os pedaços e extraia (PowerShell)
    cd C:\v6
    cmd /c copy /b oleno_v6_windows.zip.001+oleno_v6_windows.zip.002+oleno_v6_windows.zip.003+oleno_v6_windows.zip.004 oleno_v6_windows.zip
    Get-FileHash oleno_v6_windows.zip     # deve bater com a linha "inteiro" do SHA256_windows.txt
    tar -xf oleno_v6_windows.zip -C C:\motion-studio-v6      # crie a pasta antes: mkdir C:\motion-studio-v6
(Com o 7-Zip também dá: clique com o direito no `.001` e escolha extrair.)

## 3. Chave do ElevenLabs (só no seu computador, nunca em chat)
    cd C:\motion-studio-v6
    copy .env.exemplo .env
    notepad .env          # cole a chave depois de ELEVENLABS_API_KEY= e salve

## 4. Com o Claude Code
Instale o Claude Code (instruções oficiais em https://docs.claude.com, seção Claude Code; no Windows ele pede o Git for Windows).
Abra o PowerShell na pasta e rode:

    cd C:\motion-studio-v6
    claude

Cole este pedido para ele:

> Este é o harness de vídeos da DPE-RR. Leia o CLAUDE.md, o CONTINUAR.md e o projetos/oleno6-serie/LEIA_v6.md.
> Estou no Windows. Rode `powershell -ExecutionPolicy Bypass -File .\instalar_windows.ps1` e resolva o que ele marcar como FALTA
> (instale com winget, me pedindo antes). Não leia nem mostre o conteúdo do .env. Depois rode
> `powershell -ExecutionPolicy Bypass -File .\rodar_v6_windows.ps1`, que grava as 21 falas novas com a voz do Lucas e renderiza
> o filme. No fim, confira o entregas\oleno_v6_serie_completa_16x9.mp4: duração, volume (-14 LUFS) e uma folha de quadros
> das cenas novas (aplicativo, SSO, Condege e comparativo). Se algo falhar, leia o erro, corrija e rode de novo.

## 4b. Ou sem o Claude Code, no PowerShell
    cd C:\motion-studio-v6
    powershell -ExecutionPolicy Bypass -File .\instalar_windows.ps1
    powershell -ExecutionPolicy Bypass -File .\rodar_v6_windows.ps1

O filme sai em `entregas\oleno_v6_serie_completa_16x9.mp4` (perto de uma hora de render).

## Se o Windows já tem o harness antigo com a v5
Não precisa do ZIP grande: extraia o `oleno_v6_pacote_para_gravar_e_renderizar.zip` na raiz dele, rode `python instalar_v6.py`
(o pacote já traz o `instalar_windows.ps1` e o `rodar_v6_windows.ps1`) e siga do passo 3.
