# 🚀 Quick Deployment Checklist

Use this checklist to deploy CalcVisualize step-by-step.

## Pre-Deployment Checklist

### Local Setup
- [ ] Application runs successfully locally
- [ ] All features tested and working
- [ ] No console errors in browser
- [ ] Backend API endpoints responding
- [ ] Code committed to Git

### Accounts Setup
- [ ] GitHub account created
- [ ] MongoDB Atlas account created
- [ ] Heroku or Render account created
- [ ] Vercel or Netlify account created

---

## Database Setup (MongoDB Atlas)

- [ ] Cluster created (Free tier)
- [ ] Database user created with strong password
- [ ] Network access configured (0.0.0.0/0 for testing)
- [ ] Connection string obtained and saved
- [ ] Connection string tested locally

**Connection String Format:**
```
mongodb+srv://username:password@cluster.mongodb.net/calcvisualize?retryWrites=true&w=majority
```

---

## Backend Deployment

### Heroku Path

- [ ] Heroku CLI installed
- [ ] Logged into Heroku (`heroku login`)
- [ ] Created Heroku app (`heroku create app-name`)
- [ ] Set MONGODB_URI config var
- [ ] Set NODE_ENV=production config var
- [ ] Verified Procfile exists in backend folder
- [ ] Pushed code to Heroku (`git push heroku main`)
- [ ] Checked logs (`heroku logs --tail`)
- [ ] Backend URL noted: `https://__________.herokuapp.com`

### Render Path (Alternative)

- [ ] Code pushed to GitHub
- [ ] New Web Service created on Render
- [ ] Repository connected
- [ ] Build command set: `npm install`
- [ ] Start command set: `node server.js`
- [ ] Environment variables added (MONGODB_URI, NODE_ENV)
- [ ] Deployment successful
- [ ] Backend URL noted: `https://__________.onrender.com`

---

## Frontend Deployment

### Vercel Path

- [ ] Code pushed to GitHub
- [ ] Vercel account connected to GitHub
- [ ] Project imported to Vercel
- [ ] Build settings configured:
  - [ ] Build Command: `npm run build`
  - [ ] Output Directory: `build`
- [ ] Environment variable added:
  - [ ] REACT_APP_API_URL = `https://your-backend.herokuapp.com/api`
- [ ] Deployment successful
- [ ] Frontend URL noted: `https://__________.vercel.app`

### Netlify Path (Alternative)

- [ ] Code pushed to GitHub (or build folder ready)
- [ ] Site created on Netlify
- [ ] Repository connected (or build folder uploaded)
- [ ] Build settings configured
- [ ] Environment variable added (REACT_APP_API_URL)
- [ ] Deployment successful
- [ ] Frontend URL noted: `https://__________.netlify.app`

---

## Post-Deployment Configuration

### Backend CORS Update
- [ ] Updated `server.js` CORS to include frontend URL
- [ ] Code committed and pushed
- [ ] Backend redeployed

Example CORS config:
```javascript
const corsOptions = {
  origin: [
    'http://localhost:3000',
    'https://your-app.vercel.app'
  ]
};
```

---

## Testing Checklist

Visit your deployed frontend and test each feature:

### Pages
- [ ] Homepage loads correctly
- [ ] Lessons page displays all topics
- [ ] About page shows information
- [ ] Navigation works between all pages

### Interactive Tools
- [ ] Function Plotter: Can input and plot functions
- [ ] Derivative Visualizer: Slider works, tangent line displays
- [ ] Integral Visualizer: Bounds adjustable, area calculated
- [ ] Quiz: Questions load, answers checked, score updates

### API Connectivity
- [ ] No CORS errors in console
- [ ] API calls successful (check Network tab)
- [ ] Data loads from backend
- [ ] No 404 or 500 errors

### Performance
- [ ] Pages load in < 3 seconds
- [ ] No JavaScript errors in console
- [ ] Responsive on mobile devices
- [ ] Works in Chrome, Firefox, Safari, Edge

---

## Troubleshooting Quick Fixes

### Issue: CORS Error
**Fix:**
1. Add frontend URL to backend CORS config
2. Ensure URL includes protocol (https://)
3. Redeploy backend

### Issue: API 404 Errors
**Fix:**
1. Check REACT_APP_API_URL ends with `/api`
2. Verify backend URL is correct
3. Rebuild frontend

### Issue: Environment Variables Not Working
**Fix:**
1. Ensure vars start with `REACT_APP_`
2. Redeploy after adding vars
3. Clear build cache

### Issue: MongoDB Connection Failed
**Fix:**
1. Check connection string format
2. Verify username/password correct
3. Ensure IP whitelist includes 0.0.0.0/0

---

## Production URLs

Document your deployment URLs here:

```
Frontend:     https://____________________________
Backend:      https://____________________________
Database:     cluster0.______.mongodb.net
GitHub Repo:  https://github.com/______/________
```

---

## Security Final Check

- [ ] No `.env` files in GitHub
- [ ] `.gitignore` includes `.env`
- [ ] MongoDB password is strong (16+ chars)
- [ ] CORS not set to `*` (wildcard)
- [ ] HTTPS enabled (automatic)
- [ ] No sensitive data in console logs

---

## Monitoring & Maintenance

### Daily (First Week)
- [ ] Check error logs
- [ ] Monitor API response times
- [ ] Verify database connectivity

### Weekly
- [ ] Review application analytics
- [ ] Check for security updates
- [ ] Backup database (export data)

### Monthly
- [ ] Update dependencies (`npm update`)
- [ ] Review and optimize database
- [ ] Check hosting usage/costs

---

## Useful Commands Reference

### Backend (Heroku)
```bash
heroku logs --tail -a app-name          # View logs
heroku restart -a app-name              # Restart
heroku config -a app-name               # View config
heroku open -a app-name                 # Open in browser
```

### Deployment
```bash
git add .
git commit -m "message"
git push origin main                    # Updates GitHub (auto-deploys)
git push heroku main                    # Deploy to Heroku
```

### Frontend Rebuild
```bash
# On Vercel/Netlify dashboard:
# Go to Deployments → Click "..." → Redeploy
```

---

## Completed? 🎉

Once all checkboxes are checked:

✅ **Your CalcVisualize application is LIVE!**

Share your app:
- Share frontend URL with users
- Test with different users/devices
- Gather feedback for improvements
- Monitor for any issues

**Need help?** Refer to [DEPLOYMENT.md](DEPLOYMENT.md) for detailed instructions.

---

## Quick Support Links

- **Heroku**: https://help.heroku.com/
- **Vercel**: https://vercel.com/support
- **MongoDB Atlas**: https://support.mongodb.com/
- **React**: https://react.dev/

---

**Last Updated:** December 2025
