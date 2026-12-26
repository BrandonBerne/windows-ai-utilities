# Self-elevate to Administrator if not already running as Admin
if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Start-Process powershell.exe "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`"" -Verb RunAs
    exit
}

Write-Host "Restoring default Windows memory management..." -ForegroundColor Cyan

# Re-enable Memory Compression
Enable-MMAgent -MemoryCompression

# Re-enable and start SysMain (Superfetch)
Set-Service -Name "SysMain" -StartupType Automatic
Start-Service -Name "SysMain" -ErrorAction SilentlyContinue

# Verify changes
$mmStatus = (Get-MMAgent).MemoryCompression
$sysMainStatus = (Get-Service -Name "SysMain").Status

Write-Host "`n--- Verification ---" -ForegroundColor Green
Write-Host "Memory Compression Enabled : $mmStatus"
Write-Host "SysMain Service Status     : $sysMainStatus"

Start-Sleep -Seconds 4
