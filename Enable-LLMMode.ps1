# Self-elevate to Administrator if not already running as Admin
if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Start-Process powershell.exe "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`"" -Verb RunAs
    exit
}

Write-Host "Freeing up RAM for Local LLMs..." -ForegroundColor Cyan

# Disable Memory Compression
Disable-MMAgent -MemoryCompression

# Stop and disable SysMain (Superfetch)
Stop-Service -Name "SysMain" -Force -ErrorAction SilentlyContinue
Set-Service -Name "SysMain" -StartupType Disabled

# Verify changes
$mmStatus = (Get-MMAgent).MemoryCompression
$sysMainStatus = (Get-Service -Name "SysMain").Status
$freeRamGB = [math]::Round((Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory / 1MB, 2)

Write-Host "`n--- Verification ---" -ForegroundColor Green
Write-Host "Memory Compression Enabled : $mmStatus"
Write-Host "SysMain Service Status     : $sysMainStatus"
Write-Host "Available Free RAM         : $freeRamGB GB"

Start-Sleep -Seconds 4
