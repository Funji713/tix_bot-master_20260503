@echo off
chcp 65001 >nul
echo ========================================
echo    TixBot 自動安裝設定程式
echo ========================================
echo.

REM 嘗試找到 Python
set "PYTHON_CMD="

REM 方法 1: 檢查系統 PATH 中的 python
python --version >nul 2>&1
if not errorlevel 1 (
    set "PYTHON_CMD=python"
    goto :found_python
)

REM 方法 2: 檢查 Anaconda3 (常見安裝位置)
if exist "%USERPROFILE%\anaconda3\python.exe" (
    set "PYTHON_CMD=%USERPROFILE%\anaconda3\python.exe"
    goto :found_python
)
if exist "D:\anaconda3\python.exe" (
    set "PYTHON_CMD=D:\anaconda3\python.exe"
    goto :found_python
)
if exist "C:\ProgramData\anaconda3\python.exe" (
    set "PYTHON_CMD=C:\ProgramData\anaconda3\python.exe"
    goto :found_python
)

REM 方法 3: 檢查標準 Python 安裝位置
if exist "C:\Python3\python.exe" (
    set "PYTHON_CMD=C:\Python3\python.exe"
    goto :found_python
)
for %%v in (313 312 311 310 39 38 37) do (
    if exist "C:\Python%%v\python.exe" (
        set "PYTHON_CMD=C:\Python%%v\python.exe"
        goto :found_python
    )
    if exist "%LOCALAPPDATA%\Programs\Python\Python%%v\python.exe" (
        set "PYTHON_CMD=%LOCALAPPDATA%\Programs\Python\Python%%v\python.exe"
        goto :found_python
    )
)

REM 如果都找不到 Python
echo [錯誤] 未檢測到 Python，請先安裝 Python 3.7 或更高版本
echo.
echo 請從以下網址下載並安裝 Python:
echo https://www.python.org/downloads/
echo.
echo 安裝時請勾選 "Add Python to PATH"
echo.
echo 或者，如果您已安裝 Anaconda，請確保在 Anaconda Prompt 中執行此程式
pause
exit /b 1

:found_python
echo [✓] 檢測到 Python
"%PYTHON_CMD%" --version
echo.

REM 檢查 Python 版本
for /f "tokens=2" %%i in ('"%PYTHON_CMD%" --version 2^>^&1') do set PYTHON_VERSION=%%i
echo Python 版本: %PYTHON_VERSION%
echo.

REM 獲取當前目錄
set "SCRIPT_DIR=%~dp0"
cd /d "%SCRIPT_DIR%"

echo [步驟 1/5] 檢查虛擬環境...
if exist "venv\" (
    echo [✓] 虛擬環境已存在
) else (
    echo [→] 正在創建虛擬環境...
    "%PYTHON_CMD%" -m venv venv
    if errorlevel 1 (
        echo [錯誤] 虛擬環境創建失敗
        pause
        exit /b 1
    )
    echo [✓] 虛擬環境創建完成
)
echo.

echo [步驟 2/5] 激活虛擬環境...
call venv\Scripts\activate.bat
if errorlevel 1 (
    echo [錯誤] 虛擬環境激活失敗
    pause
    exit /b 1
)
echo [✓] 虛擬環境已激活
echo.

echo [步驟 3/5] 升級 pip...
"%PYTHON_CMD%" -m pip install --upgrade pip --quiet
if errorlevel 1 (
    echo [警告] pip 升級失敗，繼續安裝...
) else (
    echo [✓] pip 已升級到最新版本
)
echo.

echo [步驟 4/5] 安裝依賴套件...
echo 這可能需要幾分鐘時間，請稍候...
echo.
if exist "pip-reg.txt" (
    pip install -r pip-reg.txt
    if errorlevel 1 (
        echo [錯誤] 套件安裝失敗
        echo 請檢查網絡連接或手動執行: pip install -r pip-reg.txt
        pause
        exit /b 1
    )
    echo.
    echo [✓] 所有套件安裝完成
) else (
    echo [錯誤] 找不到 pip-reg.txt 文件
    pause
    exit /b 1
)
echo.

echo [步驟 5/6] 檢查 Chrome 瀏覽器...
where chrome.exe >nul 2>&1
if errorlevel 1 (
    echo [警告] 未檢測到 Chrome 瀏覽器
    echo 請確保已安裝 Google Chrome 瀏覽器
    echo 下載網址: https://www.google.com/chrome/
    echo.
) else (
    echo [✓] 檢測到 Chrome 瀏覽器
)
echo.

echo [步驟 6/6] 檢查 Tesseract OCR...
if exist "C:\Program Files\Tesseract-OCR\tesseract.exe" (
    echo [✓] 檢測到 Tesseract OCR
) else (
    echo [警告] 未檢測到 Tesseract OCR
    echo.
    echo Tesseract OCR 用於驗證碼識別（可選功能）
    echo 如果需要 OCR 功能，請安裝 Tesseract OCR:
    echo.
    echo 1. 下載網址: https://github.com/UB-Mannheim/tesseract/wiki
    echo 2. 下載 tesseract-ocr-w64-setup-5.x.x.exe
    echo 3. 安裝到 C:\Program Files\Tesseract-OCR\
    echo 4. 或安裝後在設定界面中指定執行檔路徑
    echo.
    echo 注意: 不安裝 Tesseract 不影響其他功能，但無法使用 OCR 識別驗證碼
)
echo.

echo ========================================
echo    安裝完成！
echo ========================================
echo.
echo 下一步操作:
echo 1. 雙擊執行 run.bat 啟動程式
echo 2. 或執行 settings.bat 打開設定界面
echo 3. 首次使用請先在設定中配置您的偏好
echo.
echo 注意事項:
echo - 確保已安裝 Google Chrome 瀏覽器
echo - 程式會自動下載對應的 ChromeDriver
echo - 如遇到問題請查看 README.md
echo.
pause
