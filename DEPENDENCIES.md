# 依賴套件說明

## 📦 自動安裝的 Python 套件（通過 pip）

以下套件會在執行 `setup.bat` 時自動安裝：

### 核心功能套件
- **selenium** (>=4.0.0) - 瀏覽器自動化控制
- **undetected-chromedriver** - 繞過反爬蟲檢測的 ChromeDriver
- **selenium-stealth** - 增強 Selenium 隱蔽性

### 網絡與加密
- **requests** - HTTP 請求處理
- **urllib3** (>=1.21.1) - HTTP 客戶端
- **certifi** - SSL 憑證
- **chardet** - 字元編碼檢測
- **cryptography** - 加密功能
- **idna** - 國際化域名支援

### 驗證碼識別
- **pytesseract** - Tesseract OCR 的 Python 介面
- **ddddocr** - 深度學習驗證碼識別
- **Pillow** - 圖像處理庫
- **numpy** (==1.21) - 數值計算
- **daal** (==2021.4.0) - Intel 數據分析加速庫

### 輔助功能
- **pyperclip** - 剪貼簿操作
- **playsound** - 音效播放

### Python 標準庫（無需安裝）
- **tkinter** - GUI 界面（Python 內建）
- **json** - JSON 處理（Python 內建）
- **os, sys** - 系統操作（Python 內建）
- **platform** - 平台資訊（Python 內建）
- **datetime, time** - 時間處理（Python 內建）
- **re** - 正則表達式（Python 內建）

## 🔧 需要獨立安裝的程式

### 必需
1. **Python 3.7+**
   - 下載: https://www.python.org/downloads/
   - ⚠️ 安裝時必須勾選 "Add Python to PATH"

2. **Google Chrome 瀏覽器**
   - 下載: https://www.google.com/chrome/
   - ChromeDriver 會自動下載，無需手動安裝

### 可選
3. **Tesseract OCR**（用於驗證碼識別）
   - 下載: https://github.com/UB-Mannheim/tesseract/wiki
   - 建議安裝路徑: `C:\Program Files\Tesseract-OCR\`
   - 或執行 `install_tesseract.bat` 查看安裝說明
   - ⚠️ 不安裝不影響搶票功能，只會無法使用 OCR 自動識別驗證碼

## 🎯 安裝順序

### 首次安裝
```
1. 安裝 Python 3.7+ （勾選 Add to PATH）
2. 安裝 Google Chrome
3. [可選] 安裝 Tesseract OCR
4. 執行 setup.bat（自動安裝所有 Python 套件）
```

### 檢查安裝
```bash
# 檢查 Python
python --version

# 檢查 pip
pip --version

# 檢查已安裝的套件
pip list
```

## 🔍 套件版本說明

### 指定版本的原因

- **numpy==1.21**: 與 daal 2021.4.0 版本相容
- **daal==2021.4.0**: 特定版本以確保穩定性
- **selenium>=4.0.0**: 使用 Selenium 4 的新 API

### 升級套件
```bash
# 進入虛擬環境
venv\Scripts\activate

# 升級特定套件（非鎖定版本的）
pip install --upgrade selenium
pip install --upgrade undetected-chromedriver

# 升級所有套件（謹慎使用）
pip install --upgrade -r pip-reg.txt
```

## ⚠️ 常見問題

### Q: 為什麼需要這麼多套件？
A: 
- **selenium 系列**: 核心的瀏覽器自動化功能
- **OCR 相關**: 提供多種驗證碼識別方案（Tesseract + ddddocr）
- **網絡相關**: 處理 HTTP 請求和加密連接
- **輔助工具**: 提升使用體驗（音效提示、剪貼簿等）

### Q: 可以移除某些套件嗎？
A: 
- **不可移除**: selenium, undetected-chromedriver（核心功能）
- **可移除**: pytesseract, ddddocr（如果不使用 OCR）
- **可移除**: playsound（如果不需要音效提示）

### Q: 套件安裝失敗怎麼辦？
A: 
1. 確認網絡連接正常
2. 升級 pip: `python -m pip install --upgrade pip`
3. 單獨安裝失敗的套件: `pip install <套件名>`
4. 查看錯誤訊息並搜尋解決方案

### Q: Tesseract 是必需的嗎？
A: 
- **不是必需的**
- 只有當你想使用 OCR 自動識別驗證碼時才需要
- 不安裝不影響其他所有功能
- pytesseract 套件會安裝，但沒有 Tesseract 程式就無法運作

## 📊 磁碟空間需求

- Python 套件: 約 500-800 MB
- Tesseract OCR: 約 200 MB
- 虛擬環境: 約 100-200 MB
- **總計**: 約 1-1.2 GB

## 🔄 更新依賴

當專案更新時，重新執行安裝：
```bash
# 方法 1: 重新執行 setup.bat
setup.bat

# 方法 2: 手動更新
venv\Scripts\activate
pip install -r pip-reg.txt --upgrade
```
