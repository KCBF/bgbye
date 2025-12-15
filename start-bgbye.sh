#!/bin/bash
# BGBye Launcher Script for Linux/Ubuntu
# This script starts both the frontend and backend servers and opens the browser

# Change to the script's directory
cd "$(dirname "$0")"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Set default port if not specified
FRONTEND_PORT=${PORT:-7881}

echo -e "${GREEN}BGBye Launcher for Linux${NC}"
echo "================================"
echo ""
echo -e "Frontend will run on port: ${YELLOW}${FRONTEND_PORT}${NC}"
echo "(Set PORT environment variable to change, e.g., PORT=3000 ./start-bgbye.sh)"
echo ""

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo -e "${RED}Error: Node.js is not installed or not in PATH.${NC}"
    echo "Please install Node.js from https://nodejs.org/ or use:"
    echo "  sudo apt update && sudo apt install -y nodejs npm"
    exit 1
fi

# Check if npm dependencies are installed
if [ ! -d "node_modules" ]; then
    echo -e "${YELLOW}Installing npm dependencies...${NC}"
    npm install
    if [ $? -ne 0 ]; then
        echo -e "${RED}Error: Failed to install npm dependencies.${NC}"
        exit 1
    fi
fi

# Check if Python virtual environment exists
if [ ! -f "server/venv/bin/activate" ]; then
    echo -e "${YELLOW}Warning: Python virtual environment not found.${NC}"
    echo "Please run 'npm run setup-server' first to set up the backend."
    echo ""
    read -p "Would you like to run setup now? (y/n) " -n 1 -r
    echo ""
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        npm run setup-server
        if [ $? -ne 0 ]; then
            echo -e "${RED}Error: Setup failed.${NC}"
            exit 1
        fi
        echo -e "${YELLOW}Please restart your terminal or run: source ~/.bashrc${NC}"
        echo "Then run this script again."
        exit 0
    else
        exit 1
    fi
fi

# Start npm start in the background (using Linux-specific script)
echo -e "${GREEN}Starting BGBye application...${NC}"
export PORT=$FRONTEND_PORT
npm run start:linux &
NPM_PID=$!

# Wait for the servers to start (checking the configured port)
echo "Waiting for servers to start..."
MAX_WAIT=30
WAIT_COUNT=0
while [ $WAIT_COUNT -lt $MAX_WAIT ]; do
    if netstat -an 2>/dev/null | grep -q ":${FRONTEND_PORT}.*LISTEN" || ss -an 2>/dev/null | grep -q ":${FRONTEND_PORT}.*LISTEN"; then
        break
    fi
    sleep 2
    WAIT_COUNT=$((WAIT_COUNT + 2))
    echo -n "."
done
echo ""

# Wait a bit more to ensure everything is ready
sleep 3

# Open the browser
if command -v xdg-open &> /dev/null; then
    echo -e "${GREEN}Opening browser...${NC}"
    xdg-open http://localhost:${FRONTEND_PORT} 2>/dev/null &
elif command -v gnome-open &> /dev/null; then
    gnome-open http://localhost:${FRONTEND_PORT} 2>/dev/null &
elif command -v kde-open &> /dev/null; then
    kde-open http://localhost:${FRONTEND_PORT} 2>/dev/null &
else
    echo -e "${YELLOW}Could not automatically open browser.${NC}"
    echo "Please open http://localhost:${FRONTEND_PORT} manually"
fi

echo ""
echo -e "${GREEN}BGBye is now running!${NC}"
echo "Frontend: http://localhost:${FRONTEND_PORT}"
echo "Backend API: http://localhost:9876"
echo ""
echo "Press Ctrl+C to stop the application."
echo ""

# Wait for user interrupt
trap "echo ''; echo 'Stopping BGBye...'; kill $NPM_PID 2>/dev/null; exit 0" INT TERM
wait $NPM_PID

