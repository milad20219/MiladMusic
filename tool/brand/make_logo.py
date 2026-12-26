"""Milad Music logo: original Faravahar + minimal headphones on the figure's ear."""
import math
from PIL import Image, ImageDraw

SRC = r'C:/Users/milad/.config/freebuff-desktop/local-projects/608f1167-9d1d-4888-8133-8c75ce14feae/.cloud-attachments/2d4ace1ca978ac112c1a8b8d00a8449008ba28a44a3ec811bae5cc030a22ac82.jpg'
OUT = r'C:/Users/milad/tools/milad_logo_640.png'
S = 8  # supersample for the overlay

base = Image.open(SRC).convert('RGB')
W, H = base.size
ov = Image.new('RGBA', (W * S, H * S), (0, 0, 0, 0))
d = ImageDraw.Draw(ov)

def P(x, y):
    return (x * S, y * S)

def stroke(pts, color, width, round_ends=True):
    w = max(1, int(round(width * S)))
    d.line([P(x, y) for x, y in pts], fill=color, width=w, joint='curve')
    if round_ends:
        for x, y in (pts[0], pts[-1]):
            cx, cy = P(x, y)
            d.ellipse((cx - w / 2, cy - w / 2, cx + w / 2, cy + w / 2), fill=color)

# --- geometry (original 640 px coordinates) ---
# ear cup: rounded vertical pill covering the ear area, tilted slightly
cup_cx, cup_cy = 342.5, 187.0
cup_w, cup_h = 13.5, 23.0
cup_angle = 6.0  # degrees, top leans back (right)

def rounded_pill_poly(cx, cy, w, h, n=24):
    r = w / 2
    pts = []
    # top semicircle then bottom semicircle (clockwise), then rotate & translate
    for i in range(n + 1):
        a = math.pi + math.pi * i / n
        pts.append((r * math.cos(a), -h / 2 + r + r * math.sin(a)))
    for i in range(n + 1):
        a = math.pi * i / n
        pts.append((r * math.cos(a), h / 2 - r + r * math.sin(a)))
    t = math.radians(cup_angle)
    return [(cx + x * math.cos(t) - y * math.sin(t), cy + x * math.sin(t) + y * math.cos(t)) for x, y in pts]

# headband: smooth spline from the brow, over the crown, down into the ear cup
def catmull(ctrl, n=18):
    pts = []
    c = [ctrl[0]] + list(ctrl) + [ctrl[-1]]
    for i in range(1, len(c) - 2):
        p0, p1, p2, p3 = c[i - 1], c[i], c[i + 1], c[i + 2]
        for j in range(n):
            t = j / n
            t2, t3 = t * t, t * t * t
            x = 0.5 * ((2 * p1[0]) + (-p0[0] + p2[0]) * t + (2 * p0[0] - 5 * p1[0] + 4 * p2[0] - p3[0]) * t2 + (-p0[0] + 3 * p1[0] - 3 * p2[0] + p3[0]) * t3)
            y = 0.5 * ((2 * p1[1]) + (-p0[1] + p2[1]) * t + (2 * p0[1] - 5 * p1[1] + 4 * p2[1] - p3[1]) * t2 + (-p0[1] + 3 * p1[1] - 3 * p2[1] + p3[1]) * t3)
            pts.append((x, y))
    pts.append(ctrl[-1])
    return pts

band_pts = catmull([(326.8, 170.5), (329.5, 156), (336.5, 145.5), (346, 143.5), (353.5, 152), (354, 164), (349.5, 173), (344.5, 176.5)])
cup = rounded_pill_poly(cup_cx, cup_cy, cup_w, cup_h)

WHITE = (255, 255, 255, 255)
BLACK = (14, 14, 14, 255)

# 1) band: white halo, then black band
stroke(band_pts, WHITE, 8.6)
stroke(band_pts, BLACK, 4.8)

# 2) ear cup: white halo, black shell, white cushion ring highlight
stroke(cup + [cup[0]], WHITE, 5.6, round_ends=False)
d.polygon([P(x, y) for x, y in cup], fill=BLACK)
# small speaker dot inside the cup
d.ellipse((P(cup_cx - 2.2, cup_cy - 1.0), P(cup_cx + 2.2, cup_cy + 3.4)), fill=(255, 255, 255, 230))

