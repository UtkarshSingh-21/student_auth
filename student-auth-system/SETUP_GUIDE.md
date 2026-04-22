# MERN Student Auth System - Setup Guide

## Quick Start (5 minutes)

### Prerequisites
- Node.js v14+ installed
- MongoDB running locally or MongoDB Atlas account
- Git

### Step 1: Install Backend Dependencies
```bash
cd backend
npm install
```

### Step 2: Configure Backend
Edit `backend/.env`:
```env
MONGODB_URI=mongodb://localhost:27017/student-auth
JWT_SECRET=dev_secret_key_change_in_production
PORT=5000
NODE_ENV=development
```

### Step 3: Start Backend
```bash
npm start
```
✅ Backend running at http://localhost:5000

### Step 4: Install Frontend Dependencies
```bash
cd frontend
npm install
```

### Step 5: Configure Frontend
`frontend/.env` already configured for local development

### Step 6: Start Frontend
```bash
npm start
```
✅ Frontend running at http://localhost:3000

### Step 7: Test Application
1. Go to http://localhost:3000
2. Register a new account
3. Login and access dashboard

---

## MongoDB Setup

### Option A: Local MongoDB (Linux/Mac)
```bash
# Install MongoDB
brew install mongodb-community

# Start MongoDB
brew services start mongodb-community

# Verify connection
mongo
```

### Option B: MongoDB Atlas (Cloud)
1. Sign up at https://www.mongodb.com/cloud/atlas
2. Create free cluster
3. Create database user
4. Whitelist IP address
5. Copy connection string
6. Update in `.env`:
```env
MONGODB_URI=mongodb+srv://user:password@cluster.mongodb.net/student-auth?retryWrites=true&w=majority
```

---

## Deployment Guides

### Deploy Backend on Render

1. **Create Free Render Account**
   - Go to https://render.com
   - Sign up with GitHub account

2. **Connect Repository**
   - Click "New +" → "Web Service"
   - Connect GitHub repository
   - Select your project repository

3. **Configure**
   - Name: `student-auth-backend`
   - Root Directory: `backend`
   - Build Command: `npm install`
   - Start Command: `node server.js`
   - Environment: Node
   - Plan: Free

4. **Add Environment Variables**
   In Render dashboard → Environment:
   ```
   MONGODB_URI=mongodb+srv://user:pass@cluster.mongodb.net/student-auth
   JWT_SECRET=production_secret_key_use_strong_key
   NODE_ENV=production
   PORT=5000
   ```

5. **Deploy**
   - Click "Deploy"
   - Wait for deployment to complete
   - Copy backend URL: `https://your-service.onrender.com`

### Deploy Frontend on Vercel

1. **Create Vercel Account**
   - Go to https://vercel.com
   - Sign up with GitHub account

2. **Update Frontend Environment**
   Edit `frontend/.env`:
   ```env
   REACT_APP_API_URL=https://your-backend.onrender.com
   ```

3. **Deploy**
   - Click "Add New..." → "Project"
   - Select your GitHub repository
   - Select `frontend` folder as root
   - Framework: React
   - Build Command: `npm run build`
   - Output Directory: `build`

4. **Set Environment Variable**
   In Vercel → Settings → Environment Variables:
   ```
   REACT_APP_API_URL=https://your-backend.onrender.com
   ```

5. **Deploy**
   - Click "Deploy"
   - Frontend deployed at: `https://your-frontend.vercel.app`

### Deploy Both on Render

**Alternative:** Deploy both backend and frontend on Render

**Backend:**
- Follow "Deploy Backend on Render" steps above

**Frontend on Render:**
1. Create New Static Site
2. Select GitHub repository
3. Root Directory: `frontend`
4. Build Command: `npm run build`
5. Publish Directory: `build`
6. Environment Variable:
   ```
   REACT_APP_API_URL=https://your-backend.onrender.com
   ```
7. Deploy

---

## Testing After Deployment

### Test Backend API
```bash
# Register
curl -X POST https://your-backend.onrender.com/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Test User",
    "email": "test@example.com",
    "password": "password123",
    "course": "Computer Science"
  }'

# Login
curl -X POST https://your-backend.onrender.com/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "password": "password123"
  }'
```

### Test Frontend
Visit: `https://your-frontend.vercel.app`
- Register new account
- Login
- Update password
- Change course
- Logout

---

## Troubleshooting

### Backend won't start
```bash
# Check if port is in use
lsof -i :5000

# Kill process
kill -9 <PID>

# Check MongoDB connection
# Verify MONGODB_URI in .env
```

### Frontend can't connect to backend
```bash
# Check if REACT_APP_API_URL is correct
# Ensure backend is running
# Check browser console for CORS errors
```

### MongoDB connection refused
```bash
# Verify MongoDB is running
# Check connection string
# For MongoDB Atlas, check IP whitelist
# Check database user credentials
```

---

## Environment Variables Reference

### Backend `.env`
```env
# MongoDB connection string
MONGODB_URI=mongodb://localhost:27017/student-auth

# JWT secret (use strong key in production)
JWT_SECRET=your_secret_key_here

# Server port
PORT=5000

# Environment
NODE_ENV=development
```

### Frontend `.env`
```env
# Backend API URL
REACT_APP_API_URL=http://localhost:5000
```

---

## Production Checklist

- [ ] Change JWT_SECRET to strong key
- [ ] Enable MongoDB authentication
- [ ] Remove console.log() calls
- [ ] Add rate limiting
- [ ] Enable HTTPS
- [ ] Set NODE_ENV=production
- [ ] Remove debug endpoints
- [ ] Test all features
- [ ] Monitor error logs
- [ ] Setup backup for database

---

## Development Commands

### Backend
```bash
npm start      # Start server
npm run dev    # Start with nodemon (auto-reload)
```

### Frontend
```bash
npm start      # Start dev server
npm run build  # Build for production
npm test       # Run tests
```

---

## Getting Help

1. Check error messages in browser console
2. Check server logs in terminal
3. Verify environment variables
4. Ensure MongoDB is running
5. Check network requests in DevTools

---

**All set! Your MERN Student Auth System is ready to deploy! 🚀**
