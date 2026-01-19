# Scheduled backup script for Andy's Pub & Butchery Management System
# Set this script to run as a scheduled task in Windows Task Scheduler

# Navigate to the project directory
Set-Location -Path "C:\Users\202307179\Videos\GaMalome (3)\GaMalome\andysystem"

# Activate the virtual environment
& "..\env\Scripts\Activate.ps1"

# Run the backup command
python manage.py backup_system

# Log the backup
$timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
Add-Content -Path "..\backup_log.txt" -Value "Backup completed at $timestamp"

Write-Host "Backup completed at $timestamp"
