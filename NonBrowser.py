import requests
import json
import base64
from PIL import Image
from io import BytesIO

class NonBrowser():
    def __init__(self) -> None:
        self.Session = requests.session()
        self.url = "https://tixcraft.com/ticket/captcha"
        self.refresh_url = "https://tixcraft.com/ticket/captcha?refresh=1"

    def Set_cookies(self,cookies:dict):
        for cookie in cookies:
            self.Session.cookies.set(cookie["name"],cookie["value"])
        return True

    def set_headers(self,header:str):
        self.Session.headers = header

    def Request_Captcha(self):
        try:
            result = self.Session.get(self.url, stream=True)
        except Exception:
            return None

        if result.status_code != 200:
            print(f"[CAPTCHA] Request failed: status={result.status_code}")
            return None

        content_type = result.headers.get("Content-Type", "").lower()
        content = result.content

        # Some responses are JSON or HTML when cookie/session is invalid.
        if "application/json" in content_type:
            try:
                json_data = result.json()
                captcha_url = json_data.get("url", "")
                if captcha_url:
                    result = self.Session.get(captcha_url, stream=True)
                    if result.status_code == 200:
                        content = result.content
                    else:
                        print(f"[CAPTCHA] JSON url fetch failed: status={result.status_code}")
                        return None
            except Exception:
                print("[CAPTCHA] JSON parse failed")
                return None

        if "text/html" in content_type:
            print("[CAPTCHA] HTML response, trying refresh endpoint")

        try:
            img = Image.open(BytesIO(content))
        except Exception:
            # Fallback: try refresh endpoint to obtain captcha URL.
            refresh_url = self.Request_Refresh_Captcha()
            if refresh_url:
                try:
                    result = self.Session.get(refresh_url, stream=True)
                    if result.status_code == 200:
                        img = Image.open(BytesIO(result.content))
                    else:
                        print(f"[CAPTCHA] Refresh fetch failed: status={result.status_code}")
                        return None
                except Exception:
                    print("[CAPTCHA] Refresh fetch error")
                    return None
            else:
                print("[CAPTCHA] Refresh URL empty")
                return None

        output_buffer = BytesIO()
        img.save(output_buffer, format='JPEG')
        binary_data = output_buffer.getvalue()
        base64_data = base64.b64encode(binary_data)
        return base64_data

    def Request_Refresh_Captcha(self) -> str:
        try:
            result = self.Session.get(self.refresh_url, stream = True)
            if result.status_code == 200:
                json_data = json.loads(result.text)
                return json_data.get("url","")
            else:
                return ""
        except Exception as e:
            return ""