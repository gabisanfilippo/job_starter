@echo off
REM =====================================================
REM start-workstation.bat  -- Versão sanitizada para GitHub
REM =====================================================

REM --- Caminhos executáveis (ajuste conforme necessário) ---
REM Caminho padrão para VS Code (tentativa automática)
set "VSCODE_PATH=%LOCALAPPDATA%\Programs\Microsoft VS Code\Code.exe"

REM Caminho padrão para Chrome
set "CHROME_PATH=%ProgramFiles%\Google\Chrome\Application\chrome.exe"

REM Caminho do Docker Desktop (deixe vazio se não usar)
set "DOCKER_PATH="

REM Caminho para PaperCut SMTP (deixe vazio se não usar)
set "PAPERCUT_PATH="

REM Caminho para VPN — ajuste se usar
set "VPN_PATH="

REM Caminho do Figma (ajuste conforme instalação)
set "FIGMA_PATH="

REM Caminho do Notion (ajuste conforme instalação)
set "NOTION_PATH="

REM --- Diretórios dos projetos ---
REM Exemplo: set "PROJECT_ROOT=C:\Users\seuUsuario\Projects"
set "PROJECT_ROOT=%USERPROFILE%\Projects"

set "dir[1]=%PROJECT_ROOT%\frontend-aura"
set "dir[2]=%PROJECT_ROOT%\backend-aura"
set "dir[3]=%PROJECT_ROOT%\shape-notification-consumer"

REM --- URLs (exemplos genéricos) ---
set "url1=https://dev.azure.com/yourOrg/yourProject/_git/..."
set "url2=https://dev.azure.com/yourOrg/yourBoard/..."
set "url3=https://your-board-sprints.example/..."

REM ----------------------------
REM Número total de opções
REM ----------------------------
set total=3

REM ----------------------------
REM Menu
REM ----------------------------
:menu
cls
echo ================================
echo Selecione o projeto que deseja trabalhar hoje:
for /L %%i in (1,1,%total%) do (
    call echo %%i - %%op%%i%%
)
echo ================================

REM Imprime os nomes dinamicamente (fallback se op[] nao definido)
if not defined op1 set "op1=Front-end"
if not defined op2 set "op2=Back-end"
if not defined op3 set "op3=Notification Consumer"

echo 1 - %op1%
echo 2 - %op2%
echo 3 - %op3%

set /p escolha="Digite o numero da opcao: "

REM ----------------------------
REM Validação da escolha
REM ----------------------------
set valido=0
for /L %%i in (1,1,%total%) do (
    if "%escolha%"=="%%i" (
        call set projeto=%%dir[%%i]%%
        set valido=1
    )
)

if "%valido%"=="0" (
    echo Opcao invalida! Tente novamente...
    pause
    goto menu
)

REM ----------------------------
REM Abre o VS Code
REM ----------------------------
echo Abrindo VS Code no projeto: %projeto%

if exist "%VSCODE_PATH%" (
    start "" "%VSCODE_PATH%" "%projeto%"
) else (
    REM tenta executar o comando 'code' no PATH
    start "" cmd /c "code "%projeto%""
)

REM ----------------------------
REM Abre apps comuns (somente se os caminhos foram configurados)
REM ----------------------------

if defined VPN_PATH (
    echo Abrindo VPN...
    start "" "%VPN_PATH%"
) else (
    echo VPN_PATH nao configurado, pulando VPN...
)

if defined FIGMA_PATH (
    echo Abrindo Figma...
    start "" "%FIGMA_PATH%"
) else (
    echo FIGMA_PATH nao configurado, pulando Figma...
)

if defined NOTION_PATH (
    echo Abrindo Notion...
    start "" "%NOTION_PATH%"
) else (
    echo NOTION_PATH nao configurado, pulando Notion...
)

REM Teams via protocolo (funciona sem caminho)
echo Abrindo Teams...
start "" "ms-teams:"

REM Outlook: usar protocolo 'outlooknew:' (mais robusto) se preferir
echo Abrindo Outlook...
start "" "outlooknew:"

REM ----------------------------
REM Abre Chrome com URLs (escape de % requerido em batch: use %% se necessario em strings com %)
REM ----------------------------
if exist "%CHROME_PATH%" (
    echo Abrindo Chrome com abas...
    start "" "%CHROME_PATH%" "%url1%"
    start "" "%CHROME_PATH%" "%url2%"
    start "" "%CHROME_PATH%" "%url3%"
    start "" "%CHROME_PATH%" "http://localhost:3000/"
) else (
    echo CHROME_PATH nao encontrado. Abra o navegador manualmente.
)

REM ----------------------------
REM Apps extras para opção 3
REM ----------------------------
if "%escolha%"=="3" (
    if defined DOCKER_PATH (
        echo Abrindo Docker Desktop...
        start "" "%DOCKER_PATH%"
    ) else (
        echo DOCKER_PATH nao configurado, pulando Docker...
    )

    if defined PAPERCUT_PATH (
        echo Abrindo PaperCut SMTP...
        start "" "%PAPERCUT_PATH%"
    ) else (
        echo PAPERCUT_PATH nao configurado, pulando PaperCut...
    )
)

echo Tudo pronto! :)
exit
