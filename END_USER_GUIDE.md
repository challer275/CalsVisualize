# 🚀 CalcVisualize - End User Installation Guide

## For People Who Just Want It To Work!

### Windows - 3 Easy Steps

1. **Make sure you have Node.js installed**
   - Download from: https://nodejs.org/
   - Get the LTS (Long Term Support) version
   - Run the installer (keep clicking Next)
   - Restart your computer

2. **Run the setup wizard**
   - Open the CalcVisualize folder
   - Double-click `setup-wizard.js` OR
   - Right-click on the folder, choose "Open in Terminal"
   - Type: `node setup-wizard.js`
   - Answer the questions (press Enter for defaults)

3. **Start using CalcVisualize**
   - Double-click `Start CalcVisualize.bat`
   - Browser will open automatically
   - Start learning calculus!

### Mac/Linux - 3 Easy Steps

1. **Install Node.js**
   ```bash
   # Mac (using Homebrew)
   brew install node
   
   # Or download from https://nodejs.org/
   ```

2. **Run the setup**
   ```bash
   cd /path/to/CalcVisualize
   node setup-wizard.js
   ```

3. **Start the app**
   ```bash
   npm start
   # Or use the start script created by installer
   ```

## What If I Don't Have Node.js?

### Install Node.js (5 minutes)

1. Go to https://nodejs.org/
2. Download the LTS version (recommended)
3. Run the installer
4. Restart your computer
5. Come back and run the setup wizard

## MongoDB Setup (Optional but Recommended)

The installer will ask about MongoDB. Here are your options:

### Option 1: MongoDB Atlas (Easiest - Recommended)
1. Go to https://www.mongodb.com/cloud/atlas
2. Sign up for free account
3. Create a free cluster (M0)
4. Click "Connect" → "Connect your application"
5. Copy the connection string
6. Paste it when the installer asks

### Option 2: Local MongoDB
1. Download from https://www.mongodb.com/try/download/community
2. Install it
3. Press Enter when installer asks (uses default local connection)

### Option 3: Skip it for now
- Just press Enter when asked
- Uses default setting
- You can always change it later by editing `backend/.env`

## Created Files After Installation

The installer creates these helpful files:

- `Start CalcVisualize.bat` - Double-click to start (Windows)
- `start-calcvisualize.sh` - Run to start (Mac/Linux)
- `QUICK_START.txt` - Quick reference guide
- Desktop shortcut with instructions

## Using CalcVisualize

Once started, go to: **http://localhost:3000**

### Features:

1. **Function Plotter** - Graph any function
   - Try: `x^2`, `sin(x)`, `e^x`

2. **Derivatives** - See tangent lines
   - Move slider to see changes
   - View slope calculations

3. **Integrals** - See area under curves
   - Adjust bounds with sliders
   - Get numerical results

4. **Quiz** - Test your knowledge
   - Instant feedback
   - Track your score

## Troubleshooting

### "I can't find Node.js!"
- Download from https://nodejs.org/
- Install the LTS version
- Restart computer
- Try again

### "Setup wizard won't start"
```bash
# Make sure you're in the right folder
cd d:\xampp\htdocs\CalcVisualize

# Run with node directly
node setup-wizard.js
```

### "npm command not found" (Mac/Linux)
```bash
# Install Node.js with Homebrew
brew install node

# Or download from nodejs.org
```

### "Port already in use"
- Another program is using port 3000 or 5000
- Close other development servers
- Or edit the .env files to use different ports

### "Can't connect to MongoDB"
- Use MongoDB Atlas (cloud) instead
- It's free and easier than local installation
- The setup wizard will help you configure it

## Need More Help?

Check these files in the CalcVisualize folder:
- `INSTALLATION_PACKAGE.md` - Detailed installation guide
- `GETTING_STARTED.md` - Getting started guide
- `SETUP.md` - Complete setup documentation
- `QUICK_START.txt` - Quick reference

## For Teachers/Educators

### Distributing to Students:

1. **Give students the folder** with all files
2. **Instruct them** to run `setup-wizard.js`
3. **Help them** install Node.js if needed
4. **Recommend** MongoDB Atlas for easiest setup

### Lab/Classroom Setup:

```bash
# One-time setup on each computer
node setup-wizard.js

# Students just need to start it
npm start
# or double-click Start CalcVisualize.bat
```

## Updates and Maintenance

### Updating Dependencies:
```bash
cd backend && npm update && cd..
cd frontend && npm update && cd..
```

### Resetting Everything:
```bash
# Delete node_modules in both folders
# Run setup-wizard.js again
node setup-wizard.js
```

## System Requirements

**Minimum:**
- Windows 10 / macOS 10.14 / Linux (recent)
- Node.js 16 or higher
- 4GB RAM
- Modern web browser (Chrome, Firefox, Edge, Safari)

**Recommended:**
- Node.js 18 LTS or higher
- 8GB RAM
- Google Chrome (best performance)

## Quick Reference Card

```
┌─────────────────────────────────────────┐
│       CalcVisualize Quick Start         │
├─────────────────────────────────────────┤
│ Install:  node setup-wizard.js         │
│ Start:    npm start                     │
│ URL:      http://localhost:3000        │
│ Stop:     Press Ctrl+C in terminal     │
│                                         │
│ Having issues?                          │
│ See GETTING_STARTED.md                  │
└─────────────────────────────────────────┘
```

---

**Remember**: If you get stuck, read the error messages! They usually tell you exactly what's wrong.

**Still stuck?** Check the documentation files or ask for help!

**Happy Learning! 📊📐🎯**
