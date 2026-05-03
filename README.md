# tix_bot (個人整理版)

此專案為個人使用整理版本，用於自動化票務流程操作。

## 原始程式碼來源聲明
原始程式碼來源：
https://github.com/lovefirst02/tix_bot

## 主要檔案
- run_bot.py：主啟動程式
- chrome_tixcraft.py：主要自動化流程
- settings.py：設定介面
- settings.json：執行設定檔
- setup.bat：初始化安裝
- run.bat：快速啟動

## 快速開始
1. 執行 setup.bat
2. 執行 settings.bat 設定參數
3. 執行 run.bat 開始使用

## 備註
- 已透過 .gitignore 排除 venv、快取與驗證碼圖片等非必要上傳內容。
- 建議在上傳前確認 settings.json 是否含個人敏感資訊（帳號、偏好設定等）。
