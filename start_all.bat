@echo off
title SmartCampus AI Launcher
echo ========================================================
echo   Launching Smart Campus AI Entry Management System
echo ========================================================

echo [1/3] Starting Django REST Backend...
start "SmartCampus AI - Backend" cmd /k "cd /d %~dp0backend && python manage.py runserver 0.0.0.0:8000"

timeout /t 3 /nobreak >nul

echo [2/3] Starting React Vite Frontend...
start "SmartCampus AI - Frontend" cmd /k "cd /d %~dp0frontend && npm.cmd run dev"

timeout /t 3 /nobreak >nul

echo [3/3] Opening browser at http://localhost:3000/ ...
start http://localhost:3000/

echo ========================================================
echo   System running!
echo   Frontend : http://localhost:3000/
echo   Backend  : http://127.0.0.1:8000/api/
echo   Admin    : http://127.0.0.1:8000/admin/
echo ========================================================

