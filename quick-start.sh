#!/bin/bash

# CareerGraph AI - Quick Start Script
# This script sets up and starts the CareerGraph AI platform locally

set -e

echo "🚀 CareerGraph AI - Quick Start Setup"
echo "====================================="
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check prerequisites
echo "📋 Checking prerequisites..."

if ! command -v python3 &> /dev/null; then
    echo -e "${RED}❌ Python 3 is not installed${NC}"
    exit 1
fi
echo -e "${GREEN}✓ Python 3 found${NC}"

if ! command -v node &> /dev/null; then
    echo -e "${RED}❌ Node.js is not installed${NC}"
    exit 1
fi
echo -e "${GREEN}✓ Node.js found${NC}"

if ! command -v psql &> /dev/null; then
    echo -e "${RED}❌ PostgreSQL client is not installed${NC}"
    exit 1
fi
echo -e "${GREEN}✓ PostgreSQL client found${NC}"

echo ""

# Backend Setup
echo "🔧 Setting up Backend..."
echo ""

cd backend

# Create virtual environment
if [ ! -d "venv" ]; then
    echo "Creating virtual environment..."
    python3 -m venv venv
fi

# Activate virtual environment
source venv/bin/activate || . venv/Scripts/activate

# Install dependencies
echo "Installing Python dependencies..."
pip install --quiet -r requirements_new.txt

# Copy .env file if it doesn't exist
if [ ! -f ".env" ]; then
    echo "Creating .env file from template..."
    if [ -f ".env.example" ]; then
        cp .env.example .env
    else
        echo "FLASK_ENV=development" > .env
        echo "DATABASE_URL=postgresql://postgres:postgres@localhost:5432/careergraph" >> .env
        echo "JWT_SECRET_KEY=dev-secret-key-change-in-production" >> .env
    fi
    echo -e "${YELLOW}⚠️  Update .env file with your configuration${NC}"
fi

# Check if database exists
echo "Checking database..."
if psql -U postgres -l 2>/dev/null | grep careergraph > /dev/null; then
    echo -e "${GREEN}✓ Database exists${NC}"
else
    echo "Creating database..."
    createdb -U postgres careergraph
    echo -e "${GREEN}✓ Database created${NC}"
fi

echo -e "${GREEN}✓ Backend setup complete${NC}"
echo ""

# Frontend Setup
echo "🔧 Setting up Frontend..."
echo ""

cd ../frontend

# Install Node dependencies
echo "Installing Node dependencies..."
npm install --silent

# Copy .env file if it doesn't exist
if [ ! -f ".env" ]; then
    echo "Creating .env file..."
    if [ -f ".env.example" ]; then
        cp .env.example .env
    else
        echo "VITE_API_URL=http://localhost:5000/api" > .env
    fi
fi

echo -e "${GREEN}✓ Frontend setup complete${NC}"
echo ""

# Display instructions
echo "✅ Setup Complete!"
echo ""
echo "🚀 To start the application:"
echo ""
echo "Terminal 1 - Backend:"
echo "  cd backend"
echo "  source venv/bin/activate  # On Windows: venv\\Scripts\\activate"
echo "  python run.py"
echo ""
echo "Terminal 2 - Frontend:"
echo "  cd frontend"
echo "  npm run dev"
echo ""
echo "🌐 Application will be available at:"
echo "  Frontend: http://localhost:3000"
echo "  Backend: http://localhost:5000/api"
echo ""
echo "📚 For more information, see:"
echo "  - README.md - Project overview"
echo "  - SETUP_GUIDE.md - Detailed setup instructions"
echo "  - API_DOCUMENTATION.md - API endpoints reference"
echo ""

cd ../..
