@echo off
REM GIT_CODICI_2_SALVA.BAT - RUST_03_CODICI (03_CODICI): commit (chiede il messaggio) e push con SI, anche dei micro che ha sotto.
REM Generato da BAT\GENERA_BAT_GIT.ps1: non modificare a mano. La logica e' in BAT\GIT_REPOSITORY.ps1 (97_REGOLE\PROCESSO.md, sezione Git).
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0..\BAT\GIT_REPOSITORY.ps1" -Azione Salva -Chiedi -Cartella "03_CODICI"
if not defined NAVIGATORE_RUST pause
