@echo off
title SmartCampus AI - Backend Server (Django)
cd /d "%~dp0backend"
echo ========================================================
echo   Starting Smart Campus AI Backend (Django REST API)
echo   Listening on http://127.0.0.1:8000/
echo ========================================================
python manage.py runserver 0.0.0.0:8000
pause

