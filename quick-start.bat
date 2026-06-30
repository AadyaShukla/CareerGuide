@echo off
REM CareerGraph AI - Quick Start Script for Windows

echo.
echo 🚀 CareerGraph AI - Quick Start Setup
echo =====================================
echo.

REM Check Python
python --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Python is not installed
    exit /b 1
)
echo ✓ Python found

REM Check Node
node --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Node.js is not installed
    exit /b 1
)
echo ✓ Node.js found

echo.
echo 🔧 Setting up Backend...
echo.

cd backend

REM Create virtual environment
if not exist "venv" (
    echo Creating virtual environment...
    python -m venv venv
)

REM Activate virtual environment
call venv\Scripts\activate.bat

REM Install dependencies
echo Installing Python dependencies...
pip install --quiet -r requirements_new.txt

REM Create .env file if it doesn't exist
if not exist ".env" (
    echo Creating .env file...
    if exist ".env.example" (
        copy .env.example .env
    ) else (
        (
            echo FLASK_ENV=development
            echo DATABASE_URL=postgresql://postgres:postgres@localhost:5432/careergraph
            echo JWT_SECRET_KEY=dev-secret-key-change-in-production
        ) > .env
    )
    echo ⚠️  Update .env file with your configuration
)

echo ✓ Backend setup complete
echo.

REM Frontend Setup
echo 🔧 Setting up Frontend...
echo.

cd ..\frontend

REM Install Node dependencies
echo Installing Node dependencies...
call npm install --silent

REM Create .env file if it doesn't exist
if not exist ".env" (
    echo Creating .env file...
    if exist ".env.example" (
        copy .env.example .env
    ) else (
        (
            echo VITE_API_URL=http://localhost:5000/api
        ) > .env
    )
)

echo ✓ Frontend setup complete
echo.

cd ..\..

echo ✅ Setup Complete!
echo.
echo 🚀 To start the application:
echo.
echo Terminal 1 - Backend:
echo   cd backend
echo   venv\Scripts\activate
echo   python run.py
echo.
echo Terminal 2 - Frontend:
echo   cd frontend
echo   npm run dev
echo.
echo 🌐 Application will be available at:
echo   Frontend: http://localhost:3000
echo   Backend: http://localhost:5000/api
echo.
echo 📚 For more information, see:
echo   - README.md - Project overview
echo   - SETUP_GUIDE.md - Detailed setup instructions
echo   - API_DOCUMENTATION.md - API endpoints reference
echo.

pause
