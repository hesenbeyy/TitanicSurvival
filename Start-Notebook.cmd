@echo off
cd /d "%~dp0"
".venv\Scripts\python.exe" -m jupyterlab --ip=127.0.0.1
