# نحوه ساخت APK بدون نصب Android Studio

این روش با **Docker** کار می‌کند.

## پیش‌نیاز

فقط Docker را نصب کن:

- **ویندوز و مک**: [Docker Desktop](https://www.docker.com/products/docker-desktop)
- **لینوکس**: 
  ```bash
  sudo apt update
  sudo apt install docker.io
  sudo usermod -aG docker $USER
  # بعد از این دستور یک‌بار لاگ‌اوت و لاگ‌این کن
  ```

## ساخت APK

1. پوشه پروژه را باز کن (NanoStudent)
2. در ترمینال این دستور را بزن:

```bash
./build-with-docker.sh
```

### چه اتفاقی می‌افتد؟

- یک محیط کامل اندروید داخل Docker ساخته می‌شود
- پروژه کامپایل می‌شود
- فایل APK در مسیر زیر ظاهر می‌شود:

```
app/build/outputs/apk/debug/app-debug.apk
```

3. فایل را به Downloads کپی کن:

```bash
cp app/build/outputs/apk/debug/app-debug.apk ~/Downloads/NanoStudent.apk
```

---

## نکات مهم

- **اولین اجرا** ممکن است ۱۵ تا ۳۰ دقیقه طول بکشد (دانلود SDK و وابستگی‌ها).
- اجرای بعدی خیلی سریع‌تر است.
- به اینترنت پایدار نیاز داری.
- حداقل ۸ گیگابایت رم برای سیستم توصیه می‌شود (چون داخل Docker SDK اجرا می‌شود).

---

## اگر Docker نمی‌خواهی نصب کنی

تنها راه باقی‌مانده نصب Android Studio یا حداقل Command-line Tools رسمی گوگل است.  
ساخت APK اندروید بدون این ابزارها از نظر فنی ممکن نیست.
