# Windows AI & Utility Scripts

Lightweight PowerShell and batch utilities for local LLM memory tuning, health monitoring, and backups on Windows.

## Scripts

- **`Enable-LLMMode.ps1`** — Self-elevates and disables Windows Memory Compression and `SysMain` (Superfetch) to free up RAM for local LLMs.
- **`Disable-LLMMode.ps1`** — Self-elevates and restores default Windows Memory Compression and `SysMain` settings.
- **`invoicer_monitor.ps1`** — Scheduled health-check script that checks a service `/health` endpoint between 6 AM and 9 PM and runs `docker compose up -d --build` if unreachable. Pass `-Url` / `-WorkDir` or set `INVOICER_HEALTH_URL` and `INVOICER_WORK_DIR`.
- **`Backup_Hermes_And_Vault.bat`** — Mirrors `%USERPROFILE%\HermesShared`, `%USERPROFILE%\HermesBackup`, and `C:\Obsidian_Vault` to Google Drive for Desktop (`G:\My Drive\Backups`) and an optional offline backup drive (`D:\` or `W:\`).

## Usage

```powershell
.\Enable-LLMMode.ps1
.\Disable-LLMMode.ps1
.\invoicer_monitor.ps1 -Url "http://localhost:8000/health" -WorkDir "C:\path\to\app"
```
