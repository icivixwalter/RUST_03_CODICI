@echo off
REM GIT_CODICI_6_APRI_GITHUB.BAT - RUST_03_CODICI (03_CODICI): apre nel browser la pagina GitHub della cartella.
REM Generato da BAT\GENERA_BAT_GIT.ps1: non modificare a mano. La logica e' in BAT\GIT_REPOSITORY.ps1 (97_REGOLE\PROCESSO.md, sezione Git).
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0..\BAT\GIT_REPOSITORY.ps1" -Azione GitHub -Cartella "03_CODICI"
if not defined NAVIGATORE_RUST pause
