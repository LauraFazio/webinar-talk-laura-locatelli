@echo off
chcp 65001 > nul
title Pubblica i talk MLC
cd /d "%~dp0"

echo.
echo ==========================================================
echo   PUBBLICA / AGGIORNA  talk.mlcpresentations.com
echo   Repo: LauraFazio/webinar-talk-laura-locatelli
echo ==========================================================
echo.
echo   Manda su GitHub il contenuto di questa cartella:
echo     /                         archivio dei talk
echo     /scrollytelling           talk con Igor Macori
echo     /dalle-slide-alla-scena   talk con Laura Locatelli
echo   Vercel ripubblica il sito da solo in circa un minuto.
echo.
echo   Se si apre il browser per accedere a GitHub, entra con
echo   l'account LauraFazio e poi torna qui.
echo.
pause

if exist .git goto pronto
echo.
echo --- Prima volta: collego la cartella al repo esistente ---
git init -b main
if %errorlevel% neq 0 goto errore
git config user.name "Laura Fazio"
git config user.email "laura@mlcpresentations.com"
git remote add origin https://github.com/LauraFazio/webinar-talk-laura-locatelli.git
git fetch origin main
if %errorlevel% neq 0 goto errore
REM Riparto dalla storia che e' gia' online, senza toccare i file di questa cartella
git reset origin/main > nul
if %errorlevel% neq 0 goto errore

:pronto
echo.
echo --- Controllo che non ci siano chiavi segrete nei file ---
git add -A
git grep --cached -n -E "Api-Token: *[A-Za-z0-9]{20,}|a1e16c7f" -- ":(exclude)*.bat" > nul 2>&1
if %errorlevel%==0 (
  echo.
  echo  !! ATTENZIONE: sembra esserci una chiave segreta nei file.
  echo     Non pubblico. Manda questo messaggio a Claude.
  git grep --cached -n -E "Api-Token: *[A-Za-z0-9]{20,}|a1e16c7f" -- ":(exclude)*.bat"
  pause
  exit /b 1
)
echo OK, nessuna chiave trovata.

set MSG=%~1
if "%MSG%"=="" set MSG=Archivio talk + landing talk Igor Macori (27 gen 2027)

echo.
echo --- Salvo le modifiche ---
git commit -m "%MSG%"
if %errorlevel% neq 0 (
  echo Nessuna modifica da salvare. Forzo comunque una ripubblicazione.
  git commit --allow-empty -m "Ripubblica"
)

echo.
echo --- Invio a GitHub ---
git push -u origin main
if %errorlevel% neq 0 goto errore

echo.
echo ==========================================================
echo   FATTO. Aspetta un minuto, poi apri:
echo   https://talk.mlcpresentations.com/scrollytelling
echo ==========================================================
echo.
pause
exit /b 0

:errore
echo.
echo ==========================================================
echo   QUALCOSA NON HA FUNZIONATO.
echo   Fai uno screenshot di questa finestra e mandalo a Claude.
echo ==========================================================
echo.
pause
exit /b 1
