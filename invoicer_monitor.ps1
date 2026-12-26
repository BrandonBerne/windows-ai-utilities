param(
    [string]$Url = $env:INVOICER_HEALTH_URL,
    [string]$WorkDir = $env:INVOICER_WORK_DIR
)

if (-not $Url) {
    $Url = "http://localhost:8000/health"
}
if (-not $WorkDir) {
    $WorkDir = Join-Path $PSScriptRoot ".."
}

$currentHour = (Get-Date).Hour

# Only run if hour is between 6 (6 AM) and 21 (9 PM)
if ($currentHour -ge 6 -and $currentHour -lt 21) {
    try {
        $response = Invoke-WebRequest -Uri $Url -Method Get -UseBasicParsing -ErrorAction Stop
        Write-Output "$(Get-Date): Site is UP (Status: $($response.StatusCode))."
    } catch {
        Write-Output "$(Get-Date): Site is DOWN or Unreachable. Rebuilding container..."
        Set-Location -Path $WorkDir
        docker compose up -d --build
    }
} else {
    Write-Output "$(Get-Date): Outside monitoring window (6AM-9PM). Skipping."
}
