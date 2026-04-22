# Student Login & Registration System - MERN Stack

A complete Student Authentication System built with MongoDB, Express, React, and Node.js (MERN Stack).

## Features

✅ **Student Registration** - Register with name, email, password, and course  
✅ **Student Login** - Secure authentication with JWT tokens  
✅ **Protected Dashboard** - Access restricted to logged-in users  
✅ **Password Management** - Securely update passwords  
✅ **Course Management** - Change selected course  
✅ **Secure Logout** - Clear tokens and redirect to login  
✅ **Error Handling** - Comprehensive error messages  
✅ **Responsive UI** - Works on desktop and mobile devices  

## Project Structure

```
student-auth-system/
├── backend/
│   ├── models/
│   │   └── Student.js          # MongoDB Student schema
│   ├── controllers/
│   │   └── authController.js   # Authentication logic
│   ├── routes/
│   │   └── authRoutes.js       # API routes
│   ├── middleware/
│   │   └── auth.js             # JWT authentication middleware
│   ├── server.js               # Express server
│   ├── package.json
│   └── .env                    # Environment variables
│
├── frontend/
│   ├── src/
│   │   ├── pages/
│   │   │   ├── Login.js        # Login page
│   │   │   ├── Register.js     # Registration page
│   │   │   └── Dashboard.js    # Protected dashboard
│   │   ├── components/
│   │   │   └── ProtectedRoute.js   # Route protection
│   │   ├── context/
│   │   │   └── AuthContext.js  # Authentication context
│   │   ├── services/
│   │   │   └── authService.js  # API service
│   │   ├── styles/
│   │   │   ├── Auth.css        # Auth pages styling
│   │   │   └── Dashboard.css   # Dashboard styling
│   │   ├── App.js              # Main App component
│   │   └── index.js            # Entry point
│   ├── public/
│   │   └── index.html          # HTML file
│   ├── package.json
│   └── .env                    # Environment variables
│
└── README.md
```

## Prerequisites

- **Node.js** (v14 or higher)
- **npm** or **yarn**
- **MongoDB** (local or MongoDB Atlas)
- **Git**

## Installation & Setup

### 1. Clone or Extract the Project

```bash
cd student-auth-system
```

### 2. Backend Setup

#### Install Dependencies
```bash
cd backend
npm install
```

#### Configure Environment Variables
Edit `.env` file in the `backend` folder:

```env
MONGODB_URI=mongodb://localhost:27017/student-auth
JWT_SECRET=your_jwt_secret_key_here_change_in_production
PORT=5000
NODE_ENV=development
```

**For MongoDB Atlas:**
```env
MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/student-auth
```

#### Run Backend Server
```bash
npm start      # Production
npm run dev    # Development (with auto-reload)
```

Server runs on: `http://localhost:5000`

### 3. Frontend Setup

#### Install Dependencies
```bash
cd frontend
npm install
```

#### Configure Environment Variables
Edit `.env` file in the `frontend` folder:

```env
REACT_APP_API_URL=http://localhost:5000
```

#### Run Frontend
```bash
npm start
```

Frontend runs on: `http://localhost:3000`

## API Endpoints

### Authentication Routes

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/api/auth/register` | Register new student |
| POST | `/api/auth/login` | Login student |
| GET | `/api/auth/me` | Get current student (Protected) |
| PUT | `/api/auth/update-password` | Update password (Protected) |
| PUT | `/api/auth/update-course` | Update course (Protected) |
| POST | `/api/auth/logout` | Logout (Protected) |

### Request/Response Examples

#### Register
```json
POST /api/auth/register
{
  "name": "John Doe",
  "email": "john@example.com",
  "password": "password123",
  "course": "Computer Science"
}

Response:
{
  "success": true,
  "token": "eyJhbGc...",
  "student": {
    "id": "...",
    "name": "John Doe",
    "email": "john@example.com",
    "course": "Computer Science"
  }
}
```

#### Login
```json
POST /api/auth/login
{
  "email": "john@example.com",
  "password": "password123"
}

Response:
{
  "success": true,
  "token": "eyJhbGc...",
  "student": {
    "id": "...",
    "name": "John Doe",
    "email": "john@example.com",
    "course": "Computer Science"
  }
}
```

## Usage

### 1. Register a New Account
- Go to `/register`
- Fill in name, email, password, and select course
- Click "Register"
- Automatically logged in and redirected to dashboard

### 2. Login
- Go to `/login`
- Enter email and password
- Click "Login"
- Redirected to dashboard

### 3. View Dashboard
- View your profile information
- Update your password
- Change your course
- Logout

### 4. Logout
- Click "Logout" button
- Token is cleared from localStorage
- Redirected to login page

## Security Features

🔐 **Password Hashing** - Passwords hashed with bcryptjs (10 salt rounds)  
🔐 **JWT Tokens** - Secure token-based authentication  
🔐 **Protected Routes** - Dashboard only accessible to authenticated users  
🔐 **Password Verification** - Old password verification required for updates  
🔐 **CORS** - Cross-Origin Resource Sharing configured  
🔐 **Environment Variables** - Sensitive data stored securely  

## Deployment

### Deploy on Render

#### Backend Deployment

1. **Create Render Account** - https://render.com

2. **Connect GitHub Repository**
   - Push your code to GitHub
   - Create new Web Service on Render
   - Connect your GitHub repo

3. **Configure Environment**
   - Set environment variables in Render dashboard:
     - `MONGODB_URI` - MongoDB connection string
     - `JWT_SECRET` - Secret key
     - `NODE_ENV=production`

4. **Deploy**
   - Render auto-deploys on push
   - Backend runs at: `https://your-service.onrender.com`

