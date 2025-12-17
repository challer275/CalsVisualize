# 🚀 CalcVisualize - Quick Start Deployment

**Time Required:** 30-45 minutes  
**Difficulty:** Beginner-Friendly

---

## Prerequisites (5 minutes)

Create free accounts on:
1. [MongoDB Atlas](https://mongodb.com/cloud/atlas) - Database
2. [Heroku](https://heroku.com) - Backend hosting
3. [Vercel](https://vercel.com) - Frontend hosting
4. [GitHub](https://github.com) - Code repository

Install:
- [Git](https://git-scm.com/)
- [Heroku CLI](https://devcenter.heroku.com/articles/heroku-cli)
- [Node.js 16+](https://nodejs.org/)

---

## Step 1: Database Setup (10 minutes)

### MongoDB Atlas

1. **Create Cluster**
   - Login to MongoDB Atlas
   - Click "Build a Database" → Choose "Free Shared"
   - Select AWS, closest region
   - Click "Create"

2. **Create User**
   - Go to "Database Access"
   - Add Database User (save username/password!)
   - Privileges: "Read and write to any database"

3. **Allow Access**
   - Go to "Network Access"
   - Add IP Address: `0.0.0.0/0` (Allow from anywhere)

4. **Get Connection String**
   - Go to "Database" → Click "Connect"
   - Choose "Connect your application"
   - Copy string, replace `<username>` and `<password>`
   - Add `/calcvisualize` before the `?`
   - Save this string!

Example:
```
mongodb+srv://myuser:mypass@cluster0.xxxxx.mongodb.net/calcvisualize?retryWrites=true&w=majority
```

---

## Step 2: Backend Deployment (10 minutes)

### Heroku

1. **Login**
   ```bash
   heroku login
   ```

2. **Navigate to Backend**
   ```bash
   cd d:\xampp\htdocs\CalcVisualize\backend
   ```

3. **Create App**
   ```bash
   heroku create calcvisualize-api
   ```
   (Change name if taken)

4. **Set Environment Variables**
   ```bash
   heroku config:set MONGODB_URI="your_mongodb_connection_string"
   heroku config:set NODE_ENV=production
   ```

5. **Deploy**
   ```bash
   git init
   git add .
   git commit -m "Deploy backend"
   heroku git:remote -a calcvisualize-api
   git push heroku main
   ```

6. **Verify**
   ```bash
   heroku open
   heroku logs --tail
   ```

**✅ Save your backend URL:** `https://calcvisualize-api.herokuapp.com`

---

## Step 3: Frontend Deployment (10 minutes)

### Vercel

1. **Push to GitHub**
   ```bash
   cd d:\xampp\htdocs\CalcVisualize\frontend
   git init
   git add .
   git commit -m "Deploy frontend"
   ```
   
   Create repo on GitHub, then:
   ```bash
   git remote add origin https://github.com/yourusername/calcvisualize.git
   git push -u origin main
   ```

2. **Import to Vercel**
   - Go to [Vercel Dashboard](https://vercel.com/dashboard)
   - Click "Add New" → "Project"
   - Import your GitHub repository
   - Framework: "Create React App"
   - Build Command: `npm run build`
   - Output Directory: `build`

3. **Add Environment Variable**
   - In project settings
   - Add: `REACT_APP_API_URL`
   - Value: `https://calcvisualize-api.herokuapp.com/api`
   - ⚠️ Don't forget `/api` at the end!

4. **Deploy**
   - Click "Deploy"
   - Wait 2-3 minutes

**✅ Your app is live!** `https://your-project.vercel.app`

---

## Step 4: Configure CORS (5 minutes)

1. **Update Backend**
   
   Edit `backend/server.js`, find CORS section:
   ```javascript
   const corsOptions = {
     origin: [
       'http://localhost:3000',
       'https://your-project.vercel.app'  // Add your Vercel URL
     ],
     credentials: true
   };
   ```

2. **Redeploy Backend**
   ```bash
   cd d:\xampp\htdocs\CalcVisualize\backend
   git add .
   git commit -m "Update CORS"
   git push heroku main
   ```

---

## Step 5: Test Everything (5 minutes)

Visit your Vercel URL and test:

- ✅ Homepage loads
- ✅ Lessons page displays
- ✅ Function Plotter works
- ✅ Derivative Visualizer interactive
- ✅ Integral Calculator works
- ✅ Quiz loads questions
- ✅ No errors in browser console (F12)

---

## Troubleshooting

### ❌ CORS Error
**Problem:** `Access blocked by CORS policy`  
**Fix:** Add Vercel URL to backend CORS, redeploy

### ❌ API 404 Errors
**Problem:** API calls return 404  
**Fix:** Ensure `REACT_APP_API_URL` ends with `/api`

### ❌ MongoDB Connection Error
**Problem:** Backend can't connect to database  
**Fix:** 
1. Check MongoDB Atlas → Network Access allows 0.0.0.0/0
2. Verify connection string username/password
3. Check Heroku config vars are set correctly

### ❌ Build Fails
**Problem:** Deployment fails  
**Fix:**
```bash
# Clear and reinstall
rm -rf node_modules package-lock.json
npm install
```

---

## Your Deployment URLs

**Write your URLs here:**

```
Frontend:  https://________________________________
Backend:   https://________________________________
Database:  cluster0._______.mongodb.net
```

---

## Next Steps

🎉 **Congratulations! Your app is deployed!**

### Share Your App
- Send URL to users
- Test on different devices
- Gather feedback

### Monitor
- Check Heroku logs regularly: `heroku logs --tail`
- Watch for errors in Vercel dashboard

### Update
- Push to GitHub → Vercel auto-deploys
- Push to Heroku: `git push heroku main`

### Optional Improvements
- Add custom domain
- Enable analytics
- Implement user accounts
- Add more features!

---

## Quick Commands

```bash
# View backend logs
heroku logs --tail -a calcvisualize-api

# Restart backend
heroku restart -a calcvisualize-api

# Update and deploy
git add .
git commit -m "Update message"
git push origin main     # Updates GitHub (Vercel auto-deploys)
git push heroku main     # Deploy backend to Heroku
```

---

## Support

Need help?
- 📖 Detailed guide: [DEPLOYMENT.md](DEPLOYMENT.md)
- ✅ Checklist: [DEPLOYMENT_CHECKLIST.md](DEPLOYMENT_CHECKLIST.md)
- 🌐 Heroku Docs: https://devcenter.heroku.com/
- 🌐 Vercel Docs: https://vercel.com/docs
- 🌐 MongoDB Docs: https://docs.atlas.mongodb.com/

---

**Total Time:** ~30-45 minutes  
**Status:** ✅ DEPLOYED  
**Date:** _______________
