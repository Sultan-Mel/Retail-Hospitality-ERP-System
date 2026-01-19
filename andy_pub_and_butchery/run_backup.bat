@echo off
REM Scheduled backup script for Andy's Pub & Butchery Management System
REM Set this script to run as a scheduled task in Windows Task Scheduler

REM Navigate to the project directory
cd /d "C:\Users\202307179\Videos\GaMalome (3)\GaMalome\andysystem"

REM Activate the virtual environment
call "..\env\Scripts\activate.bat"

REM Run the backup command
python manage.py backup_system

REM Deactivate the virtual environment
call deactivate

echo Backup completed at %date% %time%
