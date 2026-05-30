# 📚 STEP-BY-STEP GUIDE (Visual & Simple)

## 🎯 Your Goal
Get the AI Interview application running locally on your computer.

---

## 📍 WHERE YOU ARE NOW

```
Your Computer
└── C:\Users\pbano\Downloads\
    └── AI-Powered-Interview-and-Analysis-main\
        └── AI-Powered-Interview-and-Analysis-main\  ← YOU ARE HERE
            ├── backend\                              ← Server code
            ├── frontend\                             ← Website code
            ├── .env                                  ← Config files (already created ✓)
            ├── START-HERE.ps1                        ← Use this to start!
            └── PERFECT_SETUP.md                      ← Instructions
```

---

## ⏱️ ESTIMATED TIME: 15 minutes

- 5 min: Get MongoDB + API keys
- 5 min: Update .env files
- 2 min: Start servers
- 3 min: Test the app

---

## 🔑 STEP 1: Get Your Keys (5 minutes)

### Get MongoDB URI

**Picture this process:**
```
1. Browser → https://www.mongodb.com/cloud/atlas
   ↓
2. Click "Try Free"
   ↓
3. Sign up (use Google/Email)
   ↓
4. Create a FREE cluster (M0 tier)
   ↓
5. Wait 5 minutes...
   ↓
6. Click "Connect"
   ↓
7. Select "Drivers" → "Node.js"
   ↓
8. Copy the connection string
   ↓
9. You get: mongodb+srv://username:password@cluster.mongodb.net/dbname
```

### Get Gemini API Key

**Picture this process:**
```
1. Browser → https://makersuite.google.com/app/apikey
   ↓
2. Click "Create API Key"
   ↓
3. Click "Create"
   ↓
4. Copy the key
   ↓
5. You get: AIza_1234567890abcdef...
```

---

## 📝 STEP 2: Update Your Config Files (5 minutes)

### Open File Explorer

```
Click Windows Start
Type: "file explorer"
Press Enter
```

### Navigate to Backend Folder

```
Your browser opens in: Downloads
Click: AI-Powered-Interview-and-Analysis-main
Click: AI-Powered-Interview-and-Analysis-main  (the nested one)
Click: backend
```

### Edit .env File

```
Right-click: .env
Select: "Open with Notepad"
```

### Find and Replace

Find this:
```
MONGODB_URI=mongodb://localhost:27017/ai-interview
GEMINI_API_KEY=your_gemini_api_key_here
```

Replace with:
```
MONGODB_URI=mongodb+srv://YOUR_USERNAME:YOUR_PASSWORD@cluster0.xxxxx.mongodb.net/ai-interview
GEMINI_API_KEY=AIza_YOUR_ACTUAL_KEY_HERE
```

### Save File

```
Press: Ctrl + S
Close: Notepad
```

---

## 🚀 STEP 3: Start Your Servers (2 minutes)

### Option A: Easy Way (Use Script)

```
1. Open PowerShell
   - Press: Windows + R
   - Type: powershell
   - Press: Enter

2. Navigate to your project:
   cd "C:\Users\pbano\Downloads\AI-Powered-Interview-and-Analysis-main\AI-Powered-Interview-and-Analysis-main"

3. Run the startup script:
   .\START-HERE.ps1

4. Choose option: 1 (Start both servers)

5. Wait for TWO new PowerShell windows to open

6. Watch for success messages:
   - Window 1 (Backend): "✅ MongoDB Connected"
   - Window 2 (Frontend): "Local: http://localhost:5173/"
```

### Option B: Manual Way (Two Separate Windows)

**Window 1 - Backend:**
```
1. Open PowerShell
2. cd "C:\Users\pbano\Downloads\AI-Powered-Interview-and-Analysis-main\AI-Powered-Interview-and-Analysis-main\backend"
3. npm run dev
4. Wait for: ✅ MongoDB Connected
5. Wait for: 🚀 Server running on port 5000
6. KEEP THIS WINDOW OPEN
```

**Window 2 - Frontend (NEW PowerShell):**
```
1. Open NEW PowerShell window
2. cd "C:\Users\pbano\Downloads\AI-Powered-Interview-and-Analysis-main\AI-Powered-Interview-and-Analysis-main\frontend"
3. npm run dev
4. Wait for: ➜  Local:   http://localhost:5173/
5. KEEP THIS WINDOW OPEN
```

---