ov_small = ov.resize((W, H), Image.LANCZOS)
out = Image.alpha_composite(base.convert('RGBA'), ov_small).convert('RGB')
out.save(OUT)
out.crop((290, 120, 380, 260)).resize((720, 1120), Image.LANCZOS).save(r'C:/Users/milad/tools/logo_head_check.png')
out.crop((200, 90, 460, 320)).resize((780, 690), Image.LANCZOS).save(r'C:/Users/milad/tools/logo_zoom_check.png')
print('saved', OUT)

# Build app icon set
import os
PROJ = r'C:/Users/milad/.config/freebuff-desktop/local-projects/608f1167-9d1d-4888-8133-8c75ce14feae/Flutify'

def square(size):
    return out.resize((size, size), Image.LANCZOS)

# full 1024 brand logo
square(1024).convert('RGBA').save(os.path.join(PROJ, 'assets/brand/milad_logo.png'))
square(1024).save(os.path.join(PROJ, 'assets/brand/milad_logo_1024.png'))
square(1024).save(os.path.join(PROJ, 'assets/brand/flutify_logo_1024.png'))

# white-to-alpha version for adaptive foreground / tray
src_sq = square(1024).convert('RGB')
fg_img = Image.new('RGBA', (1024, 1024), (0, 0, 0, 0))
sp = src_sq.load()
fp = fg_img.load()
for y in range(1024):
    for x in range(1024):
        r, g, b = sp[x, y]
        a = 1.0 - min(r, g, b) / 255.0
        a = max(0.0, min(1.0, a * 1.06))
        if a < 0.02:
            continue
        rr = int(max(0, min(255, (r - 255.0 * (1 - a)) / a)))
        gg = int(max(0, min(255, (g - 255.0 * (1 - a)) / a)))
        bb = int(max(0, min(255, (b - 255.0 * (1 - a)) / a)))
        fp[x, y] = (rr, gg, bb, int(a * 255))
fg_img.save(r'C:/Users/milad/tools/milad_logo_alpha.png')

# white rounded-square plate for tray / translucent contexts
def plate(logo_img, size, radius_ratio=0.22, inset=0.0, bg=(255, 255, 255, 255)):
    canvas = Image.new('RGBA', (size, size), (0, 0, 0, 0))
    dr = ImageDraw.Draw(canvas)
    r = int(size * radius_ratio)
    pad = int(size * inset)
    dr.rounded_rectangle((pad, pad, size - pad - 1, size - pad - 1), radius=r, fill=bg)
    inner = int(size * 0.82)
    icon = logo_img.resize((inner, inner), Image.LANCZOS)
    canvas.alpha_composite(icon, ((size - inner) // 2, (size - inner) // 2))
    return canvas

# Android launcher icons (legacy rounded square with white bg)
mip = {'mdpi': 48, 'hdpi': 72, 'xhdpi': 96, 'xxhdpi': 144, 'xxxhdpi': 192}
for dens, sz in mip.items():
    icon = plate(out.convert('RGBA'), sz)
    icon.save(os.path.join(PROJ, f'android/app/src/main/res/mipmap-{dens}/ic_launcher.png'))
    # adaptive foreground: 108dp canvas, logo inside 66dp safe zone, transparent bg
    fsz = {48: 108, 72: 162, 96: 216, 144: 324, 192: 432}[sz]
    fgcanvas = Image.new('RGBA', (fsz, fsz), (0, 0, 0, 0))
    inner = int(fsz * 0.60)
    fgcanvas.alpha_composite(fg_img.resize((inner, inner), Image.LANCZOS), ((fsz - inner) // 2, (fsz - inner) // 2))
    fgcanvas.save(os.path.join(PROJ, f'android/app/src/main/res/mipmap-{dens}/ic_launcher_foreground.png'))

# Windows app icon .ico (multi-size 256..16)
ico_sizes = [(256, 256), (128, 128), (64, 64), (48, 48), (32, 32), (24, 24), (16, 16)]
ico_base = plate(out.convert('RGBA'), 256, radius_ratio=0.22)
ico_base.save(os.path.join(PROJ, 'windows/runner/resources/app_icon.ico'), sizes=ico_sizes)
# tray icon
ico_base.save(os.path.join(PROJ, 'assets/tray/tray.ico'), sizes=ico_sizes)
square(256).save(os.path.join(PROJ, 'assets/brand/milad_icon_256.png'))
print('icons done')
