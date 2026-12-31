<div align="center">

<img src="assets/brand/milad_logo.png" width="140" alt="Milad Music" />

# Milad Music · میلاد موزیک

**کلاینت موسیقی اسپاتیفای برای اندروید و ویندوز**

A Spotify-style music client for Android and Windows.

[![Website](https://img.shields.io/badge/website-milad20219.github.io%2FMiladMusic-1DB954)](https://milad20219.github.io/MiladMusic/)
[![Platform](https://img.shields.io/badge/platform-Android%20%7C%20Windows-1DB954)](#-دانلود)
[![Version](https://img.shields.io/badge/version-0.0.22-blue)](https://github.com/milad20219/MiladMusic/releases)
[![License](https://img.shields.io/badge/license-MIT-green)](LICENSE)
[![Languages](https://img.shields.io/badge/languages-فارسی%20%7C%20English%20%7C%20日本語-9cf)](#-زبان‌ها)

</div>

---

## 📖 دربارهٔ برنامه · About · 概要

**فارسی** — میلاد موزیک یک کلاینت غیررسمی Spotify برای اندروید و ویندوز است. هستهٔ پخش، رمزگشایی، شبکه و اشعار آن با Rust نوشته شده است.

**English** — Milad Music is an unofficial Spotify client for Android and Windows. Its playback, cryptography, networking and lyrics engine is written in Rust.

**日本語** — Milad Music は Android と Windows 向けの非公式 Spotify クライアントです。再生・復号・通信・歌詞のエンジンは Rust で書かれています。

---

## ✨ امکانات

- 🎵 پخش موسیقی با کیفیت بالا با هستهٔ Rust و موتور media_kit (libmpv)
- 🔐 ورود به حساب Spotify از طریق WebView (بدون ذخیرهٔ رمز عبور)
- 📃 نمایش اشعار هم‌زمان (LRC / LRCLIB) و ترجمهٔ اشعار
- 📚 کتابخانه، پلی‌لیست‌ها، آلبوم‌ها، هنرمندان، آهنگ‌های پسندیده و تاریخچه
- 🔎 جست‌وجوی سریع و پخش آنلاین
- 🎨 رابط کاربری Material 3 با تم روشن/تاریک و رنگ‌های پویا
- 🌐 سه زبان: **فارسی (پیش‌فرض)**، **English**، **日本語**
- 🖥️ ویجت صفحهٔ اصلی اندروید (ویجت پخش‌کننده)
- 🪟 نسخهٔ ویندوز: پشتیبانی از Tray، میانبرهای کیبورد، هندلر `spotify:` و نصب‌کنندهٔ Setup
- 🔔 یکپارچگی با Discord RPC و کنترل‌های رسانه‌ای سیستم

---

## 📥 دانلود

همهٔ فایل‌ها در بخش [Releases](https://github.com/milad20219/MiladMusic/releases) قرار دارند:

| سیستم‌عامل | فایل | توضیح |
|---|---|---|
| Android | `MiladMusic.apk` | نسخهٔ Release امضاشده (arm64-v8a، armeabi-v7a، x86_64) |
| Windows | `MiladMusic-setup.exe` | نصب‌کننده (Setup) | 
| Windows | `MiladMusic-windows-portable.zip` | نسخهٔ پرتابل |

### راهنمای نصب

**اندروید:** فایل APK را روی گوشی کپی و نصب کنید. اگر پیام «نصب از منابع ناشناس» دیدید، اجازه دهید.

**ویندوز:** فایل `MiladMusic-setup.exe` را اجرا کنید. برنامه در پوشهٔ «Milad Music» روی دسکتاپ نصب می‌شود و آیکون آن روی دسکتاپ و منوی Start ساخته می‌شود. برای نسخهٔ پرتابل، کل پوشه را استخراج کنید و `MiladMusic.exe` را اجرا کنید.

> پیش‌نیاز ویندوز: ویندوز ۱۰ نسخهٔ 1809 یا جدیدتر، و WebView2 Runtime (روی ویندوز ۱۱ از قبل نصب است).

---

## 🌍 زبان‌ها

| زبان | وضعیت |
|---|---|
| فارسی | پیش‌فرض — ترجمهٔ کامل رابط کاربری + فونت وزیرمتن |
| English | کامل |
| 日本語 | کامل |
| چینی (ساده و سنتی) | حذف شده |

---

## 🧱 ساختار پروژه

```
lib/            کد برنامه (رابط کاربری، سرویس‌ها، مدل‌ها، l10n)
rust/           هستهٔ Rust (پخش، شبکه، اشعار)
android/        پروژهٔ اندروید (Kotlin، مانیفست، منابع)
windows/        پروژهٔ ویندوز (Runner، نصب‌کنندهٔ Inno Setup)
packages/       پکیج‌های محلی وصله‌خورده (WebView، تری، تم)
assets/         لوگو، فونت‌ها، آیکون‌ها و منابع صوتی
tool/           ابزارهای ساخت و بررسی ترجمه
docs/           مستندات
```

---

## 📝 نکته‌ها

- این برنامه یک کلاینت **غیررسمی** است و به حساب Spotify کاربر وصل می‌شود؛ به Spotify وابسته نیست.
- ترجمهٔ فارسی با ماشین انجام شده و ممکن است جای بهبود داشته باشد.
- بعضی قابلیت‌های مخصوص زبان چینی (مانند منابع اشعار QQ Music / NetEase) در موتور باقی مانده‌اند ولی در رابط فارسی استفاده نمی‌شوند.

---

## 📄 مجوز

MIT © 2026 Milad Music.
فونت Vazirmatn با مجوز SIL OFL 1.1 است.
