@echo off
setlocal
set "ROOT=%~dp0"
set "BACKEND=%ROOT%backend"
set "FRONTEND=%ROOT%frontend"

echo.
echo  Thaali Tracker - Starting...
echo.

where node >nul 2>&1
IF %ERRORLEVEL% NEQ 0 (
  echo  Node.js not found. Run setup.bat first!
  pause
  exit /b 1
)

:: Start backend in background
echo  Starting backend...
start /B cmd /c "cd /d "%BACKEND%" && node server.js"

:: Start frontend in background
echo  Starting frontend...
start /B cmd /c "cd /d "%FRONTEND%" && npm start"

echo.
echo  Thaali Tracker is running!
echo  Frontend: http://localhost:3000
echo  Backend:  http://localhost:5000
echo.
echo  Press Ctrl+C to stop both servers.
echo.

:loop
timeout /t 5 /nobreak >nul
goto loop