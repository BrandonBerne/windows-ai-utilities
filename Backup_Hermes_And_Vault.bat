@echo off
setlocal EnableDelayedExpansion
set "GDRIVE=G:\My Drive\Backups"

echo ==================================================
echo  Running on: %COMPUTERNAME%
echo ==================================================

if not exist "%GDRIVE%\" (
    echo [WARN] Google Drive not found at G:\My Drive\Backups - creating folder if G:\ exists...
    if exist "G:\My Drive\" mkdir "%GDRIVE%"
)

:: --------------------------------------------------
:: 1. HERMES BACKUP (runs wherever HermesShared exists)
:: --------------------------------------------------
if exist "%USERPROFILE%\HermesShared\" (
    echo.
    echo [1/2] Backing up HermesShared to Google Drive...
    if exist "G:\My Drive\" (
        robocopy "%USERPROFILE%\HermesShared" "%GDRIVE%\Hermes\HermesShared" /MIR /XF *.lock *Zone.Identifier /XD Obsidian_Vault /R:2 /W:5 /NP
    ) else (
        echo [SKIP] G:\My Drive not mounted on this machine.
    )
)

if exist "%USERPROFILE%\HermesBackup\" (
    echo.
    echo [2/2] Backing up HermesBackup ^(WSL config^) to Google Drive...
    if exist "G:\My Drive\" (
        robocopy "%USERPROFILE%\HermesBackup" "%GDRIVE%\Hermes\HermesBackup" /MIR /R:2 /W:5 /NP
    )
)

:: --------------------------------------------------
:: 2. OBSIDIAN VAULT BACKUP (runs on desktop PC)
:: --------------------------------------------------
if exist "C:\Obsidian_Vault\" (
    echo.
    echo [Vault] Backing up C:\Obsidian_Vault to Google Drive...
    if exist "G:\My Drive\" (
        robocopy "C:\Obsidian_Vault" "%GDRIVE%\Obsidian_Vault" /MIR /XD ".trash" "_Quarantine" /XF "*.lock" /R:2 /W:5 /NP
    ) else (
        echo [SKIP] G:\My Drive not mounted on this machine.
    )

    :: Optional: mirror to offline backup drive if mounted as D:\ or W:\
    for %%D in (D W) do (
        if exist "%%D:\Backups\" (
            echo.
            echo [Vault] Mirroring C:\Obsidian_Vault to %%D:\Backups\Obsidian_Vault...
            robocopy "C:\Obsidian_Vault" "%%D:\Backups\Obsidian_Vault" /MIR /XD ".trash" "_Quarantine" /XF "*.lock" /R:2 /W:5 /NP
        )
    )
)

echo.
echo ==================================================
echo  Done! Robocopy exit codes 0-3 = Success.
echo ==================================================
pause
