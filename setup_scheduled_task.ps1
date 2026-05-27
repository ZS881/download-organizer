# Setup scheduled task for download folder organization
# Run this script as Administrator

param(
    [string]$TaskName = "OrganizeDownloads",
    [string]$Schedule = "Daily",
    [string]$Time = "09:00"
)

# Check if running as Administrator
$isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    Write-Host "Error: This script must be run as Administrator!" -ForegroundColor Red
    Write-Host "Right-click PowerShell and select 'Run as Administrator'" -ForegroundColor Yellow
    pause
    exit
}

# Get script path
$scriptPath = Join-Path $env:USERPROFILE "organize_downloads_en.ps1"

# Check if script exists
if (-not (Test-Path $scriptPath)) {
    Write-Host "Error: Script not found at $scriptPath" -ForegroundColor Red
    pause
    exit
}

# Create scheduled task
$action = New-ScheduledTaskAction -Execute "PowerShell.exe" -Argument "-ExecutionPolicy Bypass -File `"$scriptPath`""
$trigger = New-ScheduledTaskTrigger -Daily -At $Time
$settings = New-ScheduledTaskSettingsSet -StartWhenAvailable -DontStopOnIdleEnd -AllowStartIfOnBatteries

# Register task
try {
    Register-ScheduledTask -TaskName $TaskName -Action $action -Trigger $trigger -Settings $settings -Description "Auto-organize download folder and backup important files"
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "Scheduled task created successfully!" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "Task Name: $TaskName" -ForegroundColor Cyan
    Write-Host "Schedule: $Schedule at $Time" -ForegroundColor Cyan
    Write-Host "Script: $scriptPath" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "The task will run automatically every day at $Time" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "To manage this task:" -ForegroundColor White
    Write-Host "1. Open Task Scheduler (taskschd.msc)" -ForegroundColor White
    Write-Host "2. Find '$TaskName' in the task list" -ForegroundColor White
    Write-Host ""
}
catch {
    Write-Host "Error creating scheduled task: $_" -ForegroundColor Red
}

pause