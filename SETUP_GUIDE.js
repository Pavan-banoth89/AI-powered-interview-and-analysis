// ⚡ QUICK SETUP & TROUBLESHOOTING GUIDE

// =====================================
// 🚀 STEP 1: Get Your API Keys (Required!)
// =====================================

// 1. GEMINI API KEY (Google's Free AI)
//    - Go to: https://makersuite.google.com/app/apikey
//    - Click "Create API Key"
//    - Copy the key (starts with "AIza...")
//    - Paste into backend/.env as GEMINI_API_KEY

// 2. MONGODB CONNECTION (Database)
//    Option A - Cloud (Recommended - FREE FOREVER):
//    - Go to: https://www.mongodb.com/cloud/atlas
//    - Sign up with Google or email
//    - Create a free cluster (M0)
//    - Click "Connect" → "Drivers" → Copy connection string
//    - Paste into backend/.env as MONGODB_URI
//    - Replace <password> with your password
//    
//    Option B - Local (requires MongoDB installed):
//    - Default: mongodb://localhost:27017/ai-interview
//    - Make sure mongod is running

// =====================================
// 📋 STEP 2: Update Environment Variables
// =====================================

// Backend (.env):
// - GEMINI_API_KEY=AIza... (from makersuite.google.com)
// - MONGODB_URI=mongodb+srv://... (from MongoDB Atlas)
// - FRONTEND_URL=http://localhost:5173 ✓ (already set)
// - PORT=5000 ✓ (already set)

// Frontend (.env):
// - VITE_API_URL=http://localhost:5000 ✓ (already set)
// - VITE_SOCKET_URL=http://localhost:5000 ✓ (already set)

// =====================================
// 🏃 STEP 3: Run the Application
// =====================================

// Terminal 1 - START BACKEND:
// cd backend
// npm run dev
// Wait for: ✅ MongoDB Connected
// Wait for: 🚀 Server running on port 5000

// Terminal 2 - START FRONTEND:
// cd frontend
// npm run dev
// Wait for: ➜  Local:   http://localhost:5173/

// =====================================
// 🌐 STEP 4: Open in Browser
// =====================================

// Open: http://localhost:5173/
// You should see the Login page

// =====================================
// ❌ TROUBLESHOOTING
// =====================================

// "MongoDB connection error":
// → Use MongoDB Atlas (cloud) - easier!
// → https://www.mongodb.com/cloud/atlas

// "Cannot find module 'dotenv'":
// → Run: npm install in backend folder

// "Port 5000 already in use":
// → Change PORT in backend/.env to 5001
// → Change VITE_API_URL in frontend/.env to http://localhost:5001

// "Microphone not working in interview":
// → Use Google Chrome (required for Web Speech API)
// → Allow microphone permission

// =====================================
// ✅ Project Structure (Already Complete)
// =====================================
// backend/
//   ├── server.js (Main server) ✓
//   ├── package.json (Dependencies) ✓
//   ├── .env (Environment config) - NEEDS YOUR API KEYS
//   └── models/
//       ├── User.js ✓
//       └── Interview.js ✓
//
// frontend/
//   ├── package.json ✓
//   ├── vite.config.js ✓
//   ├── .env (Config) ✓
//   └── src/
//       ├── App.jsx ✓
//       ├── config.js ✓
//       └── pages/
//           ├── Home.jsx ✓
//           ├── Login.jsx ✓
//           ├── Signup.jsx ✓
//           ├── Dashboard.jsx ✓
//           ├── Interview.jsx ✓
//           ├── Report.jsx ✓
//           ├── Profile.jsx ✓
//           └── InterviewHistory.jsx ✓

// =====================================
// 🎉 YOU'RE ALL SET!
// =====================================
// Everything is installed and ready!
// Just add your API keys and run!
