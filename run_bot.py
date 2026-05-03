#!/usr/bin/env python3
#encoding=utf-8
"""
快速啟動 MaxBot 的腳本
"""
import os
import sys

# 添加當前目錄到 Python 路徑
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

# 直接執行 chrome_tixcraft.py 的 main() 函數
if __name__ == "__main__":
    from chrome_tixcraft import main
    try:
        main()
    except KeyboardInterrupt:
        print("\n\nBot stopped by user (Ctrl+C)")
        sys.exit(0)
    except Exception as e:
        print(f"\n\nError: {str(e)}")
        import traceback
        traceback.print_exc()
        sys.exit(1)
