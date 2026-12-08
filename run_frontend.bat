@echo off
title SmartCampus AI - Frontend Server (React Vite)
cd /d "%~dp0frontend"
echo ========================================================
echo   Starting Smart Campus AI Frontend (React + Vite)
echo   Listening on http://localhost:3000/
echo ========================================================
cmd /c "npm.cmd run dev"
pause

