@echo off
REM GIT_CODICI_7_CREA_GITHUB.BAT - RUST_03_CODICI (03_CODICI): dalla cartella a GitHub: git init, .gitignore, origin e pagina per creare la repository vuota.
REM Generato da BAT\GENERA_BAT_GIT.ps1: non modificare a mano. La logica e' in BAT\GIT_REPOSITORY.ps1 (97_REGOLE\PROCESSO.md, sezione Git).
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0..\BAT\GIT_REPOSITORY.ps1" -Azione Crea -Cartella "03_CODICI"
if not defined NAVIGATORE_RUST pause
