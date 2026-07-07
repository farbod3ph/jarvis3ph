@echo off
REM Launch the OpenJarvis unified terminal chat.
setlocal
cd /d "%~dp0"
set "PYTHONPATH=%~dp0src"
".venv\Scripts\python.exe" -m openjarvis.assistant chat %*
endlocal
