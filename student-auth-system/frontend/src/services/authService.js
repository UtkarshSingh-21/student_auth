import axios from 'axios';

const API_URL = process.env.REACT_APP_API_URL || 'http://localhost:5000';

const api = axios.create({
  baseURL: `${API_URL}/api/auth`
});

// Add token to requests
api.interceptors.request.use((config) => {
  const token = localStorage.getItem('token');
  if (token) {
    config.headers.Authorization = `Bearer ${token}`;
  }
  return config;
});

export const authService = {
  register: (name, email, password, course) =>
    api.post('/register', { name, email, password, course }),
  
  login: (email, password) =>
    api.post('/login', { email, password }),
  
  getMe: () =>
    api.get('/me'),
  
  updatePassword: (oldPassword, newPassword) =>
    api.put('/update-password', { oldPassword, newPassword }),
  
  updateCourse: (course) =>
    api.put('/update-course', { course }),
  
  logout: () =>
    api.post('/logout')
};

export default api;
