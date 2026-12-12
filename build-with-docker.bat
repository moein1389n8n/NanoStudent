@echo off
chcp 65001 >nul
echo ==============================================
echo   NanoStudent - Docker Build Script (Windows)
echo ==============================================
echo.

where docker >nul 2>&1
if %ERRORLEVEL% neq 0 (
    echo [ERROR] Docker peida nashod.
    echo.
    echo Lotfan Docker Desktop ra nasb konid:
    echo https://www.docker.com/products/docker-desktop
    echo.
    pause
    exit /b 1
)

echo [OK] Docker peida shod
echo.
echo [1/2] Dar hale amade sazi mohit sakht Android...
echo       (Avalin bar momken ast 15-30 daghighe tool bekeshad)
echo.

docker build -t nanostudent-builder -f docker/Dockerfile .

if %ERRORLEVEL% neq 0 (
    echo.
    echo [ERROR] Sakht image namovafagh bood.
    pause
    exit /b 1
)

echo.
echo [2/2] Shorooe compile proje...
echo.

docker run --rm -v "%cd%":/project -w /project nanostudent-builder bash -c "apt-get update -qq && apt-get install -y -qq gradle > /dev/null && gradle wrapper --gradle-version 8.9 && chmod +x gradlew && ./gradlew assembleDebug --no-daemon --stacktrace"

if exist "app\build\outputs\apk\debug\app-debug.apk" (
    echo.
    echo ==============================================
    echo [SUCCESS] APK ba movafaghiat sakhte shod!
    echo ==============================================
    echo.
    echo File APK inja gharar darad:
    echo %cd%\app\build\outputs\apk\debug\app-debug.apk
    echo.
    echo Baraye copy be Downloads:
    echo copy "app\build\outputs\apk\debug\app-debug.apk" "%USERPROFILE%\Downloads\NanoStudent.apk"
    echo.
) else (
    echo.
    echo [ERROR] File APK peida nashod. Log bala ra barresi konid.
)

echo.
pause
