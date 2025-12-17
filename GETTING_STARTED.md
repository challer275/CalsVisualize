# 🚀 CalcVisualize - Getting Started Guide

Welcome to CalcVisualize! This guide will help you get the application running in just a few minutes.

## ⚡ Quick Start (3 Easy Steps)

### Step 1: Install Dependencies

**Option A - Automated (Windows):**
```bash
# Double-click or run:
install.bat
```

**Option B - Manual:**
```bash
# Backend
cd backend
npm install

# Frontend (in a new terminal)
cd frontend
npm install
```

### Step 2: Start MongoDB

**Option A - Local MongoDB:**
```bash
# Start MongoDB service
# Windows: MongoDB should start automatically
# Mac: brew services start mongodb-community
# Linux: sudo systemctl start mongod
```

**Option B - MongoDB Atlas (Recommended for beginners):**
1. Go to https://www.mongodb.com/cloud/atlas
2. Create a free account
3. Create a free cluster (M0)
4. Click "Connect" → "Connect your application"
5. Copy the connection string
6. Paste it in `backend\.env` as `MONGODB_URI`

### Step 3: Start the Application

**Option A - Automated (Windows):**
```bash
# Double-click or run:
start-dev.bat
```

**Option B - Manual:**
```bash
# Terminal 1 - Backend
cd backend
npm run dev

# Terminal 2 - Frontend
cd frontend
npm start
```

## 🎉 Success!

If everything is working:
- Backend API: http://localhost:5000
- Frontend App: http://localhost:3000 (opens automatically)

You should see:
- A beautiful landing page with navigation
- Four main features: Function Plotter, Derivatives, Integrals, Quiz

## 🧪 Test the Application

### 1. Test Function Plotter
- Click "Function Plotter" in navigation
- Try entering: `x^2`
- Click "Plot Function"
- ✅ You should see a parabola

### 2. Test Derivatives
- Click "Derivatives" in navigation
- Enter: `x^2`
- Move the slider
- ✅ You should see a tangent line moving along the curve

### 3. Test Integrals
- Click "Integrals" in navigation
- Enter: `x^2`
- Adjust the bounds with sliders
- ✅ You should see green area under the curve

### 4. Test Quiz
- Click "Quiz" in navigation
- Click "Start Quiz" or generate a question
- Enter an answer and submit
- ✅ You should get instant feedback

## 🐛 Troubleshooting

### Backend won't start?

**Problem**: "Cannot connect to MongoDB"
**Solution**: 
1. Check if MongoDB is running
2. Verify MONGODB_URI in `backend\.env`
3. Try MongoDB Atlas (cloud) instead

**Problem**: "Port 5000 already in use"
**Solution**: 
1. Change PORT in `backend\.env` to 5001
2. Update REACT_APP_API_URL in `frontend\.env` to match

### Frontend won't start?

**Problem**: "Cannot GET /api/..."
**Solution**: 
1. Make sure backend is running first
2. Check REACT_APP_API_URL in `frontend\.env`

**Problem**: "Module not found"
**Solution**: 
```bash
cd frontend
rm -rf node_modules
npm install
```

### Graphs not showing?

**Problem**: "Chart not rendering"
**Solution**: 
1. Check browser console (F12) for errors
2. Try a simpler function first (like `x^2`)
3. Make sure backend API is responding

### Common Fixes

```bash
# Clear npm cache
npm cache clean --force

# Reinstall backend dependencies
cd backend
rm -rf node_modules
npm install

# Reinstall frontend dependencies
cd frontend
rm -rf node_modules
npm install
```

## 📱 Browser Compatibility

Tested and working on:
- ✅ Chrome (Recommended)
- ✅ Firefox
- ✅ Edge
- ✅ Safari
- ⚠️ Internet Explorer (Not supported)

## 🎓 How to Use Each Feature

### Function Plotter
1. Type a function (e.g., `sin(x)`, `x^3`, `e^x`)
2. Adjust X min/max if needed
3. Click "Plot Function"
4. Try example functions for inspiration

**Supported Functions:**
- Polynomials: `x^2`, `x^3`, `2*x + 5`
- Trig: `sin(x)`, `cos(x)`, `tan(x)`
- Exponential: `e^x`, `2^x`
- Logarithmic: `log(x)`, `log10(x)`
- Operations: `sqrt(x)`, `abs(x)`, `1/x`

### Derivative Visualizer
1. Enter a function
2. Use the slider to select a point
3. Watch the tangent line update
4. View the slope (derivative value)
5. See step-by-step calculation

**Tips:**
- For `x^2`, at x=2, slope = 4
- For `sin(x)`, at x=0, slope = 1
- Slope shows rate of change

### Integral Visualizer
1. Enter a function
2. Set lower bound (start)
3. Set upper bound (end)
4. See the area highlighted
5. View numerical result

**Tips:**
- Larger bounds = larger area
- Negative functions = negative area
- Result shows square units

### Interactive Quiz
1. Choose Derivatives or Integrals
2. Read the question
3. Enter your answer
4. Submit and get instant feedback
5. Click "Next Question" to continue

**Tips:**
- Use "Show Hint" if stuck
- Don't worry about mistakes
- Practice makes perfect!

## 🌟 Pro Tips

1. **Use Chrome DevTools** (F12) to see what's happening
2. **Start with simple functions** like `x^2` before trying complex ones
3. **Check the console** if something doesn't work
4. **Read error messages** - they usually tell you what's wrong
5. **Try the examples** provided in each feature

## 📚 Additional Resources

- **Full Documentation**: See `SETUP.md` for detailed info
- **Deployment Guide**: See `DEPLOYMENT.md` for production deployment
- **API Reference**: See `README.md` for API endpoints
- **Project Summary**: See `PROJECT_SUMMARY.md` for overview

## 🆘 Still Need Help?

1. **Read the error message** - It usually tells you what's wrong
2. **Check the console** - Press F12 in your browser
3. **Review the documentation** - All files in the root directory
4. **Check MongoDB** - Make sure it's running and accessible
5. **Verify environment files** - Double-check `.env` files

## 📝 Configuration Files

### backend\.env
```
PORT=5000
MONGODB_URI=mongodb://localhost:27017/calcvisualize
NODE_ENV=development
```

### frontend\.env
```
REACT_APP_API_URL=http://localhost:5000/api
```

## ✅ Checklist

Before starting, make sure you have:
- [ ] Node.js installed (v16+)
- [ ] MongoDB running (local or Atlas)
- [ ] Dependencies installed (ran npm install)
- [ ] Environment files configured (.env)
- [ ] Ports 3000 and 5000 available

## 🎯 What's Next?

Once you have it running:
1. **Explore all features** - Try each page
2. **Test different functions** - Get creative!
3. **Take the quiz** - Test your knowledge
4. **Read the code** - Learn how it works
5. **Customize it** - Make it your own!

## 🚀 Ready for Production?

See `DEPLOYMENT.md` for instructions on deploying to:
- Vercel (Frontend)
- Heroku (Backend)
- MongoDB Atlas (Database)

---

**Need help?** Check the other documentation files or review the code comments!

**Happy Learning! 📊📐🎯**
