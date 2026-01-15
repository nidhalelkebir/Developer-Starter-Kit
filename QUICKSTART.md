# 🎯 Quick Start Guide

Get up and running with the Developer Starter Kit in minutes!

## 📋 Prerequisites

Before you begin, ensure you have:

- ✅ **Node.js** (v16 or higher) - [Download](https://nodejs.org/)
- ✅ **npm** or **yarn** - Comes with Node.js
- ✅ **Git** - [Download](https://git-scm.com/)
- ✅ **Code Editor** - VS Code recommended

## 🚀 3-Step Setup

### Step 1: Clone or Use as Template

```bash
# Clone this repository
git clone https://github.com/yourusername/Dev-starter-kit.git
cd Dev-starter-kit

# Or download and extract the ZIP file
```

### Step 2: Run Setup Script

#### On Windows (PowerShell)
```powershell
.\scripts\setup.ps1
```

#### On macOS/Linux
```bash
chmod +x scripts/setup.sh
./scripts/setup.sh
```

#### Manual Setup (if scripts don't work)
```bash
# Install frontend dependencies
cd frontend
npm install
cd ..

# Install backend dependencies
cd backend
npm install
cd ..

# Copy environment template
cp .env.example .env
```

### Step 3: Configure & Start

1. **Edit `.env` file** with your configuration
2. **Start the development servers:**

```bash
# Terminal 1 - Frontend (React)
cd frontend
npm start
# Frontend runs on http://localhost:3000

# Terminal 2 - Backend (Node.js)
cd backend
npm run dev
# Backend runs on http://localhost:5000
```

## 🎉 You're Ready!

Visit `http://localhost:3000` to see your app!

---

## 📚 What's Included?

### ✨ Main Features

- 📁 **Organized Project Structure** - Clear separation of concerns
- 🔒 **Security Best Practices** - Built-in security from day one
- 📝 **Git Commit Conventions** - Professional commit standards
- 🛡️ **Security Checklist** - Comprehensive security guide
- 📖 **Complete Documentation** - Everything you need to know
- 🚀 **Deployment Ready** - Deploy to multiple platforms

### 🎁 Bonus Starters

Choose the stack that fits your project:

1. **React Starter** - Full React app with routing and hooks
2. **Node.js Starter** - Express API with MongoDB and JWT auth
3. **Firebase Starter** - Firebase + React with Auth and Firestore

---

## 🗂️ Project Structure

```
Dev-starter-kit/
├── frontend/              # React application
├── backend/               # Node.js/Express API
├── docs/                  # Documentation
│   ├── API.md            # API reference
│   ├── ARCHITECTURE.md   # System architecture
│   └── DEPLOYMENT.md     # Deployment guide
├── scripts/               # Utility scripts
├── starters/              # Bonus starter templates
│   ├── react-starter/
│   ├── node-starter/
│   └── firebase-starter/
├── .env.example          # Environment variables template
├── .gitignore            # Git ignore rules
├── COMMIT_CONVENTIONS.md # Git commit guide
├── SECURITY_CHECKLIST.md # Security best practices
├── CONTRIBUTING.md       # Contribution guidelines
└── README.md             # Main documentation
```

---

## 🛠️ Available Commands

### Frontend Commands

```bash
cd frontend

npm start              # Start development server
npm run build          # Build for production
npm test               # Run tests
npm run lint           # Check code quality
npm run format         # Format code
```

### Backend Commands

```bash
cd backend

npm run dev            # Start with auto-reload
npm start              # Start production server
npm test               # Run tests
npm run lint           # Check code quality
npm run format         # Format code
```

---

## 🌟 Using the Starters

Each starter is a complete, standalone project template.

### React Starter

```bash
cd starters/react-starter
npm install
npm start
```

Perfect for: SPAs, dashboards, web applications

### Node.js Starter

```bash
cd starters/node-starter
npm install
cp .env.example .env
npm run dev
```

Perfect for: REST APIs, microservices, backend services

### Firebase Starter

```bash
cd starters/firebase-starter
npm install
firebase login
firebase init
npm start
```

Perfect for: Real-time apps, mobile backends, serverless

---

## 📖 Next Steps

### For Beginners

1. ✅ Complete the setup above
2. 📚 Read [README.md](../README.md) for full documentation
3. 🔒 Review [SECURITY_CHECKLIST.md](../SECURITY_CHECKLIST.md)
4. 📝 Learn [COMMIT_CONVENTIONS.md](../COMMIT_CONVENTIONS.md)
5. 🎓 Explore the code and experiment!

### For Experienced Developers

1. ✅ Clone and setup
2. 📝 Review architecture in [docs/ARCHITECTURE.md](ARCHITECTURE.md)
3. 🔧 Customize to your needs
4. 🚀 Check [docs/DEPLOYMENT.md](DEPLOYMENT.md) for deployment
5. 🤝 Contribute back improvements!

---

## 🎨 Customization Tips

### Change Project Name

1. Update `package.json` in frontend and backend
2. Update README.md with your project details
3. Update environment variables
4. Update deployment configurations

### Add New Features

1. Follow the existing project structure
2. Add tests for new functionality
3. Update documentation
4. Follow commit conventions
5. Create pull request (if contributing back)

### Modify Styling

- Frontend uses CSS Modules by default
- Easy to switch to styled-components or Tailwind
- Global styles in `src/styles/`

---

## ❓ Common Issues

### Port Already in Use

```bash
# Kill process on port 3000 (frontend)
npx kill-port 3000

# Kill process on port 5000 (backend)
npx kill-port 5000
```

### Module Not Found

```bash
# Delete node_modules and reinstall
rm -rf node_modules package-lock.json
npm install
```

### Environment Variables Not Working

- Ensure `.env` file exists
- Restart development servers after changing .env
- Frontend vars must start with `REACT_APP_`

---

## 📞 Getting Help

- 📖 Check the documentation in `docs/`
- 🐛 [Open an issue](https://github.com/yourusername/Dev-starter-kit/issues)
- 💬 Join our community (Discord/Slack)
- 📧 Email: support@yourproject.com

---

## 🤝 Contributing

We welcome contributions! See [CONTRIBUTING.md](../CONTRIBUTING.md) for guidelines.

---

## 📄 License

MIT License - feel free to use for personal or commercial projects!

---

**Happy Coding! 🚀**

Start building amazing projects with this powerful starter kit!
