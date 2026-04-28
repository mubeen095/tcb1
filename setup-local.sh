#!/bin/bash

# EdTech Website - Local Production Setup Script

echo "🚀 Setting up EdTech Website for Local Production..."

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js first."
    exit 1
fi

echo -e "${BLUE}Node.js version:${NC} $(node -v)"
echo -e "${BLUE}npm version:${NC} $(npm -v)"
echo ""

# Setup backend dependencies
echo -e "${YELLOW}1️⃣  Installing backend dependencies...${NC}"
cd server
npm install
cd ..

# Setup frontend dependencies
echo -e "${YELLOW}2️⃣  Installing frontend dependencies...${NC}"
npm install

# Check if .env files exist
if [ ! -f "server/.env" ]; then
    echo -e "${YELLOW}⚠️  server/.env not found. Creating from .env.example...${NC}"
    cp server/.env.example server/.env
    echo -e "${YELLOW}📝 Please update server/.env with your credentials${NC}"
fi

if [ ! -f ".env.local" ]; then
    echo -e "${YELLOW}⚠️  .env.local not found. Creating...${NC}"
    echo "VITE_API_URL=http://localhost:4000/api/v1" > .env.local
fi

# Build frontend
echo -e "${YELLOW}3️⃣  Building frontend for production...${NC}"
npm run build

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Frontend built successfully!${NC}"
else
    echo -e "${RED}❌ Frontend build failed!${NC}"
    exit 1
fi

echo ""
echo -e "${GREEN}✅ Setup complete!${NC}"
echo ""
echo -e "${BLUE}📝 Next Steps:${NC}"
echo "1. Update your credentials in server/.env"
echo "2. Run: npm run dev-local"
echo "   or"
echo "3. Run: cd server && npm start"
echo ""
echo -e "${BLUE}🌐 Your site will be available at: http://localhost:4000${NC}"
