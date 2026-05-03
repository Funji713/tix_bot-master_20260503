@echo off
chcp 65001 >nul
echo ========================================
echo    啟動 TixBot 主程式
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

REM 直接使用虛擬環境中的 Python 運行主程式
venv\Scripts\python.exe run_bot.py

if errorlevel 1 (
    echo.
    echo [錯誤] 程式執行失敗
    pause
)
