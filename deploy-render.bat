@echo off
echo 🚀 EventCraft Pro - Render Deployment Script
echo ============================================
echo.

echo 📋 Checking prerequisites...
echo.

REM Check if Git is installed
git --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Git is not installed. Please install Git first.
    echo 💡 Download from: https://git-scm.com/downloads
    pause
    exit /b 1
)

echo ✅ Prerequisites check passed!
echo.

echo 🔧 Preparing for Render deployment...
echo.

echo 📋 Checking Render configuration files...
if exist "render.yaml" (
    echo ✅ render.yaml found
) else (
    echo ❌ render.yaml not found
    pause
    exit /b 1
)

if exist "requirements.txt" (
    echo ✅ requirements.txt found
) else (
    echo ❌ requirements.txt not found
    pause
    exit /b 1
)

if exist "Procfile" (
    echo ✅ Procfile found
) else (
    echo ❌ Procfile not found
    pause
    exit /b 1
)

echo.
echo ✅ All configuration files are ready!
echo.

echo 🚀 Ready for Render deployment!
echo.
echo 📱 Next steps:
echo    1. Go to [render.com/dashboard](https://render.com/dashboard)
echo    2. Click "New +" → "Web Service"
echo    3. Connect your Git repository
echo    4. Configure the service:
echo       - Name: eventcraft-pro
echo       - Environment: Python 3
echo       - Build Command: pip install -r requirements.txt
echo       - Start Command: gunicorn app:app
echo    5. Add Environment Variables:
echo       - FLASK_ENV=production
echo       - DATABASE_URL=your_postgresql_connection_string
echo       - SESSION_SECRET=your_secret_key
echo    6. Click "Create Web Service"
echo.
echo 💡 Don't forget to:
echo    1. Set up a PostgreSQL database (Render PostgreSQL recommended)
echo    2. Set DATABASE_URL environment variable
echo    3. Set SESSION_SECRET environment variable
echo.
pause
