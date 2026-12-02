#!/usr/bin/env python3
"""Copy a cursor theme (xcursor + hyprcursor) with its accent hue moved to a new colour.

usage: recolor-cursor.py SRC_DIR DST_DIR NEW_NAME FROM_HEX TO_HEX
Coloured pixels (HSV saturation > 0.12) take TO's hue; saturation and value are scaled by
TO/FROM so the accent lands on TO while shading is kept. Greys/black/white are untouched.
"""
import colorsys
import io
import os
import shutil
import struct
import sys
import zipfile

from PIL import Image

SRC, DST, NAME, FROM, TO = sys.argv[1:6]


def hsv(hexc):
    r, g, b = (int(hexc.lstrip("#")[i:i + 2], 16) / 255 for i in (0, 2, 4))
    return colorsys.rgb_to_hsv(r, g, b)


FH, FS, FV = hsv(FROM)
TH, TS, TV = hsv(TO)


def px(r, g, b):
    h, s, v = colorsys.rgb_to_hsv(r / 255, g / 255, b / 255)
    if s <= 0.12:
        return r, g, b
    r2, g2, b2 = colorsys.hsv_to_rgb(TH, min(1.0, s * TS / FS), min(1.0, v * TV / FV))
    return round(r2 * 255), round(g2 * 255), round(b2 * 255)


def recolor_image(im):
    im = im.convert("RGBA")
    im.putdata([(*px(r, g, b), a) if a else (r, g, b, a) for r, g, b, a in im.getdata()])
    return im


def recolor_xcursor(data):
    """Xcursor images are premultiplied ARGB little-endian; un-premultiply, recolour, re-premultiply."""
    buf = bytearray(data)
    _, _, _, ntoc = struct.unpack_from("<4sIII", buf, 0)
    for i in range(ntoc):
        typ, _, pos = struct.unpack_from("<III", buf, 16 + i * 12)
        if typ != 0xFFFD0002:
            continue
        _, _, _, _, w, h, _, _, _ = struct.unpack_from("<IIIIIIIII", buf, pos)
        off = pos + 36
        for p in range(w * h):
            b, g, r, a = buf[off + p * 4: off + p * 4 + 4]
            if a == 0:
                continue
            ur, ug, ub = (min(255, c * 255 // a) for c in (r, g, b))
            nr, ng, nb = px(ur, ug, ub)
            buf[off + p * 4: off + p * 4 + 4] = bytes((nb * a // 255, ng * a // 255, nr * a // 255, a))
    return bytes(buf)


def recolor_hlc(src, dst):
    with zipfile.ZipFile(src) as zi, zipfile.ZipFile(dst, "w", zipfile.ZIP_DEFLATED) as zo:
        for info in zi.infolist():
            data = zi.read(info)
            if info.filename.endswith(".png"):
                out = io.BytesIO()
                recolor_image(Image.open(io.BytesIO(data))).save(out, "PNG")
                data = out.getvalue()
            zo.writestr(info.filename, data)


shutil.rmtree(DST, ignore_errors=True)
shutil.copytree(SRC, DST, symlinks=True)
for d, _, files in os.walk(DST):
    for f in files:
        p = os.path.join(d, f)
        if os.path.islink(p):
            continue
        if d.endswith("/cursors"):
            with open(p, "rb") as fh:
                data = fh.read()
            if data[:4] == b"Xcur":
                with open(p, "wb") as fh:
                    fh.write(recolor_xcursor(data))
        elif f.endswith(".hlc"):
            recolor_hlc(p, p + ".tmp")
            os.replace(p + ".tmp", p)
        elif f in ("index.theme", "manifest.hl", "cursor.theme"):
            old = os.path.basename(os.path.normpath(SRC))
            with open(p) as fh:
                s = fh.read()
            s = s.replace(old, NAME).replace(old.replace("_", " "), NAME.replace("_", " "))
            with open(p, "w") as fh:
                fh.write(s)
