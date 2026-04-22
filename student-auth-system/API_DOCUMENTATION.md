# Student Auth System - API Documentation

## Base URL
- Local: `http://localhost:5000/api/auth`
- Production: `https://your-backend.onrender.com/api/auth`

## Authentication
All protected routes require JWT token in Authorization header:
```
Authorization: Bearer <token>
```

---

## Endpoints

### 1. Register Student
**POST** `/register`

Register a new student account.

#### Request
```json
{
  "name": "John Doe",
  "email": "john@example.com",
  "password": "password123",
  "course": "Computer Science"
}
```

#### Response (201)
```json
{
  "success": true,
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "student": {
    "id": "507f1f77bcf86cd799439011",
    "name": "John Doe",
    "email": "john@example.com",
    "course": "Computer Science"
  }
}
```

#### Error Response (400)
```json
{
  "success": false,
  "message": "Email already registered"
}
```

#### Validation Rules
- `name`: Required, max 50 characters
- `email`: Required, unique, valid email format
- `password`: Required, minimum 6 characters
- `course`: Required, must be one of:
  - Computer Science
  - Engineering
  - Business
  - Arts
  - Science

---

### 2. Login Student
**POST** `/login`

Authenticate student and receive JWT token.

#### Request
```json
{
  "email": "john@example.com",
  "password": "password123"
}
```

#### Response (200)
```json
{
  "success": true,
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "student": {
    "id": "507f1f77bcf86cd799439011",
    "name": "John Doe",
    "email": "john@example.com",
    "course": "Computer Science"
  }
}
```

#### Error Response (401)
```json
{
  "success": false,
  "message": "Invalid credentials"
}
```

#### Notes
- Token expires in 30 days
- Store token in localStorage on client
- Include token in Authorization header for protected routes

---

### 3. Get Current Student (Protected)
**GET** `/me`

Get details of currently logged-in student.

#### Request
```
Authorization: Bearer <token>
```

#### Response (200)
```json
{
  "success": true,
  "student": {
    "_id": "507f1f77bcf86cd799439011",
    "name": "John Doe",
    "email": "john@example.com",
    "course": "Computer Science",
    "createdAt": "2024-01-15T10:30:00Z",
    "updatedAt": "2024-01-15T10:30:00Z"
  }
}
```

#### Error Response (401)
```json
{
  "success": false,
  "message": "Not authorized to access this route"
}
```

---

### 4. Update Password (Protected)
**PUT** `/update-password`

Update student password with old password verification.

#### Request
```json
{
  "oldPassword": "password123",
  "newPassword": "newpassword456"
}
```

#### Response (200)
```json
{
  "success": true,
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "message": "Password updated successfully"
}
```

#### Error Response (401)
```json
{
  "success": false,
  "message": "Old password is incorrect"
}
```

#### Validation Rules
- `oldPassword`: Required, must match current password
- `newPassword`: Required, minimum 6 characters
- New token returned (session continues)

---

### 5. Update Course (Protected)
**PUT** `/update-course`

Change student's enrolled course.

#### Request
```json
{
  "course": "Engineering"
}
```

#### Response (200)
```json
{
  "success": true,
  "message": "Course updated successfully",
  "student": {
    "_id": "507f1f77bcf86cd799439011",
    "name": "John Doe",
    "email": "john@example.com",
    "course": "Engineering",
    "createdAt": "2024-01-15T10:30:00Z",
    "updatedAt": "2024-01-16T14:45:00Z"
  }
}
```

#### Error Response (400)
```json
{
  "success": false,
  "message": "Invalid course selection"
}
```

#### Valid Courses
- Computer Science
- Engineering
- Business
- Arts
- Science

---

### 6. Logout (Protected)
**POST** `/logout`

Logout student (client-side operation).

#### Request
```
Authorization: Bearer <token>
```

#### Response (200)
```json
{
  "success": true,
  "message": "Logged out successfully"
}
```

#### Notes
- Token should be removed from localStorage on client
- No server-side token invalidation (stateless JWT)
- Client redirects to login page

---

## Error Codes

