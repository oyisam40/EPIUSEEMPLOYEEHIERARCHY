@echo off
echo ========================================
echo Employee Hierarchy Management System
echo Windows Setup Script
echo ========================================

echo.
echo Checking prerequisites...

:: Check if Java is installed
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Java is not installed or not in PATH
    echo Please install Java 21 from: https://adoptium.net/
    pause
    exit /b 1
)

:: Check if PostgreSQL is installed
psql --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: PostgreSQL is not installed or not in PATH
    echo Please install PostgreSQL from: https://www.postgresql.org/download/windows/
    pause
    exit /b 1
)

echo ✓ Java and PostgreSQL are installed

:: Check if Maven wrapper exists
if not exist "mvnw.cmd" (
    echo ERROR: Maven wrapper not found
    echo Please ensure you're in the project root directory
    pause
    exit /b 1
)

echo ✓ Maven wrapper found

:: Create database
echo.
echo Creating database...
psql -U postgres -c "CREATE DATABASE employeehierarchy;" 2>nul
if %errorlevel% neq 0 (
    echo WARNING: Could not create database automatically
    echo Please create database manually:
    echo   psql -U postgres
    echo   CREATE DATABASE employeehierarchy;
    echo   \q
    pause
)

echo ✓ Database setup complete

:: Build application
echo.
echo Building application...
call mvnw clean compile -DskipTests
if %errorlevel% neq 0 (
    echo ERROR: Build failed
    pause
    exit /b 1
)

echo ✓ Application built successfully

:: Start application
echo.
echo Starting application...
echo.
echo ========================================
echo Application will be available at:
echo http://localhost:8087
echo.
echo Default login credentials:
echo Admin: admin@epiuse.com / admin123
echo Manager: manager@company.com / manager123
echo Employee: employee@company.com / employee123
echo.
echo Press Ctrl+C to stop the application
echo ========================================
echo.

call mvnw spring-boot:run -DskipTests

pause
