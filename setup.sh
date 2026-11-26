#!/bin/bash

# Extramart Hyper Market - Quick Start Script
# Run this to set up development environment

echo "🚀 Extramart Hyper Market - QR Payment Setup"
echo "========================================"
echo ""

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check Bun installation
echo -e "${BLUE}Checking Bun installation...${NC}"
if ! command -v bun &> /dev/null; then
    echo "❌ Bun not found."
    echo ""
    echo "Install Bun with one of these commands:"
    echo "  macOS/Linux: curl -fsSL https://bun.sh/install | bash"
    echo "  Windows (PowerShell): irm bun.sh/install.ps1 | iex"
    echo ""
    echo "Or visit: https://bun.sh"
    exit 1
fi
echo -e "${GREEN}✓ Bun $(bun --version)${NC}"

# Frontend setup
echo ""
echo -e "${BLUE}Setting up Frontend...${NC}"
if [ ! -f ".env" ]; then
    if [ -f ".env.example" ]; then
        cp .env.example .env
        echo -e "${GREEN}✓ Created .env file${NC}"
    fi
fi

if [ ! -d "node_modules" ]; then
    echo "Installing frontend dependencies with Bun..."
    bun install
fi
echo -e "${GREEN}✓ Frontend ready${NC}"

# Backend setup
echo ""
echo -e "${BLUE}Setting up Backend...${NC}"
cd backend

if [ ! -f ".env" ]; then
    if [ -f ".env.example" ]; then
        cp .env.example .env
        echo -e "${GREEN}✓ Created backend/.env file${NC}"
        echo ""
        echo -e "${YELLOW}⚠️  UPDATE backend/.env WITH YOUR PAYTM CREDENTIALS:${NC}"
        echo "   PAYTM_MERCHANT_ID=oAqfaJ24295935325563"
        echo "   PAYTM_MERCHANT_KEY=WqZs7&tlq7h5Oasn"
        echo ""
    fi
fi

if [ ! -d "node_modules" ]; then
    echo "Installing backend dependencies with Bun..."
    bun install
fi
echo -e "${GREEN}✓ Backend ready${NC}"

cd ..

echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}Setup Complete! 🎉${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""

echo "Next steps:"
echo ""
echo "1. Update credentials:"
echo -e "   ${YELLOW}nano backend/.env${NC}"
echo "   (If not already updated with your credentials)"
echo ""
echo "2. Start the backend (in one terminal):"
echo -e "   ${YELLOW}cd backend && bun run dev${NC}"
echo ""
echo "3. Start the frontend (in another terminal):"
echo -e "   ${YELLOW}bun run dev${NC}"
echo ""
echo "4. Frontend will open at: ${BLUE}http://localhost:5173${NC}"
echo "   Backend API at: ${BLUE}http://localhost:5000${NC}"
echo ""
echo "Test QR Payment:"
echo "   Navigate to Cart → Checkout → QR Payment"
echo ""
