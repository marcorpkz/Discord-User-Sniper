@echo off
REM Gera "dist\Discord Sniper 45s.exe" (precisa do PyInstaller: pip install pyinstaller)
cd /d "%~dp0"
python tools\make_version_info.py || exit /b 1
python -m PyInstaller --noconfirm --clean --onefile --windowed ^
  --name "Discord Sniper 45s" ^
  --icon "assets\icon.ico" ^
  --version-file "build\version_info.txt" ^
  --add-data "words;words" ^
  --add-data "assets;assets" ^
  --collect-data customtkinter ^
  --exclude-module numpy ^
  sniper_dashboard.py
