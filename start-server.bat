@echo off
setlocal

REM Start the Blackjack server using Maven Spring Boot.
cd /d "%~dp0" || (
    echo Failed to change to the Blackjack project directory.
    exit /b 1
)

where mvn >nul 2>&1
if errorlevel 1 (
    echo Maven was not found on PATH. Install Maven or add it to PATH, then try again.
    exit /b 1
)

netstat -ano | findstr ":8080 .*LISTENING" >nul 2>&1
if not errorlevel 1 (
    echo A process is already listening on port 8080.
    echo Open http://localhost:8080 in your browser.
    exit /b 0
)

REM H2 keeps the default startup self-contained; users can override this value.
if not defined BLACKJACK_DATABASE_MODE set "BLACKJACK_DATABASE_MODE=h2"

echo Starting Blackjack at http://localhost:8080 ...
mvn spring-boot:run
if errorlevel 1 (
    echo Blackjack failed to start.
    exit /b 1
)
