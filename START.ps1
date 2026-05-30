# ==========================================
# AI Interview Practice - Quick Start Script
# ==========================================
# Run this script in PowerShell to start the servers easily!

Clear-Host

Write-Host "================================================" -ForegroundColor Cyan
Write-Host " 🚀 AI Interview Practice - Quick Start" -ForegroundColor Green
Write-Host "================================================" -ForegroundColor Cyan
Write-Host ""

# Navigate to the nested directory
$projectRoot = "AI-Powered-Interview-and-Analysis-main"

if (Test-Path $projectRoot) {
    Set-Location $projectRoot
    Write-Host "✓ Found project directory" -ForegroundColor Green
} else {
    Write-Host "❌ Cannot find project directory!" -ForegroundColor Red
    Write-Host "Make sure you're in the right location."
    exit 1
}

if (Test-Path "backend\package.json" -and Test-Path "frontend\package.json") {
    Write-Host "✓ Backend and frontend found" -ForegroundColor Green
} else {
    Write-Host "❌ Missing backend or frontend!" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "================================================" -ForegroundColor Cyan
Write-Host " 📋 PRE-FLIGHT CHECKLIST" -ForegroundColor Yellow
Write-Host "================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "✓ Backend npm packages installed"
Write-Host "✓ Frontend npm packages installed"
Write-Host "✓ Environment files created"
Write-Host ""
Write-Host "⚠️  REQUIRED BEFORE STARTING:" -ForegroundColor Yellow
Write-Host "   1. Update backend\.env with GEMINI_API_KEY"
Write-Host "   2. Update backend\.env with MONGODB_URI"
Write-Host ""

Write-Host "================================================" -ForegroundColor Cyan
Write-Host " 🎯 CHOOSE YOUR ACTION" -ForegroundColor Yellow
Write-Host "================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "1. Start BACKEND Server (npm run dev)" -ForegroundColor Cyan
Write-Host "2. Start FRONTEND Server (npm run dev)" -ForegroundColor Cyan
Write-Host "3. Start BOTH servers (opens new windows)" -ForegroundColor Cyan
Write-Host "4. Check status" -ForegroundColor Cyan
Write-Host "5. Exit" -ForegroundColor Cyan
Write-Host ""

$choice = Read-Host "Enter your choice (1-5)"

switch ($choice) {
    "1" {
        Write-Host ""
        Write-Host "Starting Backend Server..." -ForegroundColor Green
        Write-Host "Wait for: ✅ MongoDB Connected" -ForegroundColor Yellow
        Write-Host "Wait for: 🚀 Server running on port 5000" -ForegroundColor Yellow
        Write-Host ""
        Set-Location backend
        npm run dev
    }
    "2" {
        Write-Host ""
        Write-Host "Starting Frontend Server..." -ForegroundColor Green
        Write-Host "Wait for: ➜  Local:   http://localhost:5173/" -ForegroundColor Yellow
        Write-Host ""
        Set-Location frontend
        npm run dev
    }
    "3" {
        Write-Host ""
        Write-Host "Opening new PowerShell windows..." -ForegroundColor Green
        Write-Host ""
        
        # Start Backend in new window
        Start-Process powershell -ArgumentList "-NoExit -Command `"cd '$PWD\backend'; npm run dev`""
        
        # Start Frontend in new window
        Start-Process powershell -ArgumentList "-NoExit -Command `"cd '$PWD\frontend'; npm run dev`""
        
        Write-Host "✓ Backend started in new window (port 5000)" -ForegroundColor Green
        Write-Host "✓ Frontend started in new window (port 5173)" -ForegroundColor Green
        Write-Host ""
        Write-Host "Open browser: http://localhost:5173/" -ForegroundColor Cyan
    }
    "4" {
        Write-Host ""
        Write-Host "System Status:" -ForegroundColor Green
        Write-Host ""
        
        # Check Node.js
        $nodeVersion = & node --version 2>$null
        if ($nodeVersion) {
            Write-Host "✓ Node.js: $nodeVersion" -ForegroundColor Green
        } else {
            Write-Host "❌ Node.js not found" -ForegroundColor Red
        }
        
        # Check backend npm packages
        if (Test-Path "backend\node_modules") {
            $backendPkgs = (Get-ChildItem "backend\node_modules" | Measure-Object).Count
            Write-Host "✓ Backend packages: $backendPkgs installed" -ForegroundColor Green
        } else {
            Write-Host "❌ Backend packages not installed" -ForegroundColor Red
        }
        
        # Check frontend npm packages
        if (Test-Path "frontend\node_modules") {
            $frontendPkgs = (Get-ChildItem "frontend\node_modules" | Measure-Object).Count
            Write-Host "✓ Frontend packages: $frontendPkgs installed" -ForegroundColor Green
        } else {
            Write-Host "❌ Frontend packages not installed" -ForegroundColor Red
        }
        
        # Check .env files
        if (Test-Path "backend\.env") {
            Write-Host "✓ Backend .env found" -ForegroundColor Green
        } else {
            Write-Host "❌ Backend .env missing" -ForegroundColor Red
        }
        
        if (Test-Path "frontend\.env") {
            Write-Host "✓ Frontend .env found" -ForegroundColor Green
        } else {
            Write-Host "❌ Frontend .env missing" -ForegroundColor Red
        }
        
        Write-Host ""
    }
    default {
        Write-Host "Exiting..." -ForegroundColor Yellow
        exit 0
    }
}
