# CalcVisualize - One-Click Installation Package

## 🚀 For End Users - Quick Installation

### Windows Users

1. **Download** the CalcVisualize folder
2. **Double-click** `INSTALL.bat`
3. **Follow** the installation wizard
4. **Start** by double-clicking `Start CalcVisualize.bat`

That's it! The application will open in your browser automatically.

### Mac/Linux Users

1. **Download** the CalcVisualize folder
2. **Open Terminal** and navigate to the folder:
   ```bash
   cd /path/to/CalcVisualize
   ```
3. **Run the installer**:
   ```bash
   chmod +x install.sh
   ./install.sh
   ```
4. **Start the application**:
   ```bash
   ./start-calcvisualize.sh
   ```

## 📦 What Gets Installed

The installer will:
- ✅ Check for Node.js (required)
- ✅ Install all dependencies automatically
- ✅ Configure environment settings
- ✅ Set up MongoDB connection (local or cloud)
- ✅ Create easy-to-use launch scripts
- ✅ Create desktop shortcuts and instructions

## 🎯 After Installation

### Starting the Application

**Windows:**
- Double-click `Start CalcVisualize.bat`

**Mac/Linux:**
- Run `./start-calcvisualize.sh`
- Or run `npm start` from the folder

### Accessing the Application

Once started, open your browser to:
- **Application**: http://localhost:3000
- **API Backend**: http://localhost:5000

### Stopping the Application

**Windows:**
- Close the command window

**Mac/Linux:**
- Press `Ctrl+C` in the terminal
- Or run `./stop-calcvisualize.sh`

## 📋 Prerequisites

### Required:
- **Node.js** version 16 or higher
  - Download from: https://nodejs.org/
  - Choose the LTS (Long Term Support) version

### Optional:
- **MongoDB** (for data persistence)
  - Local: Download from https://www.mongodb.com/
  - Cloud: Use MongoDB Atlas (free tier)
  - The installer will help you configure this

## 🛠️ Installation Methods

### Method 1: One-Click Installer (Recommended for End Users)

**Windows:**
```
Double-click INSTALL.bat
```

**Mac/Linux:**
```bash
chmod +x install.sh && ./install.sh
```

This will:
1. Check prerequisites
2. Install all dependencies
3. Configure settings interactively
4. Create start scripts
5. Set up shortcuts

### Method 2: Automated Script (For Developers)

```bash
npm run setup
```

This runs the interactive setup wizard with more control options.

### Method 3: Manual Installation (Advanced)

```bash
# Install root dependencies
npm install

# Install backend
cd backend && npm install && cd ..

# Install frontend
cd frontend && npm install && cd ..

# Configure environment
cp backend/.env.example backend/.env
cp frontend/.env.example frontend/.env

# Edit .env files with your settings

# Start application
npm start
```

## 🎮 Using the Application

### 1. Function Plotter
- Enter any mathematical function (e.g., `x^2`, `sin(x)`)
- Adjust the viewing window
- See the graph instantly

### 2. Derivative Visualizer
- Input a function
- Use the slider to select a point
- Watch the tangent line move along the curve
- View the derivative calculation

### 3. Integral Visualizer
- Enter a function
- Set lower and upper bounds with sliders
- See the area under the curve highlighted
- View the numerical result

### 4. Interactive Quiz
- Choose Derivatives or Integrals
- Answer questions
- Get instant feedback
- Track your progress

## 🐛 Troubleshooting

### "Node.js not found"
- Install Node.js from https://nodejs.org/
- Restart your computer
- Run the installer again

### "Cannot connect to MongoDB"
- Option 1: Use MongoDB Atlas (cloud) - free tier
- Option 2: Install MongoDB locally
- The installer will guide you through configuration

### "Port already in use"
- Edit `backend/.env` and change the PORT number
- Edit `frontend/.env` to match the new backend port

### "Module not found" errors
- Delete `node_modules` folders
- Run the installer again
- Or run: `npm run install-all`

### Application won't start
1. Check if Node.js is installed: `node --version`
2. Check if MongoDB is running (if using local)
3. Review `GETTING_STARTED.md` for detailed help
4. Check the console for error messages

## 📁 Package Contents

```
CalcVisualize/
├── INSTALL.bat              # Windows one-click installer
├── install.sh               # Mac/Linux installer
├── setup-wizard.js          # Interactive setup wizard
├── package.json             # Root package with scripts
├── Start CalcVisualize.bat  # Windows launcher (created by installer)
├── start-calcvisualize.sh   # Mac/Linux launcher (created by installer)
├── QUICK_START.txt          # Quick reference (created by installer)
├── backend/                 # Backend API server
├── frontend/                # React frontend application
└── Documentation files
```

## 🌐 Deployment for Production

For deploying to a web server (not end users):
1. See `DEPLOYMENT.md` for detailed instructions
2. Supports Vercel, Netlify, Heroku, and more
3. Includes MongoDB Atlas integration

## 💡 Tips for End Users

1. **Keep it simple**: Just use the one-click installer
2. **Check prerequisites**: Make sure Node.js is installed first
3. **Use MongoDB Atlas**: Easier than local MongoDB setup
4. **Read QUICK_START.txt**: Quick reference after installation
5. **Bookmark the URLs**: Save http://localhost:3000

## 🆘 Support

If you encounter issues:
1. Check `GETTING_STARTED.md` - detailed troubleshooting
2. Check `QUICK_START.txt` - common solutions
3. Review error messages carefully
4. Ensure all prerequisites are met

## 📄 License

MIT License - Free to use and distribute

## 🎓 Educational Use

Perfect for:
- Students learning calculus
- Teachers demonstrating concepts
- Self-paced learning
- Visual learners
- Practice and assessment

---

**Ready to install?** Just double-click the installer and follow the prompts!

**Questions?** See the documentation files or check the troubleshooting section above.

**Happy Learning! 📊📐🎯**
