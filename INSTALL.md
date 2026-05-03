# TixBot 快速安裝指南

## 🚀 新用戶快速開始

### 方法一：自動安裝（推薦）

1. **雙擊執行 `setup.bat`**
   - 程式會自動檢查 Python 環境
   - 自動創建虛擬環境
   - 自動安裝所有依賴套件

2. **雙擊執行 `settings.bat`**
   - 開啟設定界面
   - 配置您的搶票偏好

3. **雙擊執行 `run.bat`**
   - 啟動搶票程式

### 方法二：手動安裝

如果自動安裝失敗，可以手動執行以下步驟：

```bash
# 1. 創建虛擬環境
python -m venv venv

# 2. 激活虛擬環境
venv\Scripts\activate

# 3. 升級 pip
python -m pip install --upgrade pip

# 4. 安裝依賴
pip install -r pip-reg.txt

# 5. 運行設定程式
python settings.py

# 6. 運行主程式
python run_bot.py
```

## 📋 系統需求

- **作業系統**: Windows 10/11
- **Python**: 3.7 或更高版本
- **瀏覽器**: Google Chrome（最新版本）
- **網絡**: 需要網絡連接以安裝套件
- **Tesseract OCR** (可選): 用於驗證碼識別功能

## ⚙️ 安裝 Python

如果尚未安裝 Python：

1. 前往 [Python 官網](https://www.python.org/downloads/)
2. 下載最新的 Python 3.x 版本
3. 安裝時 **務必勾選** "Add Python to PATH"
4. 完成安裝後重新啟動命令提示字元

## 🌐 安裝 Chrome 瀏覽器

1. 前往 [Chrome 官網](https://www.google.com/chrome/)
2. 下載並安裝最新版本
3. ChromeDriver 會由程式自動下載

## 🔤 安裝 Tesseract OCR（可選）

Tesseract OCR 用於自動識別驗證碼，如果您不需要此功能可以跳過。

### 為什麼需要安裝？

- **pytesseract** (Python 套件): 會通過 setup.bat 自動安裝
- **Tesseract OCR** (獨立程式): 需要手動安裝

### 安裝步驟：

1. 前往 [Tesseract 下載頁面](https://github.com/UB-Mannheim/tesseract/wiki)
2. 下載 `tesseract-ocr-w64-setup-5.x.x.exe`（選擇最新版本）
3. 執行安裝程式
4. 安裝路徑建議使用預設: `C:\Program Files\Tesseract-OCR\`
5. 安裝完成後，setup.bat 會自動檢測

### 自定義安裝路徑？

如果安裝到其他位置：
1. 記住安裝路徑（例如: `D:\Tools\Tesseract-OCR\tesseract.exe`）
2. 執行 settings.bat 開啟設定界面
3. 在「進階設定」標籤頁中修改「Tesseract 執行檔路徑」

### 不安裝的影響？

- ✅ 搶票功能正常運作
- ✅ 自動填表功能正常
- ❌ 無法使用 OCR 自動識別驗證碼
- 💡 遇到驗證碼時需要手動輸入

## 🎯 進階設定

### 搶票模式

程式提供兩種模式：

1. **搶票模式（Fast Mode）**
   - 適合開賣時搶票
   - 自動 0.5 秒刷新
   - 可設定開搶時間（會在開搶前 5 秒、開搶時、開搶後 0.5 秒自動刷新）

2. **蹲票模式（Wait Mode）**
   - 適合等待釋票
   - 可自定義刷新頻率
   - 適合長時間監控

### 關鍵設置

- **開搶時間**: 設定具體的開賣時間（支持 AM/PM 格式）
- **區域關鍵字**: 設定優先搶票的區域
- **日期關鍵字**: 設定優先搶票的場次

## 🔧 常見問題

### Q: setup.bat 執行失敗？
A: 確認已安裝 Python 且勾選了 "Add to PATH"

### Q: 套件安裝失敗？
A: 檢查網絡連接，或嘗試使用管理員權限執行

### Q: Chrome 找不到？
A: 確保已安裝 Google Chrome 瀏覽器

### Q: 虛擬環境激活失敗？
A: 手動執行 `venv\Scripts\activate.bat`

### Q: 需要安裝 Tesseract OCR 嗎？
A: **不是必需的**。Tesseract OCR 用於驗證碼自動識別：
- ✅ 不安裝：所有搶票功能正常，遇到驗證碼時手動輸入
- ✅ 安裝：可以自動識別驗證碼（但識別率不是 100%）
- 💡 建議：先不安裝，需要時再執行 `install_tesseract.bat`

### Q: pytesseract 和 Tesseract 有什麼區別？
A: 
- **pytesseract**: Python 套件，setup.bat 會自動安裝
- **Tesseract OCR**: 獨立程式，需要手動安裝
- 兩者都需要才能使用 OCR 功能

### Q: 安裝了 Tesseract 但還是不能用？
A: 
1. 確認安裝路徑是否為 `C:\Program Files\Tesseract-OCR\tesseract.exe`
2. 如果安裝在其他位置，執行 `settings.bat` 修改路徑
3. 在「進階設定」→「Tesseract 執行檔路徑」中設定正確路徑

## 📞 獲取幫助

如遇到問題：
1. 查看錯誤訊息
2. 確認系統需求是否滿足
3. 查看專案的 README.md 或 使用說明.md

## ⚠️ 注意事項

- 首次安裝需要網絡連接
- 建議使用管理員權限執行
- 確保防病毒軟體不會阻擋 Python 或批次腳本
- 定期更新 Chrome 瀏覽器到最新版本
