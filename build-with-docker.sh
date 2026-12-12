#!/usr/bin/env bash
set -e

echo "=============================================="
echo "  NanoStudent - Docker Build Script"
echo "=============================================="
echo ""

# Check Docker
if ! command -v docker &> /dev/null; then
    echo "❌ Docker پیدا نشد."
    echo ""
    echo "لطفاً ابتدا Docker را نصب کن:"
    echo "  • ویندوز / مک: https://www.docker.com/products/docker-desktop"
    echo "  • لینوکس: sudo apt install docker.io   (یا معادل)"
    echo ""
    exit 1
fi

echo "✅ Docker پیدا شد"
echo ""

# Build the image (first time takes several minutes)
echo "📦 در حال آماده‌سازی محیط ساخت اندروید (اولین بار ممکن است ۱۰–۲۰ دقیقه طول بکشد)..."
docker build -t nanostudent-builder -f docker/Dockerfile .

echo ""
echo "🔨 شروع کامپایل پروژه..."
echo ""

# Run the build inside the container
# Mount current directory so the APK appears on the host
docker run --rm \
    -v "$(pwd)":/project \
    -w /project \
    nanostudent-builder \
    bash -c "
        if [ ! -f gradlew ]; then
            echo 'Generating Gradle Wrapper...'
            # Use a temporary gradle to generate wrapper if needed
            # For simplicity we expect the wrapper to be present or we install gradle
            apt-get update -qq && apt-get install -y -qq gradle > /dev/null
            gradle wrapper --gradle-version 8.9
        fi
        chmod +x gradlew
        ./gradlew assembleDebug --no-daemon --stacktrace
    "

APK_PATH="app/build/outputs/apk/debug/app-debug.apk"

if [ -f "$APK_PATH" ]; then
    echo ""
    echo "=============================================="
    echo "✅ ساخت با موفقیت انجام شد!"
    echo "=============================================="
    echo ""
    echo "فایل APK اینجا قرار دارد:"
    echo "  $(pwd)/$APK_PATH"
    echo ""
    echo "برای کپی به Downloads:"
    echo "  cp \"$APK_PATH\" ~/Downloads/NanoStudent.apk"
    echo ""
else
    echo ""
    echo "❌ فایل APK پیدا نشد. لاگ بالا را بررسی کن."
    exit 1
fi
