# CalcVisualize 📊

An interactive web-based calculus learning platform that helps students visualize and understand derivatives and integrals through interactive graphs and step-by-step explanations.

![CalcVisualize](https://img.shields.io/badge/Status-Complete-brightgreen)
![License](https://img.shields.io/badge/License-MIT-blue)
![React](https://img.shields.io/badge/React-18.2.0-blue)
![Node](https://img.shields.io/badge/Node-16+-green)

## ✨ Features

### � Calculus Lessons
- **Comprehensive concept explanations** covering all calculus fundamentals
- **7 major topics**: Functions, Limits, Derivatives, Integrals, Continuity, Optimization, and Related Rates
- **Clear examples and explanations** for each concept
- **Interactive navigation** between lesson topics
- **Direct links** to practice tools after each lesson
- **Study tips** to enhance learning effectiveness

### �📈 Function Plotter
- Input any mathematical function and see its graph in real-time
- Support for polynomials, trigonometric, exponential, and logarithmic functions
- Adjustable viewing window with X min/max controls
- Example functions for quick testing

### 📐 Derivative Visualization
- Interactive tangent lines with draggable slider
- Real-time calculation of slopes at any point
- Visualize how derivatives represent instantaneous rate of change
- Step-by-step derivative calculation with detailed explanations

### 🔢 Integral Visualization
- Highlighted area under curve between two adjustable bounds
- Interactive sliders for lower and upper bounds
- Numerical integration using Simpson's Rule
- Visual representation of definite integrals

### 📝 Step-by-Step Explanations
- Detailed breakdown of derivative calculations
- Clear integral computation steps
- Mathematical notation and simplified results
- Educational explanations at each step

### 🎯 Interactive Quizzes
- Dynamic question generation for derivatives and integrals
- Instant feedback on answers
- Score tracking and accuracy percentage
- Helpful hints for learning
- Separate categories for focused practice

## 🛠️ Tech Stack

### Frontend
- **React.js 18.2** - Dynamic UI and component architecture
- **Chart.js 4.4** - Beautiful, responsive graph visualizations
- **React Router 6** - Seamless navigation between features
- **Axios** - HTTP client for API communication
- **Math.js** - Mathematical expression parsing

### Backend
- **Node.js + Express** - RESTful API server
- **Math.js 12.2** - Symbolic mathematics and calculus operations
- **MongoDB** - User progress and quiz data storage
- **Mongoose** - Elegant MongoDB object modeling
- **CORS** - Cross-origin resource sharing

## Project Structure

```
CalcVisualize/
├── backend/           # Node.js + Express API
│   ├── models/        # MongoDB schemas
│   ├── routes/        # API routes
│   ├── controllers/   # Business logic
│   ├── utils/         # Helper functions
│   └── server.js      # Entry point
├── frontend/          # React application
│   ├── public/        # Static files
│   └── src/
│       ├── components/  # React components
│       ├── pages/       # Page components
│       ├── utils/       # Utility functions
│       └── App.js       # Main app component
└── README.md
```

## 🚀 Quick Start

### 🌐 Deploy to Web Hosting (Internet-Accessible Deployment)

**Want to deploy CalcVisualize to the internet?**

📘 **[WEB_HOSTING_GUIDE.md](WEB_HOSTING_GUIDE.md)** - Complete guide for deploying to production web hosting  
📋 **[DEPLOYMENT_CHECKLIST.md](DEPLOYMENT_CHECKLIST.md)** - Step-by-step deployment checklist  
⚡ **[QUICK_DEPLOY.md](QUICK_DEPLOY.md)** - Fast deployment to popular platforms

Platforms covered:
- **Frontend**: Vercel, Netlify (Free tier available)
- **Backend**: Render, Railway, Heroku (Free tier available)
- **Database**: MongoDB Atlas (Free tier available)

### 💻 Local Development / End-User Installation

**For people who just want it to work on their computer:**

1. **Install Node.js** from https://nodejs.org/ (if not already installed)
2. **Run the setup wizard**:
   ```bash
   node setup-wizard.js
   ```
3. **Start the application**:
   ```bash
   npm start
   ```
   Or double-click `Start CalcVisualize.bat` (Windows)

**That's it!** The browser will open automatically at http://localhost:3000

👉 See [END_USER_GUIDE.md](END_USER_GUIDE.md) for step-by-step instructions  
👉 See [INSTALLATION_PACKAGE.md](INSTALLATION_PACKAGE.md) for packaging for end users

### Prerequisites
- **Node.js** v16 or higher ([Download](https://nodejs.org/))
- **MongoDB** - Local installation or [MongoDB Atlas](https://www.mongodb.com/cloud/atlas) (free tier recommended)
- **npm** (comes with Node.js)

### Automated Installation Options

**Option 1: Interactive Setup Wizard (Easiest)**
```bash
node setup-wizard.js
```
Guides you through:
- Environment configuration
- MongoDB setup (local or Atlas)
- Dependency installation
- Launch script creation

**Option 2: Automated Script (Windows)**
```bash
# Run the installer (installs everything)
INSTALL.bat

# Start the application
Start CalcVisualize.bat
```

### Manual Installation

#### Backend Setup

```bash
cd backend
npm install
copy .env.example .env  # Windows
# or cp .env.example .env  # Mac/Linux

# Edit .env file:
# PORT=5000
# MONGODB_URI=mongodb://localhost:27017/calcvisualize
# NODE_ENV=development

npm run dev
```

Backend will start on `http://localhost:5000`

#### Frontend Setup

```bash
cd frontend
npm install
copy .env.example .env  # Windows
# or cp .env.example .env  # Mac/Linux

# Edit .env file:
# REACT_APP_API_URL=http://localhost:5000/api

npm start
```

Frontend will start on `http://localhost:3000` and open automatically in your browser

## Environment Variables

### Backend (.env)
```
PORT=5000
MONGODB_URI=mongodb://localhost:27017/calcvisualize
NODE_ENV=development
```

## 📡 API Endpoints

### Math Operations
- `POST /api/math/evaluate` - Evaluate function at given points
  - Body: `{ function, xMin, xMax, points }`
- `POST /api/math/derivative` - Calculate derivative with steps
  - Body: `{ function, x? }`
- `POST /api/math/integral` - Calculate definite integral
  - Body: `{ function, lowerBound, upperBound }`
- `POST /api/math/tangent` - Calculate tangent line at point
  - Body: `{ function, x }`

### Quiz System
- `GET /api/quiz/questions` - Get quiz questions
  - Query: `?type=derivative&difficulty=medium&limit=10`
- `POST /api/quiz/submit` - Submit and check answer
  - Body: `{ questionId, answer }`
- `GET /api/quiz/generate` - Generate random question
  - Query: `?type=derivative`

### User Progress
- `GET /api/user/:userId/progress` - Get user progress
- `PUT /api/user/:userId/progress` - Update progress
- `POST /api/user/:userId/save-function` - Save function
- `POST /api/user/:userId/quiz-score` - Add quiz score

## 🌐 Deployment

Detailed deployment instructions are available in [DEPLOYMENT.md](DEPLOYMENT.md)

### Frontend (Vercel/Netlify)
```bash
cd frontend
npm run build
# Deploy the 'build' folder
```
- **Build Command**: `npm run build`
- **Publish Directory**: `build`
- **Environment Variable**: `REACT_APP_API_URL`

### Backend (Heroku/Railway/Render)
```bash
cd backend
# Configure environment variables
# Deploy via Git or platform CLI
```
- **Start Command**: `node server.js`
- **Environment Variables**: `MONGODB_URI`, `PORT`, `NODE_ENV`

## 📚 Documentation

- **[SETUP.md](SETUP.md)** - Detailed setup and usage guide
- **[DEPLOYMENT.md](DEPLOYMENT.md)** - Production deployment instructions
- **[README.md](README.md)** - This file (overview)

## 🎓 Usage Examples

### Plotting a Function
```javascript
// Visit Function Plotter page
// Enter: x^2 + 2*x - 1
// Set range: -10 to 10
// Click "Plot Function"
```

### Visualizing Derivatives
```javascript
// Visit Derivative Visualizer
// Enter: sin(x)
// Move slider to x = π/2
// Observe slope = cos(π/2) = 0
```

### Calculating Integrals
```javascript
// Visit Integral Visualizer
// Enter: x^2
// Bounds: 0 to 3
// Result: 9 square units
```

## 🤝 Contributing

Contributions are welcome! Here's how you can help:

1. **Fork the repository**
2. **Create a feature branch** (`git checkout -b feature/AmazingFeature`)
3. **Commit your changes** (`git commit -m 'Add some AmazingFeature'`)
4. **Push to the branch** (`git push origin feature/AmazingFeature`)
5. **Open a Pull Request**

### Development Guidelines
- Follow existing code style
- Add comments for complex logic
- Test thoroughly before submitting
- Update documentation as needed

## 🐛 Known Issues & Limitations

- Complex functions may have rendering limitations
- Very large integral bounds may slow calculations
- Some special functions require specific syntax
- Quiz validation is simplified (can be enhanced)

## 🔮 Future Enhancements

- [ ] 3D function plotting
- [ ] Multiple functions on same graph
- [ ] Partial derivatives for multivariable calculus
- [ ] Export graphs as images
- [ ] User authentication and profiles
- [ ] More comprehensive quiz database
- [ ] LaTeX rendering for math notation
- [ ] Mobile app version
- [ ] Collaborative learning features
- [ ] Video tutorials integration

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👏 Acknowledgments

- Built with ❤️ for calculus learners
- Inspired by the need for visual learning tools
- Thanks to the open-source community
- Chart.js for beautiful visualizations
- Math.js for powerful calculations

## 📞 Support

For questions, issues, or suggestions:
- Open an issue on GitHub
- Check [SETUP.md](SETUP.md) for troubleshooting
- Review API documentation above

---

**Made with 💙 for students learning calculus**

Happy Learning! 📊📐🎯
#   C a l s V i s u a l i z e  
 