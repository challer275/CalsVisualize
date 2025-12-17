# CalcVisualize - Setup and Usage Guide

## 🚀 Quick Start

### Prerequisites
- Node.js (v16 or higher) - [Download here](https://nodejs.org/)
- MongoDB (local or MongoDB Atlas) - [Get free cloud database](https://www.mongodb.com/cloud/atlas)
- npm or yarn package manager

### Installation

#### 1. Clone or Download the Project
```bash
cd d:\xampp\htdocs\CalcVisualize
```

#### 2. Backend Setup

```bash
# Navigate to backend folder
cd backend

# Install dependencies
npm install

# Create environment file
copy .env.example .env

# Edit .env file and update:
# - MONGODB_URI with your MongoDB connection string
# - PORT (default is 5000)

# Start the backend server
npm run dev
```

The backend API will be available at `http://localhost:5000`

#### 3. Frontend Setup

Open a new terminal:

```bash
# Navigate to frontend folder
cd frontend

# Install dependencies
npm install

# Create environment file
copy .env.example .env

# Edit .env file and set:
# REACT_APP_API_URL=http://localhost:5000/api

# Start the React app
npm start
```

The frontend will open automatically at `http://localhost:3000`

## 📖 Usage Guide

### Function Plotter
1. Navigate to "Function Plotter" from the navigation menu
2. Enter a mathematical function (e.g., `x^2`, `sin(x)`, `2*x + 1`)
3. Adjust X min and X max values for the viewing window
4. Click "Plot Function" to visualize
5. Try example functions for quick demos

**Supported Functions:**
- Polynomials: `x^2`, `x^3`, `2*x + 5`
- Trigonometric: `sin(x)`, `cos(x)`, `tan(x)`
- Exponential: `e^x`, `2^x`
- Logarithmic: `log(x)`, `log10(x)`
- Operations: `+`, `-`, `*`, `/`, `sqrt(x)`, `abs(x)`

### Derivative Visualizer
1. Go to "Derivatives" from the menu
2. Enter a function
3. Use the slider to select a point on the curve
4. Watch the tangent line update in real-time
5. View the slope and equation of the tangent line
6. See step-by-step derivative calculation

### Integral Visualizer
1. Navigate to "Integrals"
2. Enter a function
3. Use sliders to set lower and upper bounds
4. See the area under the curve highlighted
5. View the numerical result of the definite integral
6. Check step-by-step integration explanation

### Interactive Quiz
1. Click "Quiz" in the navigation
2. Choose between Derivatives or Integrals
3. Read the question and enter your answer
4. Click "Submit Answer" to check
5. Get instant feedback with explanations
6. Use hints if you're stuck
7. Track your score and accuracy

## 🏗️ Project Structure

```
CalcVisualize/
├── backend/                    # Node.js + Express API
│   ├── controllers/            # Request handlers
│   │   ├── mathController.js   # Math operations
│   │   ├── quizController.js   # Quiz logic
│   │   └── userController.js   # User progress
│   ├── models/                 # MongoDB schemas
│   │   ├── UserProgress.js     # User data model
│   │   └── QuizQuestion.js     # Quiz questions model
│   ├── routes/                 # API routes
│   │   ├── mathRoutes.js       # /api/math endpoints
│   │   ├── quizRoutes.js       # /api/quiz endpoints
│   │   └── userRoutes.js       # /api/user endpoints
│   ├── utils/                  # Helper functions
│   │   └── mathUtils.js        # Math calculations
│   ├── .env.example            # Environment template
│   ├── package.json            # Dependencies
│   └── server.js               # Entry point
│
├── frontend/                   # React application
│   ├── public/                 # Static files
│   │   └── index.html          # HTML template
│   ├── src/
│   │   ├── pages/              # Page components
│   │   │   ├── Home.js         # Landing page
│   │   │   ├── FunctionPlotter.js
│   │   │   ├── DerivativeVisualizer.js
│   │   │   ├── IntegralVisualizer.js
│   │   │   └── Quiz.js
│   │   ├── utils/
│   │   │   └── api.js          # API client
│   │   ├── App.js              # Main app component
│   │   ├── App.css             # Global styles
│   │   ├── index.js            # Entry point
│   │   └── index.css           # Base styles
│   ├── .env.example            # Environment template
│   └── package.json            # Dependencies
│
├── README.md                   # Main documentation
├── DEPLOYMENT.md               # Deployment guide
└── SETUP.md                    # This file
```

## 🔧 API Endpoints

### Math Endpoints
- `POST /api/math/evaluate` - Evaluate function at points
- `POST /api/math/derivative` - Calculate derivative with steps
- `POST /api/math/integral` - Calculate definite integral
- `POST /api/math/tangent` - Calculate tangent line at point

### Quiz Endpoints
- `GET /api/quiz/questions` - Get quiz questions
- `POST /api/quiz/submit` - Submit and check answer
- `GET /api/quiz/generate` - Generate random question

### User Endpoints
- `GET /api/user/:userId/progress` - Get user progress
- `PUT /api/user/:userId/progress` - Update progress
- `POST /api/user/:userId/save-function` - Save function
- `POST /api/user/:userId/quiz-score` - Add quiz score

## 🧪 Testing the Application

1. **Test Function Plotter:**
   - Try `x^2` - should show parabola
   - Try `sin(x)` - should show sine wave
   - Try `1/x` - should show hyperbola

2. **Test Derivative Visualizer:**
   - Enter `x^2`, move slider to x=2
   - Slope should be 4 (derivative is 2x)
   - Tangent line should touch curve at that point

3. **Test Integral Visualizer:**
   - Enter `x^2`, bounds 0 to 2
   - Result should be approximately 2.667
   - Green area should be highlighted

4. **Test Quiz:**
   - Generate a question
   - Submit an answer
   - Check feedback and score updates

## 🐛 Troubleshooting

### Node.js / NPM not found
**Windows:**
If you get `'npm' is not recognized...` error:

1. **Install Node.js:**
   - Download LTS from https://nodejs.org/
   - Run installer with "Add to PATH" enabled
   - Restart terminal after installation

2. **Verify installation:**
   ```cmd
   node -v
   npm -v
   ```

3. **If still not found, check PATH:**
   - Open System Properties → Environment Variables
   - Check `Path` variable includes: `C:\Program Files\nodejs`
   - Click "New" and add it if missing
   - Close and reopen all terminals

4. **Quick PATH check:**
   ```cmd
   where node
   where npm
   ```
   Should show the Node.js installation path.

**Note:** The `install.bat` script now checks for Node.js/NPM automatically and provides guidance if missing.

### Backend won't start
- Check if MongoDB is running
- Verify .env file has correct MONGODB_URI
- Ensure port 5000 is not in use
- Run `npm install` again

### Frontend won't start
- Check if backend is running
- Verify .env has correct API URL
- Clear npm cache: `npm cache clean --force`
- Delete node_modules and reinstall

### API errors
- Check browser console for errors
- Verify backend is running on correct port
- Check CORS settings in server.js
- Ensure API_URL in frontend .env is correct

### Graph not displaying
- Check if Chart.js is installed
- Open browser dev tools for errors
- Verify function syntax is correct
- Try simpler functions first

## 📚 Learning Resources

- **Calculus Basics:** Khan Academy, MIT OpenCourseWare
- **React:** Official React documentation
- **Node.js:** Node.js official guides
- **MongoDB:** MongoDB University (free courses)

## 🤝 Contributing

Contributions are welcome! To contribute:
1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## 📝 License

MIT License - feel free to use this project for learning and teaching!

## 🆘 Support

If you encounter issues:
1. Check this documentation
2. Review error messages carefully
3. Check browser console and terminal logs
4. Verify all dependencies are installed
5. Ensure environment variables are set correctly

## 🎓 Educational Use

This project is designed for educational purposes:
- Teachers: Use as teaching aid for calculus
- Students: Learn calculus concepts visually
- Developers: Learn full-stack development

Happy Learning! 📊📐🎯
