#!/usr/bin/env pwsh
<#
.SYNOPSIS
    AI Interview Practice - One-Click Setup & Start Script
.DESCRIPTION
    This script automatically navigates to the correct directory and starts the servers
#>

# Colors for better readability
$Green = @{ForegroundColor = "Green"}
$Yellow = @{ForegroundColor = "Yellow"}
$Cyan = @{ForegroundColor = "Cyan"}
$Red = @{ForegroundColor = "Red"}

# Clear screen
Clear-Host

# Get the script's directory
$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
Write-Host "📍 Script location: $scriptPath" @Cyan

# Navigate to the main project directory
$projectDir = Join-Path $scriptPath "AI-Powered-Interview-and-Analysis-main"

Write-Host ""
Write-Host "================================================" @Cyan
Write-Host "  🚀 AI Interview Practice - Smart Launcher" @Green
Write-Host "================================================" @Cyan
Write-Host ""

# Check if project directory exists
if (Test-Path $projectDir) {
    Write-Host "✓ Found nested project folder" @Green
    Set-Location $projectDir
} else {
    # Try current directory
    if (Test-Path "backend\package.json") {
        Write-Host "✓ Already in correct directory" @Green
    } else {
        Write-Host "❌ Cannot find project directory!" @Red
        Write-Host "Expected path: $projectDir" @Red
        Write-Host "Current path: $(Get-Location)" @Red
        exit 1
    }
}

$currentPath = Get-Location
Write-Host "📂 Current directory: $currentPath" @Cyan
Write-Host ""

# Verify backend and frontend exist
if (-not (Test-Path "backend\package.json")) {
    Write-Host "❌ Backend not found!" @Red
    exit 1
}
if (-not (Test-Path "frontend\package.json")) {
    Write-Host "❌ Frontend not found!" @Red
    exit 1
}

Write-Host "✓ Backend found" @Green
Write-Host "✓ Frontend found" @Green
Write-Host ""

# Display menu
Write-Host "================================================" @Cyan
Write-Host "  📋 QUICK START MENU" @Yellow
Write-Host "================================================" @Cyan
Write-Host ""
Write-Host "  1. 🚀 Start BOTH servers (recommended)" @Cyan
Write-Host "  2. ⚙️  Start BACKEND only" @Cyan
Write-Host "  3. 🎨 Start FRONTEND only" @Cyan
Write-Host "  4. ✅ Check system status" @Cyan
Write-Host "  5. ❌ Exit" @Cyan
Write-Host ""

$choice = Read-Host "Enter choice (1-5)"

switch ($choice) {
    "1" {
        Write-Host ""
        Write-Host "🚀 Starting BOTH servers..." @Green
        Write-Host "Opening two new PowerShell windows..." @Yellow
        Write-Host ""
        
        # Start Backend
        $backendCmd = "Set-Location '$currentPath\backend'; Write-Host 'Starting Backend...' -ForegroundColor Green; npm run dev; Write-Host 'Backend stopped' -ForegroundColor Yellow; Read-Host 'Press Enter to close'"
        Start-Process powershell -ArgumentList "-NoExit", "-Command", $backendCmd -WindowStyle Normal
        
        Start-Sleep -Seconds 1
        
        # Start Frontend
        $frontendCmd = "Set-Location '$currentPath\frontend'; Write-Host 'Starting Frontend...' -ForegroundColor Green; npm run dev; Write-Host 'Frontend stopped' -ForegroundColor Yellow; Read-Host 'Press Enter to close'"
        Start-Process powershell -ArgumentList "-NoExit", "-Command", $frontendCmd -WindowStyle Normal
        
        Write-Host ""
        Write-Host "✓ Servers starting in separate windows" @Green
        Write-Host ""
        Write-Host "⏳ Wait for these messages:" @Yellow
        Write-Host "   Backend: ✅ MongoDB Connected" @Cyan
        Write-Host "   Backend: 🚀 Server running on port 5000" @Cyan
        Write-Host "   Frontend: ➜  Local:   http://localhost:5173/" @Cyan
        Write-Host ""
        Write-Host "🌐 Then open: http://localhost:5173/" @Green
        Write-Host ""
    }
    "2" {
        Write-Host ""
        Write-Host "⚙️  Starting Backend Server..." @Green
        Write-Host ""
        Write-Host "Wait for these messages:" @Yellow
        Write-Host "  ✅ MongoDB Connected" @Cyan
        Write-Host "  🚀 Server running on port 5000" @Cyan
        Write-Host ""
        
        Set-Location "backend"
        npm run dev
    }
    "3" {
        Write-Host ""
        Write-Host "🎨 Starting Frontend Server..." @Green
        Write-Host ""
        Write-Host "Wait for this message:" @Yellow
        Write-Host "  ➜  Local:   http://localhost:5173/" @Cyan
        Write-Host ""
        
        Set-Location "frontend"
        npm run dev
    }
    "4" {
        Write-Host ""
        Write-Host "✅ System Status Check" @Green
        Write-Host "================================================" @Cyan
        Write-Host ""
        
        # Node version
        try {
            $nodeVersion = & node --version 2>$null
            if ($nodeVersion) {
                Write-Host "✓ Node.js $nodeVersion" @Green
            } else {
                Write-Host "❌ Node.js not found" @Red
            }
        } catch {
            Write-Host "❌ Node.js not found" @Red
        }
        
        # Backend packages
        if (Test-Path "backend\node_modules") {
            $backendCount = (Get-ChildItem "backend\node_modules" -Directory | Measure-Object).Count
            Write-Host "✓ Backend: $backendCount packages installed" @Green
        } else {
            Write-Host "❌ Backend packages not installed" @Red
        }
        
        # Frontend packages
        if (Test-Path "frontend\node_modules") {
            $frontendCount = (Get-ChildItem "frontend\node_modules" -Directory | Measure-Object).Count
            Write-Host "✓ Frontend: $frontendCount packages installed" @Green
        } else {
            Write-Host "❌ Frontend packages not installed" @Red
        }
        
        # .env files
        if (Test-Path "backend\.env") {
            Write-Host "✓ Backend .env configured" @Green
        } else {
            Write-Host "❌ Backend .env missing" @Red
        }
        
        if (Test-Path "frontend\.env") {
            Write-Host "✓ Frontend .env configured" @Green
        } else {
            Write-Host "❌ Frontend .env missing" @Red
        }
        
        # Port checks
        Write-Host ""
        Write-Host "Port Status:" @Yellow
        $port5000 = Get-NetTCPConnection -LocalPort 5000 -ErrorAction SilentlyContinue
        if ($port5000) {
            Write-Host "⚠️  Port 5000 is in use" @Yellow
        } else {
            Write-Host "✓ Port 5000 available" @Green
        }
        
        $port5173 = Get-NetTCPConnection -LocalPort 5173 -ErrorAction SilentlyContinue
        if ($port5173) {
            Write-Host "⚠️  Port 5173 is in use" @Yellow
        } else {
            Write-Host "✓ Port 5173 available" @Green
        }
        
        Write-Host ""
        Write-Host "================================================" @Cyan
        Write-Host ""
        
        Read-Host "Press Enter to continue"
    }
    default {
        Write-Host "Exiting..." @Yellow
        exit 0
    }
}
