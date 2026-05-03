@echo off
chcp 65001 >nul
echo ========================================
echo    開啟 TixBot 設定界面
echo ========================================
echo.

REM 獲取當前目錄
set "SCRIPT_DIR=%~dp0"
cd /d "%SCRIPT_DIR%"

REM 檢查虛擬環境是否存在
if not exist "venv\Scripts\python.exe" (
    echo [錯誤] 虛擬環境不存在
    echo 請先執行 setup.bat 進行安裝設定
    echo.
    pause
    exit /b 1
)

REM 直接使用虛擬環境中的 Python 運行設定程式
venv\Scripts\python.exe settings.py

if errorlevel 1 (
    echo.
    echo [錯誤] 設定界面啟動失敗
    pause
)