## 🌐 STEP 4: Open Your App (1 minute)

```
1. Open Google Chrome (IMPORTANT: Must be Chrome)
2. Type in address bar: http://localhost:5173/
3. Press: Enter
4. You should see the Login page
```

---

## ✅ STEP 5: Test It Works

### Sign Up
```
1. Click "Sign Up" button
2. Fill in:
   - First Name: John
   - Last Name: Doe
   - Email: john@example.com
   - Password: TestPassword123
3. Click "Create Account"
4. You get redirected to Login page
```

### Login
```
1. Enter your email
2. Enter your password
3. Click "Login"
4. You should see the Dashboard
```

### Start Interview
```
1. Click "Start Interview" button
2. Select:
   - Position: Software Engineer
   - Experience: 5 Years
   - Difficulty: Medium
3. Click "Begin"
4. Allow microphone when asked
5. Click microphone button and talk!
6. Get your AI-generated report
```

---

## 🎉 YOU'RE DONE!

If you see the login page and can sign up → **Your project works!** ✅

---

## ❌ COMMON MISTAKES & FIXES

### Mistake 1: Can't find backend folder
**Wrong path:**
```
C:\Users\pbano\Downloads\AI-Powered-Interview-and-Analysis-main\backend
❌ This won't work - missing nested folder!
```

**Right path:**
```
C:\Users\pbano\Downloads\AI-Powered-Interview-and-Analysis-main\AI-Powered-Interview-and-Analysis-main\backend
✅ This is correct!
```

**Fix:** Use File Explorer to navigate manually

### Mistake 2: MongoDB connection error
**Cause:** Placeholder value still in .env
**Fix:** 
1. Edit backend\.env
2. Replace with real MongoDB connection string
3. Save
4. Restart backend

### Mistake 3: "Gemini API key invalid"
**Cause:** Placeholder value or wrong key
**Fix:**
1. Go to https://makersuite.google.com/app/apikey
2. Create NEW key
3. Copy FULL key without spaces
4. Paste in backend\.env
5. Save and restart

### Mistake 4: Microphone not working
**Cause:** Not using Chrome or permissions denied
**Fix:**
1. Close and reopen Chrome
2. Use Chrome (not Firefox, Safari, Edge)
3. Click microphone permission when asked
4. Restart interview

### Mistake 5: Port 5000 already in use
**Error message:** EADDRINUSE :::5000
**Fix:**
1. Edit backend\.env
2. Change PORT from 5000 to 5001
3. Edit frontend\.env
4. Change VITE_API_URL to http://localhost:5001
5. Save both files
6. Restart servers

---

## 📞 QUICK HELP

**I can't find my MongoDB connection string**
→ Go to MongoDB Atlas → Click your cluster → Click "Connect" → Copy string

**I can't find my Gemini API key**
→ Go to makersuite.google.com/app/apikey → Click "Create API Key"

**I don't know if I'm in the right folder**
→ Run: `Get-ChildItem` in PowerShell
→ You should see: backend, frontend, START-HERE.ps1

**My server won't start**
→ Check .env file has real MongoDB URI and Gemini key
→ Check firewall not blocking ports 5000, 5173

**Website won't load**
→ Check both PowerShell windows are still showing running servers
→ Try opening http://localhost:5173 in Chrome private/incognito window

---

## 📚 File Meanings

| File | What It Does |
|------|--------------|
| backend/.env | Stores secrets (MongoDB, API key) |
| frontend/.env | Stores API addresses |
| START-HERE.ps1 | Smart startup script |
| PERFECT_SETUP.md | Detailed guide |
| FIX_PATH_ERROR.md | Path troubleshooting |
| backend/package.json | Backend dependencies |
| frontend/package.json | Frontend dependencies |

---

## 🏁 START NOW!

### The 3-Command Quick Start:

```powershell
# Command 1:
cd "C:\Users\pbano\Downloads\AI-Powered-Interview-and-Analysis-main\AI-Powered-Interview-and-Analysis-main"

# Command 2:
.\START-HERE.ps1

# Command 3:
Choose option 1

# Then open:
http://localhost:5173/
```

**That's it! 🚀**

---

## ✨ You've Got This!

Everything is installed and ready.
Just get your API keys, update .env, and run!

Need help? Check:
1. PERFECT_SETUP.md (detailed)
2. FIX_PATH_ERROR.md (path issues)
3. This file (simple steps)

**Happy interviewing! 🎤**
