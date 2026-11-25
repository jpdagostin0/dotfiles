#!/usr/bin/python3
"""Wallpaper Recolor: a small local web app that recolors the wallpaper with the
Catppuccin Mocha palette at an adjustable intensity.

    wallpaper-recolor            start the server (if needed) and open the app in the browser
    wallpaper-recolor --serve    run the server only

The page (index.html) does the recoloring on the GPU (WebGL2). This server only:
  GET  /            the app
  GET  /source      the source image (~/Pictures/wallpaper-upscaled.png)
  POST /apply       body = PNG; saves it as ~/wallpaper.png and reloads swaybg
"""
import http.server
import os
import shutil
import subprocess
import sys
import time
import urllib.request
import webbrowser
from pathlib import Path

HOST, PORT = "127.0.0.1", 8765
HERE = Path(__file__).resolve().parent
HOME = Path.home()
SOURCE = HOME / "Pictures" / "wallpaper-upscaled.png"
FALLBACK_SOURCE = HOME / "Pictures" / "wallpaper-original.png"
TARGET = HOME / "wallpaper.png"


def source_path() -> Path:
    return SOURCE if SOURCE.exists() else FALLBACK_SOURCE


def reload_swaybg() -> None:
    subprocess.run(["pkill", "-x", "swaybg"], check=False)
    subprocess.Popen(["swaybg", "-m", "fill", "-i", str(TARGET)],
                     stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL,
                     start_new_session=True)


class Handler(http.server.BaseHTTPRequestHandler):
    def log_message(self, format, *args):  # quiet
        pass

    def _send_file(self, path: Path, ctype: str) -> None:
        data = path.read_bytes()
        self.send_response(200)
        self.send_header("Content-Type", ctype)
        self.send_header("Content-Length", str(len(data)))
        self.send_header("Cache-Control", "no-store")
        self.end_headers()
        self.wfile.write(data)

    def do_GET(self):
        if self.path in ("/", "/index.html"):
            self._send_file(HERE / "index.html", "text/html; charset=utf-8")
        elif self.path.startswith("/source"):
            self._send_file(source_path(), "image/png")
        elif self.path == "/ping":
            self.send_response(204); self.end_headers()
        else:
            self.send_error(404)

    def do_POST(self):
        if self.path != "/apply":
            self.send_error(404); return
        n = int(self.headers.get("Content-Length", "0"))
        data = self.rfile.read(n)
        if not data.startswith(b"\x89PNG"):
            self.send_error(400, "expected a PNG"); return
        tmp = TARGET.with_suffix(".png.tmp")
        tmp.write_bytes(data)
        os.replace(tmp, TARGET)  # atomic: swaybg/hyprlock never see a half-written file
        reload_swaybg()
        self.send_response(200)
        self.send_header("Content-Type", "text/plain")
        self.end_headers()
        self.wfile.write(f"saved {TARGET}".encode())


def serving() -> bool:
    try:
        with urllib.request.urlopen(f"http://{HOST}:{PORT}/ping", timeout=0.5):
            return True
    except Exception:
        return False


def serve() -> None:
    http.server.ThreadingHTTPServer.allow_reuse_address = True
    http.server.ThreadingHTTPServer((HOST, PORT), Handler).serve_forever()


def main() -> None:
    if "--serve" in sys.argv:
        serve(); return
    if not serving():
        subprocess.Popen([sys.executable, str(Path(__file__).resolve()), "--serve"],
                         stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL,
                         start_new_session=True)
        for _ in range(50):
            if serving():
                break
            time.sleep(0.1)
    url = f"http://{HOST}:{PORT}/"
    browser = shutil.which("helium")
    if browser:
        subprocess.Popen([browser, f"--app={url}"], stdout=subprocess.DEVNULL,
                         stderr=subprocess.DEVNULL, start_new_session=True)
    else:
        webbrowser.open(url)


if __name__ == "__main__":
    main()
