@echo off
:: Portable Starter Script for Windows
cd /d "%~dp0"

echo [Runpod AI Studio] Starting application in %CD%...

if not exist node_modules (
    echo [Runpod AI Studio] Installing dependencies...
    call npm install
)

if not exist dist (
    echo [Runpod AI Studio] Building frontend...
    call npm run build
)

start http://localhost:5173
node server.js
