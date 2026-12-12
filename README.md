# NanoStudent – دستیار هوشمند دانش‌آموزی

**نسخه:** 1.0.0-alpha  
**پلتفرم:** Android (Native – Kotlin + Jetpack Compose)  
**زبان رابط:** فارسی (RTL کامل)

---

## این پروژه چیست؟

NanoStudent یک دستیار هوشمند تحصیلی است که می‌تواند:

- برنامه کلاسی را مدیریت کند
- با برنامه شاد از طریق Accessibility Service تعامل کند (با رضایت کاربر)
- پیام‌های کلاس را دسته‌ای تحلیل کند
- تکالیف واقعی را با استاندارد سخت‌گیرانه تشخیص دهد
- از مدل DeepSeek از طریق AvalAI استفاده کند
- همه چیز را به صورت محلی در Room ذخیره کند

**API Key هرگز داخل APK قرار نمی‌گیرد.** یک Backend ساده (Ktor) به عنوان پروکسی امن عمل می‌کند.

---

## پیش‌نیازها برای ساخت APK روی کامپیوتر خودت

1. **Android Studio** (پیشنهادی Ladybug یا جدیدتر) یا حداقل:
   - JDK 17
   - Android SDK (API 35)
   - Android SDK Build-Tools
2. اتصال اینترنت برای دانلود وابستگی‌ها در اولین بیلد

---

## نحوه ساخت APK (گام به گام)

### روش ۱ – با Android Studio (ساده‌ترین)

1. پروژه را از این پوشه باز کن (`Open` → پوشه `NanoStudent`)
2. صبر کن تا Gradle Sync کامل شود
3. از منوی بالا: **Build → Build Bundle(s) / APK(s) → Build APK(s)**
4. بعد از اتمام، روی لینک **locate** کلیک کن
5. فایل APK در مسیر زیر ساخته می‌شود:

```
app/build/outputs/apk/debug/app-debug.apk
```

می‌تونی این فایل را کپی کنی به پوشه Downloads.

### روش ۲ – با خط فرمان (Gradle)

در ترمینال داخل پوشه پروژه:

```bash
# لینوکس / مک
./gradlew assembleDebug

# ویندوز
gradlew.bat assembleDebug
```

بعد از موفقیت، APK در همان مسیر بالا قرار دارد.

برای نسخه Release (باید keystore بسازی):

```bash
./gradlew assembleRelease
```

---

## راه‌اندازی Backend (ضروری برای هوش مصنوعی)

1. کلید AvalAI خودت را بگیر
2. متغیر محیطی را تنظیم کن:

```bash
# لینوکس / مک
export AVALAI_API_KEY="your_key_here"

# ویندوز (PowerShell)
$env:AVALAI_API_KEY="your_key_here"
```

3. Backend را اجرا کن:

```bash
cd backend
../gradlew :backend:run
# یا از ریشه پروژه:
./gradlew :backend:run
```

Backend روی پورت `8080` گوش می‌دهد.

- در **Emulator**: آدرس `http://10.0.2.2:8080` از قبل تنظیم شده
- در **دستگاه واقعی**: IP کامپیوتر خودت را در تنظیمات اپ یا `BuildConfig` قرار بده

---

## ساختار پروژه

```
NanoStudent/
├── app/                    # ماژول اصلی اندروید
├── core/
│   ├── common/             # Result، Constants
│   ├── domain/             # Model + Repository interfaces
│   └── data/               # Room + Repository implementations
├── feature/
│   ├── agents/             # تمام Agentها
│   ├── ai/                 # AvalAiClient
│   └── ui/                 # Compose UI
├── backend/                # پروکسی امن Ktor
├── docs/
└── scripts/
```

---

## نکات امنیتی مهم

- API Key فقط در Backend و از طریق Environment Variable
- Accessibility فقط برای پکیج `ir.medu.shad`
- اقدامات حساس (ثبت حضور، ارسال پیام) نیاز به تأیید کاربر دارند
- دیتابیس به صورت پیش‌فرض backup نمی‌شود (`allowBackup=false`)

---

## وضعیت فعلی (Alpha)

✅ ساختار Multi-module کامل  
✅ Domain Models و Room Entities  
✅ AvalAI Client + Backend Proxy  
✅ UI پایه فارسی (Onboarding، Dashboard، Chat، Homework، Schedule، Settings)  
✅ Accessibility Service اسکلت  
✅ Notification Channels  
✅ WorkManager آماده برای زمان‌بندی  

🔜 در نسخه‌های بعدی: اتصال کامل Agentها، OCR واقعی، تست‌های واحد، و بهبود تعامل با شاد

---

## مجوز و استفاده

این پروژه برای استفاده شخصی طراحی شده است.  
قبل از استفاده از Accessibility Service، حتماً توضیح شفاف به کاربر داده شده است.

---

**ساخته شده با دقت برای دانش‌آموزان ایرانی**  
نانو‌استیودنت – دستیار قابل اعتماد تو
