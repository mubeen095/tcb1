@echo off
REM EdTech Website - Local Production Setup Script for Windows

echo.
echo 🚀 Setting up EdTech Website for Local Production...
echo.

REM Check if Node.js is installed
where node >nul 2>nul
if %errorlevel% neq 0 (
    echo ❌ Node.js is not installed. Please install Node.js first.
    pause
    exit /b 1
)

echo Node.js version:
node -v
echo npm version:
npm -v
echo.

REM Setup backend dependencies
echo 1️⃣  Installing backend dependencies...
cd server
call npm install
cd ..

REM Setup frontend dependencies
echo 2️⃣  Installing frontend dependencies...
call npm install

REM Check if .env files exist
if not exist "server\.env" (
    echo ⚠️  server\.env not found. Creating from .env.example...
    copy server\.env.example server\.env
    echo 📝 Please update server\.env with your credentials
)

if not exist ".env.local" (
    echo ⚠️  .env.local not found. Creating...
    echo VITE_API_URL=http://localhost:4000/api/v1 > .env.local
)

REM Build frontend
echo 3️⃣  Building frontend for production...
call npm run build

if %errorlevel% neq 0 (
    echo ❌ Frontend build failed!
    pause
    exit /b 1
)

echo.
echo ✅ Setup complete!
echo.
echo 📝 Next Steps:
echo 1. Update your credentials in server\.env
echo 2. Run: npm run dev-local
echo    or
echo 3. Run: cd server ^&^& npm start
echo.
echo 🌐 Your site will be available at: http://localhost:4000
echo.
pause
