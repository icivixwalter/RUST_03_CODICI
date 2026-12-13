@echo off
REM GIT_CODICI_4_REPORT_COMMIT.BAT - RUST_03_CODICI (03_CODICI): report dei commit, collettivi e singoli.
REM Generato da BAT\GENERA_BAT_GIT.ps1: non modificare a mano. La logica e' in BAT\GIT_REPOSITORY.ps1 (97_REGOLE\PROCESSO.md, sezione Git).
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0..\BAT\GIT_REPOSITORY.ps1" -Azione ReportCommit -Cartella "03_CODICI"
if not defined NAVIGATORE_RUST pause
