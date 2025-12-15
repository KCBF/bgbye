#!/bin/bash
# BGBye One-Click Installation Script for Linux/Ubuntu
# This script installs all dependencies and sets up the application

# Change to the script's directory
cd "$(dirname "$0")"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}  BGBye One-Click Installation${NC}"
echo -e "${BLUE}  For Ubuntu/Linux${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

# Check if running as root (we don't want that for npm install)
if [ "$EUID" -eq 0 ]; then 
    echo -e "${RED}Please do not run this script as root/sudo.${NC}"
    echo "The script will prompt for sudo when needed for system packages."
    exit 1
fi

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo -e "${YELLOW}Node.js is not installed.${NC}"
    echo "Installing Node.js and npm..."
    
    # Try to install Node.js using apt
    sudo apt update
    sudo apt install -y nodejs npm
    
    if ! command -v node &> /dev/null; then
        echo -e "${RED}Failed to install Node.js via apt.${NC}"
        echo "Please install Node.js manually from https://nodejs.org/"
        echo "Or use a Node Version Manager (nvm):"
        echo "  curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash"
        exit 1
    fi
fi

echo -e "${GREEN}✓ Node.js version: $(node --version)${NC}"
echo -e "${GREEN}✓ npm version: $(npm --version)${NC}"
echo ""

# Install npm dependencies
echo -e "${YELLOW}Installing npm dependencies...${NC}"
npm install
if [ $? -ne 0 ]; then
    echo -e "${RED}Error: Failed to install npm dependencies.${NC}"
    exit 1
fi
echo -e "${GREEN}✓ npm dependencies installed${NC}"
echo ""

# Check if Python 3 is installed
if ! command -v python3 &> /dev/null; then
    echo -e "${YELLOW}Python 3 is not installed. Installing...${NC}"
    sudo apt update
    sudo apt install -y python3 python3-pip python3-venv
fi

echo -e "${GREEN}✓ Python 3 version: $(python3 --version)${NC}"
echo ""

# Setup Python server
echo -e "${YELLOW}Setting up Python server environment...${NC}"
echo "This may take several minutes as it downloads PyTorch and other dependencies..."
echo ""

cd server
chmod +x setup.sh
./setup.sh

if [ $? -ne 0 ]; then
    echo -e "${RED}Error: Failed to set up Python server.${NC}"
    cd ..
    exit 1
fi

cd ..

echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  Installation Complete!${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo -e "${YELLOW}Important:${NC} Please restart your terminal or run:"
echo -e "  ${BLUE}source ~/.bashrc${NC}"
echo ""
echo "Then you can start BGBye with:"
echo -e "  ${BLUE}./start-bgbye.sh${NC}"
echo ""
echo "Or use npm directly:"
echo -e "  ${BLUE}npm run start:linux${NC}"
echo ""

