@echo off
title Instalar Sociograma CEIP Alcazar y Serrano
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0instalar.ps1"
if errorlevel 1 pause
