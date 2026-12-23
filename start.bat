@echo off
start "Deepak portfolio server - leave this open" /min powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0server\server.ps1"
