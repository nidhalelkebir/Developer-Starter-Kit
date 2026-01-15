#!/bin/bash

# =================================
# Developer Starter Kit Setup Script
# =================================

echo "🚀 Setting up Developer Starter Kit..."
echo ""

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js first."
    exit 1
fi

echo "✓ Node.js version: $(node --version)"
echo ""

# Install frontend dependencies
echo "📦 Installing frontend dependencies..."
cd frontend
npm install
cd ..
echo "✓ Frontend dependencies installed"
echo ""

# Install backend dependencies
echo "📦 Installing backend dependencies..."
cd backend
npm install
cd ..
echo "✓ Backend dependencies installed"
echo ""

# Create .env file if it doesn't exist
if [ ! -f .env ]; then
    echo "📝 Creating .env file from template..."
    cp .env.example .env
    echo "✓ .env file created. Please update with your actual values."
else
    echo "⚠️  .env file already exists. Skipping..."
fi
echo ""

# Create necessary directories
echo "📁 Creating necessary directories..."
mkdir -p logs
mkdir -p uploads
mkdir -p backend/tests
mkdir -p frontend/src/components
mkdir -p frontend/src/pages
echo "✓ Directories created"
echo ""

# Initialize git hooks (if using husky)
if [ -f "package.json" ]; then
    echo "🔧 Setting up git hooks..."
    npm install
    echo "✓ Git hooks configured"
fi
echo ""

echo "✅ Setup complete!"
echo ""
echo "Next steps:"
echo "1. Update .env file with your configuration"
echo "2. Start frontend: cd frontend && npm start"
echo "3. Start backend: cd backend && npm run dev"
echo ""
echo "📚 For more information, see README.md"
echo ""
echo "Happy coding! 🎉"