| Code | Message | Cause |
|------|---------|-------|
| 400 | Please provide all required fields | Missing field in request |
| 400 | Email already registered | Duplicate email |
| 400 | Invalid credentials | Invalid email/password format |
| 400 | Please provide email and password | Missing login fields |
| 400 | Old password is incorrect | Wrong old password |
| 400 | Invalid course selection | Invalid course value |
| 401 | Invalid credentials | Wrong email/password |
| 401 | Not authorized to access this route | Missing/invalid token |
| 500 | Internal server error | Server error |

---

## Request Examples with cURL

### Register
```bash
curl -X POST http://localhost:5000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "name": "John Doe",
    "email": "john@example.com",
    "password": "password123",
    "course": "Computer Science"
  }'
```

### Login
```bash
curl -X POST http://localhost:5000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "john@example.com",
    "password": "password123"
  }'
```

### Get Current Student
```bash
curl -X GET http://localhost:5000/api/auth/me \
  -H "Authorization: Bearer <token>"
```

### Update Password
```bash
curl -X PUT http://localhost:5000/api/auth/update-password \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -d '{
    "oldPassword": "password123",
    "newPassword": "newpassword456"
  }'
```

### Update Course
```bash
curl -X PUT http://localhost:5000/api/auth/update-course \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer <token>" \
  -d '{
    "course": "Engineering"
  }'
```

### Logout
```bash
curl -X POST http://localhost:5000/api/auth/logout \
  -H "Authorization: Bearer <token>"
```

---

## Response Status Codes

| Code | Status | Meaning |
|------|--------|---------|
| 200 | OK | Request successful |
| 201 | Created | Resource created successfully |
| 400 | Bad Request | Invalid request parameters |
| 401 | Unauthorized | Authentication required/failed |
| 500 | Server Error | Internal server error |

---

## Rate Limiting

Currently no rate limiting implemented. For production:
- Implementation recommended: `express-rate-limit`
- Suggested limit: 5 requests per minute for login attempts

---

## CORS Configuration

Allowed Origins:
- `http://localhost:3000` (development)
- Production frontend URL

---

## Token Details

### JWT Payload
```json
{
  "id": "507f1f77bcf86cd799439011",
  "iat": 1642256400,
  "exp": 1644848400
}
```

### Token Expiration
- Duration: 30 days
- After expiration: User must login again

---

## Database Operations

### MongoDB Student Collection
```javascript
// Sample Document
{
  "_id": ObjectId("507f1f77bcf86cd799439011"),
  "name": "John Doe",
  "email": "john@example.com",
  "password": "$2a$10$...", // bcrypt hashed
  "course": "Computer Science",
  "createdAt": ISODate("2024-01-15T10:30:00Z"),
  "updatedAt": ISODate("2024-01-16T14:45:00Z")
}
```

### Indexes
- `email` - Unique index

---

## Security Headers

Recommended headers to add in production:
```
Content-Security-Policy: default-src 'self'
X-Frame-Options: DENY
X-Content-Type-Options: nosniff
X-XSS-Protection: 1; mode=block
```

---

## API Best Practices

1. **Always include Content-Type header**
   ```
   Content-Type: application/json
   ```

2. **Handle token expiration**
   - Check for 401 response
   - Prompt user to login again

3. **Store token securely**
   - Use localStorage (not cookies for simplicity)
   - Never expose token in logs

4. **Validate input on client**
   - Email format
   - Password length
   - Course selection

5. **Handle network errors**
   - Implement retry logic
   - Show user-friendly messages

---

## Testing Checklist

- [ ] Register with valid data
- [ ] Register with duplicate email (should fail)
- [ ] Login with valid credentials
- [ ] Login with invalid credentials (should fail)
- [ ] Access protected routes with token
- [ ] Access protected routes without token (should fail)
- [ ] Update password with correct old password
- [ ] Update password with incorrect old password (should fail)
- [ ] Update course to valid option
- [ ] Update course to invalid option (should fail)
- [ ] Token expiration after 30 days

---

**For more information, see README.md and SETUP_GUIDE.md**
