import React, { createContext, useState, useEffect } from 'react';

export const AuthContext = createContext();

export const AuthProvider = ({ children }) => {
  const [student, setStudent] = useState(null);
  const [loading, setLoading] = useState(true);
  const [token, setToken] = useState(null);

  useEffect(() => {
    // Check if token exists in localStorage
    const storedToken = localStorage.getItem('token');
    const storedStudent = localStorage.getItem('student');
    
    if (storedToken && storedStudent) {
      setToken(storedToken);
      setStudent(JSON.parse(storedStudent));
    }
    setLoading(false);
  }, []);

  const login = (token, studentData) => {
    localStorage.setItem('token', token);
    localStorage.setItem('student', JSON.stringify(studentData));
    setToken(token);
    setStudent(studentData);
  };

  const logout = () => {
    localStorage.removeItem('token');
    localStorage.removeItem('student');
    setToken(null);
    setStudent(null);
  };

  const updateStudent = (updatedData) => {
    const updated = { ...student, ...updatedData };
    localStorage.setItem('student', JSON.stringify(updated));
    setStudent(updated);
  };

  return (
    <AuthContext.Provider value={{ student, token, loading, login, logout, updateStudent }}>
      {children}
    </AuthContext.Provider>
  );
};
