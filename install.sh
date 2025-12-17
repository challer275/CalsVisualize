#!/bin/bash

# CalcVisualize One-Click Installer for Mac/Linux
# This script installs and configures everything needed

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo "========================================"
echo "  CalcVisualize One-Click Installer"
echo "========================================"
echo ""

# Check Node.js
echo -e "${BLUE}[Step 1/5] Checking Node.js installation...${NC}"
if ! command -v node &> /dev/null; then
    echo -e "${RED}ERROR: Node.js is not installed!${NC}"
    echo ""
    echo "Please install Node.js from: https://nodejs.org/"
    echo "Recommended: LTS version (v16 or higher)"
    echo ""
    exit 1
else
    NODE_VERSION=$(node --version)
    echo -e "${GREEN}SUCCESS: Node.js $NODE_VERSION detected${NC}"
fi

# Check npm
if ! command -v npm &> /dev/null; then
    echo -e "${RED}ERROR: npm is not installed!${NC}"
    exit 1
fi

# Get script directory
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"
cd "$SCRIPT_DIR"

# Install root dependencies
echo ""
echo -e "${BLUE}[Step 2/5] Installing setup tools...${NC}"
npm install --no-save concurrently nodemon 2>&1 | grep -v "npm WARN"
echo -e "${GREEN}SUCCESS: Setup tools installed${NC}"

# Run setup wizard
echo ""
echo -e "${BLUE}[Step 3/5] Running setup wizard...${NC}"
echo ""
node setup-wizard.js

if [ $? -ne 0 ]; then
    echo ""
    echo -e "${RED}ERROR: Setup wizard failed!${NC}"
    echo "Please check the error messages above."
    exit 1
fi

# Create launch script
echo ""
echo -e "${BLUE}[Step 4/5] Creating launch scripts...${NC}"

cat > start-calcvisualize.sh << 'EOF'
#!/bin/bash

echo "========================================"
echo "  CalcVisualize Application"
echo "========================================"
echo ""
echo "Starting servers..."
echo "Backend: http://localhost:5000"
echo "Frontend: http://localhost:3000"
echo ""
echo "Opening browser in 5 seconds..."
echo "Press Ctrl+C to stop the servers"
echo "========================================"
echo ""

sleep 5

# Open browser
if command -v xdg-open &> /dev/null; then
    xdg-open http://localhost:3000 &
elif command -v open &> /dev/null; then
    open http://localhost:3000 &
fi

# Start application
npm start
EOF

chmod +x start-calcvisualize.sh
echo -e "${GREEN}SUCCESS: Launch script created${NC}"

# Create stop script
cat > stop-calcvisualize.sh << 'EOF'
#!/bin/bash
echo "Stopping CalcVisualize..."
pkill -f "node.*server.js"
pkill -f "react-scripts"
echo "CalcVisualize stopped."
EOF

chmod +x stop-calcvisualize.sh

# Final setup
echo ""
echo -e "${BLUE}[Step 5/5] Final configuration...${NC}"

# Create desktop shortcut for Mac
if [[ "$OSTYPE" == "darwin"* ]]; then
    DESKTOP="$HOME/Desktop"
    if [ -d "$DESKTOP" ]; then
        echo "CalcVisualize Application" > "$DESKTOP/CalcVisualize - README.txt"
        echo "" >> "$DESKTOP/CalcVisualize - README.txt"
        echo "Location: $SCRIPT_DIR" >> "$DESKTOP/CalcVisualize - README.txt"
        echo "" >> "$DESKTOP/CalcVisualize - README.txt"
        echo "To Start:" >> "$DESKTOP/CalcVisualize - README.txt"
        echo "1. Open Terminal" >> "$DESKTOP/CalcVisualize - README.txt"
        echo "2. cd $SCRIPT_DIR" >> "$DESKTOP/CalcVisualize - README.txt"
        echo "3. ./start-calcvisualize.sh" >> "$DESKTOP/CalcVisualize - README.txt"
        echo "" >> "$DESKTOP/CalcVisualize - README.txt"
        echo "Or run: npm start" >> "$DESKTOP/CalcVisualize - README.txt"
    fi
fi

# Success!
clear
echo ""
echo "========================================"
echo "  Installation Complete! 🎉"
echo "========================================"
echo ""
echo "CalcVisualize has been installed successfully!"
echo ""
echo "Location: $SCRIPT_DIR"
echo ""
echo "TO START:"
echo "  ./start-calcvisualize.sh"
echo "  or: npm start"
echo ""
echo "TO STOP:"
echo "  Press Ctrl+C in the terminal"
echo "  or: ./stop-calcvisualize.sh"
echo ""
echo "URLS:"
echo "  - Application: http://localhost:3000"
echo "  - Backend API: http://localhost:5000"
echo ""
echo "For troubleshooting, see:"
echo "  - GETTING_STARTED.md"
echo "  - QUICK_START.txt"
echo ""
echo "========================================"
echo ""
