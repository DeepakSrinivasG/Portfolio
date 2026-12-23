@echo off
rem Shows the exact files that will be uploaded to GitHub, at http://localhost:8085/
start "Deepak upload check - leave this open" /min powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0server\server.ps1" -Port 8085 -Folder "%~dp0..\deepak_portfolio_publish"
