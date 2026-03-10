Write-Host "--- MIDI & Audio Service Deep Fix ---" -ForegroundColor Yellow

# 1. Stop services in reverse dependency order to prevent hangs
Write-Host "Stopping services to clear hangs..." -ForegroundColor Cyan
$stopOrder = @("Audiosrv", "AudioEndpointBuilder", "MMCSS", "midisrv")
foreach ($s in $stopOrder) {
    try {
        if ((Get-Service -Name $s).Status -ne 'Stopped') {
            Write-Host "Stopping $s..." -NoNewline
            Stop-Service -Name $s -Force -ErrorAction Stop
            Write-Host " Done." -ForegroundColor Green
        }
    } catch {
        Write-Host " Failed or already stopping: $_" -ForegroundColor Gray
    }
}

# 2. Restore AudioSrv Dependencies (MMCSS is often removed by game optimizers)
Write-Host "`nRestoring AudioSrv dependencies..." -ForegroundColor Cyan
$path = "HKLM:\SYSTEM\CurrentControlSet\Services\Audiosrv"
$currentDeps = (Get-ItemProperty -Path $path).DependOnService
if ("MMCSS" -notin $currentDeps) {
    $newDeps = $currentDeps + "MMCSS"
    Set-ItemProperty -Path $path -Name DependOnService -Value $newDeps
    Write-Host "Restored MMCSS dependency." -ForegroundColor Green
} else {
    Write-Host "MMCSS dependency already exists." -ForegroundColor Gray
}

# 3. Configure and Start Services in correct order
Write-Host "`nStarting services in dependency order..." -ForegroundColor Cyan
$startOrder = @("MMCSS", "AudioEndpointBuilder", "Audiosrv", "midisrv", "hidserv")
foreach ($s in $startOrder) {
    Write-Host "Starting $s..." -NoNewline
    try {
        Set-Service -Name $s -StartupType Automatic
        Start-Service -Name $s -ErrorAction Stop
        Write-Host " Running." -ForegroundColor Green
    } catch {
        Write-Host " Error: $_" -ForegroundColor Red
    }
}

# 4. Check for Game Optimizer Registry Blocks
Write-Host "`nChecking for performance registry blocks..." -ForegroundColor Cyan
$perfKey = "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile"
if (Test-Path $perfKey) {
    Set-ItemProperty -Path $perfKey -Name SystemResponsiveness -Value 20
    Write-Host "Reset SystemResponsiveness to default (20)." -ForegroundColor Green
}

Write-Host "`n--- Final Service Status ---" -ForegroundColor Yellow
Get-Service -Name $startOrder | Select-Object Name, Status, StartType

Write-Host "`nDone! Restart your DAW now." -ForegroundColor Green
Pause
