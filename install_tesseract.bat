@echo off
chcp 65001 >nul
echo ========================================
echo    Tesseract OCR 安裝說明
echo ========================================
echo.
echo Tesseract OCR 用於自動識別驗證碼（可選功能）
echo.
echo 檢查是否已安裝...
if exist "C:\Program Files\Tesseract-OCR\tesseract.exe" (
    echo [✓] 已檢測到 Tesseract OCR
    echo 安裝路徑: C:\Program Files\Tesseract-OCR\tesseract.exe
    echo.
    echo 您已安裝 Tesseract OCR，無需重複安裝
    pause
    exit /b 0
)

echo [!] 未檢測到 Tesseract OCR
echo.
echo ========================================
echo 安裝方法：
echo ========================================
echo.
echo 1. 正在開啟下載頁面...
echo    下載 tesseract-ocr-w64-setup-5.x.x.exe
echo.
echo 2. 執行安裝程式
echo.
echo 3. 建議安裝到預設路徑:
echo    C:\Program Files\Tesseract-OCR\
echo.
echo 4. 安裝完成後，程式會自動檢測
echo.
echo ========================================
echo.

REM 開啟下載頁面
start https://github.com/UB-Mannheim/tesseract/wiki

echo 按任意鍵繼續...
pause >nul

echo.
echo ========================================
echo 提示：
echo ========================================
echo.
echo - 不安裝 Tesseract 不影響搶票功能
echo - 只有 OCR 驗證碼識別功能會無法使用
echo - 如果安裝到其他路徑，請在設定界面中修改路徑
echo.
pause
