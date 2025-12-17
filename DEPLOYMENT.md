
# CalcVisualize - Web Hosting Deployment Guide 🚀

## Complete Guide to Deploy to Production Web Hosting

This guide covers deploying CalcVisualize to various web hosting platforms for public access.

## 📋 Quick Deployment Summary

**Total Time**: 30-45 minutes  
**Cost**: $0 (using free tiers)  
**Difficulty**: Beginner-friendly

### Deployment Stack:
- **Frontend**: Vercel or Netlify (recommended)
- **Backend**: Render, Railway, or Heroku
- **Database**: MongoDB Atlas (free M0 cluster)
- **Domain**: Optional custom domain

---

## Table of Contents
1. [Prerequisites](#prerequisites)
2. [Phase 1: Database Setup (MongoDB Atlas)](#phase-1-database-setup)
3. [Phase 2: Backend Deployment](#phase-2-backend-deployment)
4. [Phase 3: Frontend Deployment](#phase-3-frontend-deployment)
5. [Phase 4: Connect Everything](#phase-4-connect-everything)
6. [Optional: Custom Domain](#optional-custom-domain)
7. [Testing Your Deployment](#testing)
8. [Troubleshooting](#troubleshooting)

---

## Prerequisites

### Required Accounts (All Free):
- ✅ **GitHub** account - [Sign up](https://github.com/signup)
- ✅ **MongoDB Atlas** account - [Sign up](https://www.mongodb.com/cloud/atlas/register)
- ✅ **Vercel** or **Netlify** account - [Vercel](https://vercel.com/signup) | [Netlify](https://app.netlify.com/signup)
- ✅ **Render** or **Railway** account - [Render](https://render.com/) | [Railway](https://railway.app/)

### On Your Computer:
- ✅ Git installed - [Download](https://git-scm.com/)
- ✅ Node.js 16+ installed - [Download](https://nodejs.org/)
- ✅ CalcVisualize code ready

### Estimated Costs:
- **Free Tier**: Completely free (with limitations)
- **Paid Tier**: ~$7-15/month (better performance)

---

## Phase 1: Database Setup (MongoDB Atlas)

### Step 1: Create MongoDB Atlas Account

1. Go to [MongoDB Atlas](https://www.mongodb.com/cloud/atlas/register)
2. Sign up with email or Google account
3. Verify your email address
4. Login to your dashboard

### Step 2: Create a Free Cluster

1. Click **"Build a Database"** or **"Create"**
2. Select **"Shared"** plan (FREE - M0)
3. Configure cluster:
   ```
   Provider: AWS (recommended)
   Region: Choose closest to your target users
           (e.g., us-east-1 for North America)
   Cluster Name: CalcVisualize (or any name)
   ```
4. Click **"Create Cluster"**
5. Wait 3-5 minutes for provisioning

### Step 3: Configure Database Access

1. Click **"Database Access"** in left sidebar
2. Click **"+ ADD NEW DATABASE USER"**
3. Set up user:
   ```
   Authentication Method: Password
   Username: calcvisualize-admin
   Password: Click "Autogenerate Secure Password" 
             (SAVE THIS PASSWORD!)
   Database User Privileges: Read and write to any database
   ```
4. Click **"Add User"**

---

## Database Setup (MongoDB Atlas)

### Step 1: Create MongoDB Atlas Account

1. Go to [MongoDB Atlas](https://www.mongodb.com/cloud/atlas)
2. Click **"Try Free"** or **"Sign Up"**
3. Complete registration with email or Google account

### Step 2: Create a Cluster

1. After login, click **"Build a Database"**
2. Select **"Shared"** (free tier)
3. Choose cloud provider:
   - **Provider**: AWS (recommended)
   - **Region**: Choose closest to your users
4. Click **"Create Cluster"**
5. Wait 3-5 minutes for cluster creation

### Step 3: Configure Database Access

1. Click **"Database Access"** in left sidebar
2. Click **"Add New Database User"**
3. Authentication Method: **Password**
4. Create username and strong password (save these!)
5. Database User Privileges: **"Read and write to any database"**
6. Click **"Add User"**

### Step 4: Configure Network Access

1. Click **"Network Access"** in left sidebar
2. Click **"Add IP Address"**
3. For development/testing: Click **"Allow Access from Anywhere"** (0.0.0.0/0)
4. For production: Add your server's specific IP
5. Click **"Confirm"**

### Step 5: Get Connection String

1. Go back to **"Database"** section
2. Click **"Connect"** on your cluster
3. Select **"Connect your application"**
4. Copy the connection string (looks like):
   ```
   mongodb+srv://<username>:<password>@cluster0.xxxxx.mongodb.net/?retryWrites=true&w=majority
   ```
5. Replace `<username>` and `<password>` with your credentials
6. Add database name before the `?`: `/calcvisualize?retryWrites=true&w=majority`
7. **Save this connection string** - you'll need it for backend deployment

---

## Backend Deployment

Choose one: Heroku (easier) or Render (free tier available)

### Option A: Heroku Deployment

#### Step 1: Setup Heroku Account

1. Go to [Heroku](https://heroku.com)
2. Sign up for free account
3. Verify your email

#### Step 2: Install Heroku CLI

**Windows:**
```powershell
# Download installer from https://devcenter.heroku.com/articles/heroku-cli
# Or use Chocolatey:
choco install heroku-cli
```

**Mac/Linux:**
```bash
curl https://cli-assets.heroku.com/install.sh | sh
```

#### Step 3: Login to Heroku

```bash
heroku login
```
(Opens browser for authentication)

#### Step 4: Prepare Backend for Deployment

1. Navigate to backend directory:
   ```bash
   cd d:\xampp\htdocs\CalcVisualize\backend
   ```

2. Ensure `Procfile` exists with:
   ```
   web: node server.js
   ```

3. Check `package.json` has start script:
   ```json
   "scripts": {
     "start": "node server.js",
     "dev": "nodemon server.js"
   }
   ```

#### Step 5: Create Heroku App

```bash
heroku create calcvisualize-api
```
(Use a unique name if this is taken)

#### Step 6: Set Environment Variables

```bash
# Set MongoDB connection string
heroku config:set MONGODB_URI="your_mongodb_atlas_connection_string_here"

# Set Node environment
heroku config:set NODE_ENV=production

# Set port (Heroku provides this automatically, but good to set)
heroku config:set PORT=5000
```

Verify variables:
```bash
heroku config
```

#### Step 7: Initialize Git and Deploy

```bash
# Initialize git if not already done
git init

# Add Heroku remote
heroku git:remote -a calcvisualize-api

# Add all files
git add .

# Commit
git commit -m "Deploy backend to Heroku"

# Push to Heroku
git push heroku main
```

(If your branch is `master`, use `git push heroku master`)

#### Step 8: Verify Deployment

```bash
# Open app in browser
heroku open

# Check logs
heroku logs --tail

# Test API endpoint
curl https://calcvisualize-api.herokuapp.com/api/health
```

**Save your backend URL**: `https://calcvisualize-api.herokuapp.com`

---

### Option B: Render Deployment

#### Step 1: Setup Render Account

1. Go to [Render](https://render.com)
2. Sign up with GitHub (recommended)

#### Step 2: Push Code to GitHub

1. Create new repository on GitHub
2. Push your backend code:
   ```bash
   cd d:\xampp\htdocs\CalcVisualize\backend
   git init
   git add .
   git commit -m "Initial backend commit"
   git remote add origin https://github.com/yourusername/calcvisualize-backend.git
   git push -u origin main
   ```

#### Step 3: Create Web Service on Render

1. Go to Render Dashboard
2. Click **"New +"** → **"Web Service"**
3. Connect your GitHub repository
4. Configure:
   - **Name**: `calcvisualize-api`
   - **Environment**: `Node`
   - **Build Command**: `npm install`
   - **Start Command**: `node server.js`
   - **Plan**: Free

#### Step 4: Add Environment Variables

In Render dashboard:
1. Go to **"Environment"** tab
2. Add variables:
   - `MONGODB_URI`: Your MongoDB Atlas connection string
   - `NODE_ENV`: `production`
   - `PORT`: `5000`
3. Click **"Save Changes"**

#### Step 5: Deploy

1. Click **"Manual Deploy"** → **"Deploy latest commit"**
2. Wait for build to complete (5-10 minutes)
3. Once live, you'll get a URL like: `https://calcvisualize-api.onrender.com`

**Save your backend URL**

---

## Frontend Deployment

Choose one: Vercel (recommended) or Netlify

### Option A: Vercel Deployment

#### Step 1: Prepare Frontend

1. Update frontend `.env`:
   ```bash
   cd d:\xampp\htdocs\CalcVisualize\frontend
   ```

2. Create/update `.env.production`:
   ```env
   REACT_APP_API_URL=https://your-backend-url.herokuapp.com/api
   ```

#### Step 2: Push Frontend to GitHub

```bash
git init
git add .
git commit -m "Initial frontend commit"
git remote add origin https://github.com/yourusername/calcvisualize-frontend.git
git push -u origin main
```

#### Step 3: Deploy to Vercel

1. Go to [Vercel](https://vercel.com)
2. Sign up/login with GitHub
3. Click **"Add New"** → **"Project"**
4. Import your frontend repository
5. Configure:
   - **Framework Preset**: Create React App
   - **Root Directory**: `./` (or leave empty)
   - **Build Command**: `npm run build`
   - **Output Directory**: `build`
   - **Install Command**: `npm install`

6. Add Environment Variable:
   - Key: `REACT_APP_API_URL`
   - Value: `https://your-backend-url.herokuapp.com/api`

7. Click **"Deploy"**

8. Wait 2-5 minutes for deployment

9. Your app will be live at: `https://your-project.vercel.app`

#### Step 4: Custom Domain (Optional)

1. Go to project settings → **Domains**
2. Add your custom domain
3. Follow DNS configuration instructions

---

### Option B: Netlify Deployment

#### Step 1: Build Frontend Locally (Optional)

```bash
cd d:\xampp\htdocs\CalcVisualize\frontend
npm run build
```

#### Step 2: Deploy to Netlify

**Method 1: Drag and Drop**
1. Go to [Netlify](https://netlify.com)
2. Sign up/login
3. Drag and drop the `build` folder to deploy

**Method 2: GitHub Integration (Recommended)**
1. Push code to GitHub (if not already done)
2. Go to Netlify dashboard
3. Click **"Add new site"** → **"Import an existing project"**
4. Connect to GitHub
5. Select your frontend repository
6. Configure:
   - **Build command**: `npm run build`
   - **Publish directory**: `build`
   - **Environment variables**:
     - `REACT_APP_API_URL`: Your backend URL with `/api`

7. Click **"Deploy site"**

#### Step 3: Configure Environment

1. Go to **Site settings** → **Environment variables**
2. Add: `REACT_APP_API_URL` = `https://your-backend-url.herokuapp.com/api`
3. Redeploy if needed

---

## Post-Deployment Configuration

### Step 1: Update CORS Settings

Update `backend/server.js` to allow your frontend domain:

```javascript
const cors = require('cors');

const corsOptions = {
  origin: [
    'http://localhost:3000',
    'https://your-frontend.vercel.app',
    'https://your-frontend.netlify.app'
  ],
  credentials: true
};

app.use(cors(corsOptions));
```

**Redeploy backend after this change.**

### Step 2: Test All Features

Visit your deployed frontend and test:

1. **Homepage** - Loads correctly ✓
2. **Lessons Page** - All content displays ✓
3. **Function Plotter** - Can plot functions ✓
4. **Derivative Visualizer** - Interactive slider works ✓
5. **Integral Visualizer** - Area calculation works ✓
6. **Quiz** - Questions load and scoring works ✓
7. **About Page** - Displays correctly ✓

### Step 3: Monitor Performance

**Backend Monitoring:**
```bash
# Heroku logs
heroku logs --tail -a calcvisualize-api

# Or check dashboard logs on Render
```

**Frontend Monitoring:**
- Check Vercel/Netlify analytics
- Monitor browser console for errors
- Test on different devices/browsers

### Step 4: SSL Certificates

✅ **Automatic with Vercel/Netlify/Heroku** - SSL is enabled by default!

Your sites will use HTTPS automatically.

---

## Quick Reference

### Environment Variables Summary

**Backend (.env or Heroku/Render config):**
```env
PORT=5000
MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/calcvisualize?retryWrites=true&w=majority
NODE_ENV=production
```

**Frontend (.env.production or Vercel/Netlify config):**
```env
REACT_APP_API_URL=https://your-backend-url.herokuapp.com/api
```

### Useful Commands

**Heroku:**
```bash
heroku logs --tail -a calcvisualize-api     # View logs
heroku restart -a calcvisualize-api         # Restart app
heroku config -a calcvisualize-api          # View config
heroku open -a calcvisualize-api            # Open in browser
```

**Git Deployment:**
```bash
git add .
git commit -m "Update message"
git push heroku main                        # Deploy to Heroku
git push origin main                        # Update GitHub (auto-deploys to Vercel/Netlify)
```

---

## Troubleshooting

### Backend Issues

**Problem: App crashes on startup**
```bash
# Check logs
heroku logs --tail -a calcvisualize-api

# Common causes:
# - Missing environment variables
# - MongoDB connection string incorrect
# - Port configuration issue
```

**Solution:**
1. Verify `MONGODB_URI` is set correctly
2. Check MongoDB Atlas network access allows Heroku IPs
3. Ensure `server.js` uses `process.env.PORT`

**Problem: Cannot connect to MongoDB**
```
Error: MongoNetworkError
```

**Solution:**
1. Check MongoDB Atlas → Network Access → Allow 0.0.0.0/0
2. Verify username/password in connection string
3. Ensure database name is in connection string

### Frontend Issues

**Problem: API calls fail (CORS errors)**
```
Access to fetch at 'https://...' has been blocked by CORS policy
```

**Solution:**
1. Add frontend URL to backend CORS configuration
2. Ensure `REACT_APP_API_URL` includes `/api` at the end
3. Redeploy backend after CORS changes

**Problem: Environment variables not working**
```
REACT_APP_API_URL is undefined
```

**Solution:**
1. Environment variables must start with `REACT_APP_`
2. Rebuild frontend after changing env variables
3. On Vercel/Netlify: Redeploy after adding env vars

**Problem: Build fails**
```
npm ERR! Failed at the build script
```

**Solution:**
1. Check for syntax errors in code
2. Verify all dependencies in `package.json`
3. Ensure Node version compatibility (use Node 16+)
4. Clear cache and reinstall:
   ```bash
   rm -rf node_modules package-lock.json
   npm install
   ```

### Database Issues

**Problem: Data not persisting**

**Solution:**
1. Check MongoDB Atlas cluster is running
2. Verify user has write permissions
3. Check backend logs for connection errors

**Problem: Slow response times**

**Solution:**
1. Ensure MongoDB cluster is in nearest region
2. Check for missing database indexes
3. Consider upgrading MongoDB tier if needed

---

## Continuous Deployment

### Auto-deploy on Git Push

**Vercel/Netlify (Frontend):**
- Automatically deploys when you push to GitHub
- Every commit to `main` branch triggers deployment

**Heroku (Backend):**
Option 1: Manual push
```bash
git push heroku main
```

Option 2: Connect to GitHub
1. Heroku Dashboard → App → Deploy tab
2. Connect to GitHub repository
3. Enable automatic deploys from `main` branch

---

## Security Checklist

Before going live:

- ✅ MongoDB user has strong password
- ✅ Environment variables are not in source code
- ✅ `.env` files are in `.gitignore`
- ✅ CORS is restricted to specific domains (not `*`)
- ✅ MongoDB Atlas network access is restricted (or using 0.0.0.0/0 temporarily)
- ✅ API rate limiting is implemented (optional but recommended)
- ✅ HTTPS is enabled (automatic)
- ✅ Sensitive data is not logged

---

## Production URLs Template

After deployment, document your URLs:

```
Frontend (Vercel): https://calcvisualize.vercel.app
Backend (Heroku):  https://calcvisualize-api.herokuapp.com
MongoDB Atlas:     cluster0.xxxxx.mongodb.net
Database Name:     calcvisualize

Admin Panel:       https://calcvisualize-api.herokuapp.com/admin (if implemented)
API Health Check:  https://calcvisualize-api.herokuapp.com/api/health
```

---

## Need Help?

- **Heroku**: https://devcenter.heroku.com/
- **Vercel**: https://vercel.com/docs
- **Netlify**: https://docs.netlify.com/
- **MongoDB Atlas**: https://docs.atlas.mongodb.com/
- **Render**: https://render.com/docs

---

## Next Steps

After successful deployment:

1. ✅ Test all features thoroughly
2. ✅ Share link with users/testers
3. ✅ Monitor error logs regularly
4. ✅ Set up custom domain (optional)
5. ✅ Implement analytics (Google Analytics, etc.)
6. ✅ Add monitoring/alerting (optional)
7. ✅ Create backup strategy for database

**Congratulations! Your CalcVisualize app is now live! 🎉**
