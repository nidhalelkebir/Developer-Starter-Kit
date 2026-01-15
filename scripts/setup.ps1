# Developer Starter Kit - Setup Script (PowerShell)
# Run with: .\setup.ps1

Write-Host "🚀 Setting up Developer Starter Kit..." -ForegroundColor Cyan
Write-Host ""

# Check if Node.js is installed
try {
    $nodeVersion = node --version
    Write-Host "✓ Node.js version: $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Node.js is not installed. Please install Node.js first." -ForegroundColor Red
    exit 1
}
Write-Host ""

# Install frontend dependencies
Write-Host "📦 Installing frontend dependencies..." -ForegroundColor Yellow
Set-Location frontend
npm install
Set-Location ..
Write-Host "✓ Frontend dependencies installed" -ForegroundColor Green
Write-Host ""

# Install backend dependencies
Write-Host "📦 Installing backend dependencies..." -ForegroundColor Yellow
Set-Location backend
npm install
Set-Location ..
Write-Host "✓ Backend dependencies installed" -ForegroundColor Green
Write-Host ""

# Create .env file if it doesn't exist
if (-Not (Test-Path .env)) {
    Write-Host "📝 Creating .env file from template..." -ForegroundColor Yellow
    Copy-Item .env.example .env
    Write-Host "✓ .env file created. Please update with your actual values." -ForegroundColor Green
} else {
    Write-Host "⚠️  .env file already exists. Skipping..." -ForegroundColor Yellow
}
Write-Host ""

# Create necessary directories
Write-Host "📁 Creating necessary directories..." -ForegroundColor Yellow
New-Item -ItemType Directory -Force -Path logs | Out-Null
New-Item -ItemType Directory -Force -Path uploads | Out-Null
New-Item -ItemType Directory -Force -Path backend\tests | Out-Null
New-Item -ItemType Directory -Force -Path frontend\src\components | Out-Null
New-Item -ItemType Directory -Force -Path frontend\src\pages | Out-Null
Write-Host "✓ Directories created" -ForegroundColor Green
Write-Host ""

Write-Host "✅ Setup complete!" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "1. Update .env file with your configuration"
Write-Host "2. Start frontend: cd frontend && npm start"
Write-Host "3. Start backend: cd backend && npm run dev"
Write-Host ""
Write-Host "📚 For more information, see README.md"
Write-Host ""
Write-Host "Happy coding! 🎉" -ForegroundColor Magenta
