# 🚀 QUICK START GUIDE - Student Auth System

## ⚡ 5-Minute Setup

### Windows Users
```bash
setup.bat
```

### Mac/Linux Users
```bash
chmod +x setup.sh
./setup.sh
```

---

## 📌 Manual Setup (2 Parts)

### Part 1: Backend (Terminal 1)
```bash
cd backend
npm install
npm start
```

Terminal output should show:
```
Server running on port 5000
MongoDB connected
```

### Part 2: Frontend (Terminal 2)
```bash
cd frontend
npm install
npm start
```

Browser automatically opens to: `http://localhost:3000`

---

## 🧪 Test the System

### Step 1: Register
- Go to http://localhost:3000/register
- Fill form with any details:
  - Name: Your Name
  - Email: your@email.com
  - Password: password123
  - Course: Computer Science
- Click Register
- Redirects to Dashboard

### Step 2: Try Dashboard
- See your profile information
- Try "Change Password" tab
- Try "Change Course" tab
- Try "Logout" button

### Step 3: Login Again
- Click Logout
- Fill login form with same email and password
- Should see dashboard again

---

## 🔧 Important Environment Variables

### Backend (`backend/.env`)
```env
MONGODB_URI=mongodb://localhost:27017/student-auth
JWT_SECRET=your_secret_key_here
PORT=5000
NODE_ENV=development
```

### Frontend (`frontend/.env`)
```env
REACT_APP_API_URL=http://localhost:5000
```

---

## ❌ Common Issues

### Issue: Backend won't start
**Solution:** Ensure MongoDB is running
```bash
# On Windows (if installed locally)
mongod

# On Mac
brew services start mongodb-community

# On Linux
sudo systemctl start mongod
```

### Issue: Port 5000 already in use
**Solution:** Change PORT in backend/.env or kill process
```bash
# Find process using port 5000
lsof -i :5000
# Kill it
kill -9 <PID>
```

### Issue: Frontend can't connect to backend
**Solution:** Check REACT_APP_API_URL in frontend/.env

### Issue: CORS Error
**Solution:** Ensure backend is running before frontend

---

## 📋 Project Structure at a Glance

```
backend/
├── models/Student.js          ← Database schema
├── controllers/authController.js ← Business logic
├── routes/authRoutes.js       ← API endpoints
├── middleware/auth.js         ← JWT verification
└── server.js                  ← Express app

frontend/
├── pages/
│   ├── Login.js              ← Login page
│   ├── Register.js           ← Registration page
│   └── Dashboard.js          ← Main dashboard
├── context/AuthContext.js    ← State management
├── services/authService.js   ← API calls
└── styles/                   ← Styling
```

---

## 🔗 API Endpoints

### Without Authentication
```
POST /api/auth/register        → Create account
POST /api/auth/login           → Get JWT token
```

### With Authentication (need token)
```
GET /api/auth/me               → Get your profile
PUT /api/auth/update-password  → Change password
PUT /api/auth/update-course    → Change course
POST /api/auth/logout          → Logout
```

---

## 💾 Database Design

### Student Collection
```javascript
{
  _id: ObjectId
  name: String
  email: String (unique)
  password: String (hashed)
  course: String (enum)
  timestamps
}
```

---

## 🎯 What's Implemented

✅ User Registration with validation  
✅ Secure Login with JWT  
✅ Protected Dashboard  
✅ Password Change (with verification)  
✅ Course Management  
✅ Logout functionality  
✅ Error handling  
✅ Responsive design  

---

## 📚 Documentation Files

| File | Contains |
|------|----------|
| `README.md` | Full documentation |
| `SETUP_GUIDE.md` | Detailed setup & deployment |
| `API_DOCUMENTATION.md` | API reference |
| `PROJECT_SUMMARY.md` | Project overview |
| `FILE_MANIFEST.md` | Complete file listing |

---

## 🚀 Deployment (Later)

### Deploy Backend to Render
1. Push to GitHub
2. Create Render Web Service
3. Connect GitHub repo
4. Set environment variables
5. Deploy

### Deploy Frontend to Vercel
1. Push to GitHub
2. Import project in Vercel
3. Set API URL environment variable
4. Deploy

See `SETUP_GUIDE.md` for detailed instructions.

---

## 🆘 Need Help?

1. **Check Documentation** - See README.md
2. **Check API Docs** - See API_DOCUMENTATION.md
3. **Terminal Error Messages** - They're usually helpful!
4. **Browser Console** - Check for CORS or fetch errors
5. **Verify MongoDB** - Make sure it's running

---

## 📊 Quick Marks Distribution

| Section | Marks |
|---------|-------|
| Backend APIs | 6 |
| Frontend UI | 6 |
| Integration | 3 |
| **Total** | **15** |

---

## ✅ Submission Checklist

- [ ] Backend running successfully
- [ ] Frontend running successfully
- [ ] Can register new account
- [ ] Can log in with credentials
- [ ] Can access dashboard
- [ ] Can update password
- [ ] Can change course
- [ ] Can log out
- [ ] All files properly organized
- [ ] README.md documentation complete
- [ ] Deployed to Render/Vercel (optional)

---

## 🎓 Learning Path

1. **Week 1:** Understand MERN basics
2. **Week 2:** Build backend APIs
3. **Week 3:** Build frontend UI
4. **Week 4:** Integration & testing
5. **Week 5:** Deployment & polish

---

## 🔐 Security Reminders

- ✅ Passwords are hashed with bcryptjs
- ✅ JWT tokens included in requests
- ✅ Protected routes require authentication
- ✅ Password change requires verification
- ✅ Email validation on registration
- ✅ CORS enabled for frontend

---

## 💡 Tips & Tricks

1. **Keep two terminals open** - One for backend, one for frontend
2. **Check DevTools** - Network tab shows API calls
3. **Check Backend Terminal** - Shows incoming requests
4. **Use console.log() wisely** - Remove before deployment
5. **Test every feature** - Before calling it done

---

## 🎯 Success Criteria

**Application is working if:**
1. ✅ You can register with any new email
2. ✅ You get redirected to dashboard after registration
3. ✅ You can log out and log back in
4. ✅ Password change works (old password required)
5. ✅ Course change works
6. ✅ Accessing dashboard without login redirects to login
7. ✅ No console errors (except CORS if deployed)

---

## 📞 Quick Reference

| Task | Command |
|------|---------|
| Setup everything | `./setup.sh` (or `setup.bat` on Windows) |
| Start backend | `cd backend && npm start` |
| Start frontend | `cd frontend && npm start` |
| Stop server | `Ctrl + C` |
| View logs | Check terminal output |
| Check API | Open http://localhost:5000 in browser |
| Check Frontend | Open http://localhost:3000 in browser |

---

## 🎉 You're Ready!

Your complete Student Authentication System is set up!

1. Run `setup.sh` or `setup.bat`
2. Start both backend and frontend
3. Open browser to http://localhost:3000
4. Register and start testing!

---

**Happy Coding! 🚀**

For detailed information, see the other documentation files.
