@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo Instaluji pomocny balicek edge-tts...
where py >nul 2>nul && (set PY=py) || (set PY=python)
%PY% -m pip install --quiet --upgrade edge-tts
if errorlevel 1 (
  echo.
  echo Python neni nainstalovany. Nainstalujte "Python 3.12" z Microsoft Store a spustte znovu.
  pause
  exit /b 1
)
echo Vytvarim nahravky...
%PY% vytvor_hlas.py
