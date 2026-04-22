#!/bin/bash

# MERN Student Auth System - Quick Start Script
# This script sets up and runs both backend and frontend

echo "================================"
echo "MERN Student Auth System Setup"
echo "================================"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${GREEN}✓${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

print_info() {
    echo -e "${YELLOW}ℹ${NC} $1"
}

# Check if Node.js is installed
echo ""
print_info "Checking Node.js installation..."
if ! command -v node &> /dev/null; then
    print_error "Node.js not found. Please install Node.js v14 or higher."
    exit 1
fi
print_status "Node.js found: $(node --version)"

# Check if npm is installed
print_info "Checking npm installation..."
if ! command -v npm &> /dev/null; then
    print_error "npm not found. Please install npm."
    exit 1
fi
print_status "npm found: $(npm --version)"

# Setup Backend
echo ""
echo "================================"
echo "Setting up Backend..."
echo "================================"

cd backend

# Check if .env exists
if [ ! -f .env ]; then
    print_error ".env file not found in backend directory"
    print_info "Creating .env file with default values..."
    cat > .env << EOF
MONGODB_URI=mongodb://localhost:27017/student-auth
JWT_SECRET=your_jwt_secret_key_here_change_in_production
PORT=5000
NODE_ENV=development
EOF
    print_status ".env created"
fi

# Install backend dependencies
print_info "Installing backend dependencies..."
npm install
if [ $? -eq 0 ]; then
    print_status "Backend dependencies installed"
else
    print_error "Failed to install backend dependencies"
    exit 1
fi

cd ..

# Setup Frontend
echo ""
echo "================================"
echo "Setting up Frontend..."
echo "================================"

cd frontend

# Check if .env exists
if [ ! -f .env ]; then
    print_error ".env file not found in frontend directory"
    print_info "Creating .env file with default values..."
    cat > .env << EOF
REACT_APP_API_URL=http://localhost:5000
EOF
    print_status ".env created"
fi

# Install frontend dependencies
print_info "Installing frontend dependencies..."
npm install
if [ $? -eq 0 ]; then
    print_status "Frontend dependencies installed"
else
    print_error "Failed to install frontend dependencies"
    exit 1
fi

cd ..

# Setup Complete
echo ""
echo "================================"
print_status "Setup Complete!"
echo "================================"

echo ""
echo "Next steps:"
echo "1. Ensure MongoDB is running:"
echo "   - Local: Start MongoDB service"
echo "   - Atlas: Verify connection string in backend/.env"
echo ""
echo "2. Start the backend (in one terminal):"
echo "   cd backend"
echo "   npm start"
echo ""
echo "3. Start the frontend (in another terminal):"
echo "   cd frontend"
echo "   npm start"
echo ""
echo "4. Open browser: http://localhost:3000"
echo "5. Register and test the application"
echo ""
echo "================================"
print_info "For detailed instructions, see SETUP_GUIDE.md"
echo "================================"
