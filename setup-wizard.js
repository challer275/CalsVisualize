const fs = require('fs');
const path = require('path');
const { execSync } = require('child_process');
const readline = require('readline');

const rl = readline.createInterface({
  input: process.stdin,
  output: process.stdout
});

function question(query) {
  return new Promise(resolve => rl.question(query, resolve));
}

console.log('\n========================================');
console.log('   CalcVisualize Setup Wizard');
console.log('========================================\n');

async function checkNodeVersion() {
  try {
    const version = execSync('node --version').toString().trim();
    console.log(`✓ Node.js version: ${version}`);
    const majorVersion = parseInt(version.replace('v', '').split('.')[0]);
    if (majorVersion < 16) {
      console.log('⚠ Warning: Node.js 16 or higher is recommended');
      return false;
    }
    return true;
  } catch (error) {
    console.log('✗ Node.js not found. Please install Node.js from https://nodejs.org/');
    return false;
  }
}

async function setupEnvironment() {
  console.log('\n--- Environment Configuration ---\n');
  
  // Backend .env setup
  const backendEnvPath = path.join(__dirname, 'backend', '.env');
  const backendEnvExample = path.join(__dirname, 'backend', '.env.example');
  
  if (!fs.existsSync(backendEnvPath)) {
    console.log('Setting up backend environment...');
    
    const useAtlas = await question('Do you want to use MongoDB Atlas (cloud)? (Y/n): ');
    
    let mongoUri;
    if (useAtlas.toLowerCase() === 'n') {
      mongoUri = 'mongodb://localhost:27017/calcvisualize';
      console.log('✓ Using local MongoDB');
    } else {
      mongoUri = await question('Enter your MongoDB Atlas connection string: ');
      if (!mongoUri) {
        mongoUri = 'mongodb://localhost:27017/calcvisualize';
        console.log('✓ Using default local MongoDB');
      }
    }
    
    const port = await question('Backend port (default 5000): ') || '5000';
    
    const envContent = `PORT=${port}
MONGODB_URI=${mongoUri}
NODE_ENV=development
`;
    
    fs.writeFileSync(backendEnvPath, envContent);
    console.log('✓ Backend .env file created');
  } else {
    console.log('✓ Backend .env file already exists');
  }
  
  // Frontend .env setup
  const frontendEnvPath = path.join(__dirname, 'frontend', '.env');
  
  if (!fs.existsSync(frontendEnvPath)) {
    const backendEnv = fs.readFileSync(backendEnvPath, 'utf8');
    const portMatch = backendEnv.match(/PORT=(\d+)/);
    const backendPort = portMatch ? portMatch[1] : '5000';
    
    const frontendEnvContent = `REACT_APP_API_URL=http://localhost:${backendPort}/api
`;
    
    fs.writeFileSync(frontendEnvPath, frontendEnvContent);
    console.log('✓ Frontend .env file created');
  } else {
    console.log('✓ Frontend .env file already exists');
  }
}

async function installDependencies() {
  console.log('\n--- Installing Dependencies ---\n');
  
  try {
    console.log('Installing root dependencies...');
    execSync('npm install', { stdio: 'inherit', cwd: __dirname });
    
    console.log('\nInstalling backend dependencies...');
    execSync('npm install', { stdio: 'inherit', cwd: path.join(__dirname, 'backend') });
    
    console.log('\nInstalling frontend dependencies (this may take a while)...');
    execSync('npm install', { stdio: 'inherit', cwd: path.join(__dirname, 'frontend') });
    
    console.log('\n✓ All dependencies installed successfully!');
    return true;
  } catch (error) {
    console.log('\n✗ Error installing dependencies:', error.message);
    return false;
  }
}

async function createDesktopShortcuts() {
  console.log('\n--- Creating Launch Scripts ---\n');
  
  // Create enhanced start script
  const startScript = `@echo off
title CalcVisualize - Starting...
echo ========================================
echo    CalcVisualize Application
echo ========================================
echo.
echo Starting servers...
echo Backend: http://localhost:5000
echo Frontend: http://localhost:3000
echo.
echo Close this window to stop the servers
echo ========================================
cd /d "%~dp0"
npm start
pause
`;
  
  fs.writeFileSync(path.join(__dirname, 'CalcVisualize.bat'), startScript);
  console.log('✓ Created CalcVisualize.bat launcher');
  
  // Create quick start guide
  const quickStart = `# Quick Start Guide

## Starting CalcVisualize

**Double-click**: CalcVisualize.bat

Or run from command line:
\`\`\`
npm start
\`\`\`

## URLs

- Frontend: http://localhost:3000
- Backend API: http://localhost:5000

## Troubleshooting

If MongoDB connection fails:
1. Make sure MongoDB is running
2. Check backend/.env for correct MONGODB_URI
3. Consider using MongoDB Atlas (free cloud database)

If ports are in use:
1. Edit backend/.env and change PORT
2. Edit frontend/.env and update REACT_APP_API_URL

## Support

See GETTING_STARTED.md for detailed help.
`;
  
  fs.writeFileSync(path.join(__dirname, 'QUICK_START.txt'), quickStart);
  console.log('✓ Created QUICK_START.txt');
}

async function main() {
  try {
    const hasNode = await checkNodeVersion();
    if (!hasNode) {
      console.log('\nPlease install Node.js and run this setup again.');
      process.exit(1);
    }
    
    await setupEnvironment();
    
    const shouldInstall = await question('\nInstall all dependencies now? (Y/n): ');
    if (shouldInstall.toLowerCase() !== 'n') {
      const success = await installDependencies();
      if (!success) {
        console.log('\nSetup incomplete. Please fix errors and try again.');
        process.exit(1);
      }
    }
    
    await createDesktopShortcuts();
    
    console.log('\n========================================');
    console.log('   Setup Complete! 🎉');
    console.log('========================================\n');
    console.log('To start CalcVisualize:');
    console.log('  1. Double-click CalcVisualize.bat');
    console.log('  2. Or run: npm start');
    console.log('\nThe app will open at: http://localhost:3000\n');
    console.log('See QUICK_START.txt for more information.\n');
    
  } catch (error) {
    console.error('\n✗ Setup failed:', error.message);
    process.exit(1);
  } finally {
    rl.close();
  }
}

main();
