@echo off
REM Launch the OpenJarvis unified web chat UI at http://127.0.0.1:8080
setlocal
cd /d "%~dp0"
set "PYTHONPATH=%~dp0src"
".venv\Scripts\python.exe" -m openjarvis.assistant web %*
endlocal