#### Frontend Deployment

1. **Update API URL**
   - In frontend `.env`:
     ```env
     REACT_APP_API_URL=https://your-backend.onrender.com
     ```

2. **Build Frontend**
   ```bash
   npm run build
   ```

3. **Deploy to Render**
   - Create Static Site on Render
   - Connect your GitHub repo
   - Build command: `npm run build`
   - Publish directory: `build`

### Deploy on Vercel

#### Frontend Deployment (Vercel)

1. **Create Vercel Account** - https://vercel.com

2. **Deploy**
   ```bash
   npm install -g vercel
   vercel
   ```

3. **Configure Environment**
   - In Vercel dashboard, set:
     ```
     REACT_APP_API_URL=https://your-backend.onrender.com
     ```

4. **Redeploy**
   ```bash
   vercel --prod
   ```

#### Backend Deployment (Alternative - Render)
Follow the Render backend deployment steps above

## Database Schema

### Student Model

```javascript
{
  _id: ObjectId,
  name: String (required),
  email: String (required, unique),
  password: String (required, hashed),
  course: String (enum: ['Computer Science', 'Engineering', 'Business', 'Arts', 'Science']),
  createdAt: Date,
  updatedAt: Date
}
```

## Technologies Used

### Backend
- **Node.js** - JavaScript runtime
- **Express.js** - Web framework
- **MongoDB** - NoSQL database
- **Mongoose** - MongoDB ODM
- **bcryptjs** - Password hashing
- **JWT** - Authentication tokens
- **CORS** - Cross-origin requests

### Frontend
- **React** - UI library
- **React Router** - Routing
- **Axios** - HTTP client
- **Context API** - State management
- **CSS** - Styling

## Error Handling

### Common Errors & Solutions

| Error | Cause | Solution |
|-------|-------|----------|
| Cannot connect to MongoDB | MongoDB server not running | Start MongoDB or check MONGODB_URI |
| CORS Error | Backend not configured | Add CORS middleware to backend |
| Port already in use | Port 5000/3000 in use | Change PORT in .env or close app |
| Invalid token | JWT expired or invalid | Login again to get new token |
| Email already registered | Duplicate email | Use different email or login |

## Testing

### Test Credentials

```
Email: test@example.com
Password: password123
Course: Computer Science
```

### Manual Testing Checklist

- [ ] Register with new account
- [ ] Login with credentials
- [ ] View dashboard
- [ ] Update password
- [ ] Change course
- [ ] Logout
- [ ] Try accessing dashboard without login (should redirect)
- [ ] Try invalid login credentials
- [ ] Try registering with existing email

## Marks Distribution

| Section | Task | Marks |
|---------|------|-------|
| **Backend** | MongoDB Schema & Models | 2 |
| | REST APIs Development | 2 |
| | Security (bcrypt, JWT) | 2 |
| **Frontend** | React Components & Forms | 3 |
| | Axios Integration | 1 |
| | Dashboard Features | 2 |
| **Integration** | Route Protection | 1 |
| | Error Handling | 1 |
| | Styling & UI | 1 |
| **Deployment** | Deployment on Render/Vercel | 1 |
| **Total** | | **15 Marks** |

## Troubleshooting

### Backend Won't Start
```bash
# Check if port 5000 is in use
# Kill process on port 5000
# Or change PORT in .env
```

### Frontend Can't Connect to Backend
```bash
# Ensure backend is running
# Check REACT_APP_API_URL in frontend .env
# Check CORS configuration in backend
```

### MongoDB Connection Failed
```bash
# Verify MongoDB is running
# Check connection string in .env
# For MongoDB Atlas, check firewall rules
```

## Future Enhancements

- [ ] Email verification
- [ ] Password reset via email
- [ ] Student profile picture
- [ ] Course-specific content
- [ ] Grade management
- [ ] Student notifications
- [ ] Admin dashboard
- [ ] Multi-factor authentication

## License

MIT License - Feel free to use for educational purposes

## Support

For issues or questions, please contact or refer to the project documentation.

---

**Happy Coding! 🚀**
