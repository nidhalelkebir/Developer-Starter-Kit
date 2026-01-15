# 🟢 Node.js Starter Kit

![Node.js](https://img.shields.io/badge/Node.js-18+-green.svg)
![Express](https://img.shields.io/badge/Express-4.18-lightgrey.svg)
![License](https://img.shields.io/badge/license-MIT-blue.svg)

A production-ready Node.js/Express API starter template with authentication, security, testing, and best practices.

## ✨ Features

- 🚀 **Express.js** - Fast, minimalist web framework
- 🔐 **JWT Authentication** - Secure token-based auth
- 🗄️ **MongoDB/Mongoose** - Database integration
- ✅ **Joi Validation** - Request validation
- 🛡️ **Security** - Helmet, CORS, Rate Limiting
- 🧪 **Testing** - Jest & Supertest
- 📝 **Logging** - Morgan & Winston
- 🔧 **ESLint & Prettier** - Code quality
- 🌐 **Environment Config** - dotenv
- 📚 **API Documentation** - Ready for Swagger

## 🚀 Quick Start

```bash
# Clone this starter
npx degit yourusername/node-starter my-node-app
cd my-node-app

# Install dependencies
npm install

# Set up environment variables
cp .env.example .env
# Edit .env with your values

# Start development server
npm run dev
```

Server runs on `http://localhost:5000`

## 📁 Project Structure

```
node-starter/
├── src/
│   ├── config/
│   │   ├── database.js      # Database configuration
│   │   └── env.js           # Environment variables
│   ├── controllers/
│   │   ├── auth.controller.js
│   │   └── user.controller.js
│   ├── middleware/
│   │   ├── auth.middleware.js
│   │   ├── error.middleware.js
│   │   └── validate.middleware.js
│   ├── models/
│   │   └── User.model.js
│   ├── routes/
│   │   ├── auth.routes.js
│   │   └── user.routes.js
│   ├── services/
│   │   ├── auth.service.js
│   │   └── user.service.js
│   ├── utils/
│   │   ├── ApiError.js
│   │   ├── logger.js
│   │   └── catchAsync.js
│   ├── validators/
│   │   ├── auth.validator.js
│   │   └── user.validator.js
│   └── app.js               # Express app
├── tests/
│   ├── integration/
│   └── unit/
├── .env.example
├── .gitignore
├── package.json
└── server.js                # Entry point
```

## 🛠️ Available Scripts

```bash
npm run dev         # Start development server with nodemon
npm start           # Start production server
npm test            # Run all tests
npm run test:unit   # Run unit tests
npm run test:integration  # Run integration tests
npm run test:coverage     # Run tests with coverage
npm run lint        # Check code quality
npm run lint:fix    # Fix linting errors
npm run format      # Format code with Prettier
```

## 🗄️ Database Setup

### MongoDB

```bash
# Local MongoDB
mongodb://localhost:27017/your_database

# MongoDB Atlas
mongodb+srv://username:password@cluster.mongodb.net/database
```

Update `.env`:
```env
DATABASE_URL=mongodb://localhost:27017/your_database
```

## 🔐 Authentication

### Register User

```http
POST /api/auth/register
Content-Type: application/json

{
  "name": "John Doe",
  "email": "john@example.com",
  "password": "SecurePass123!"
}
```

### Login

```http
POST /api/auth/login
Content-Type: application/json

{
  "email": "john@example.com",
  "password": "SecurePass123!"
}
```

Response:
```json
{
  "user": {
    "id": "123",
    "name": "John Doe",
    "email": "john@example.com"
  },
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
}
```

### Protected Routes

```http
GET /api/users/me
Authorization: Bearer YOUR_JWT_TOKEN
```

## 🛡️ Security Features

### Helmet - Security Headers
```javascript
app.use(helmet());
```

### CORS Configuration
```javascript
const corsOptions = {
  origin: process.env.CORS_ORIGIN,
  credentials: true,
};
app.use(cors(corsOptions));
```

### Rate Limiting
```javascript
const limiter = rateLimit({
  windowMs: 15 * 60 * 1000, // 15 minutes
  max: 100, // limit each IP to 100 requests per windowMs
});
app.use('/api', limiter);
```

### Input Validation with Joi
```javascript
// validators/auth.validator.js
const Joi = require('joi');

const registerSchema = Joi.object({
  name: Joi.string().min(2).max(50).required(),
  email: Joi.string().email().required(),
  password: Joi.string().min(8).required(),
});
```

## 📚 API Endpoints

### Authentication Routes

| Method | Endpoint | Description | Auth |
|--------|----------|-------------|------|
| POST | `/api/auth/register` | Register new user | No |
| POST | `/api/auth/login` | Login user | No |
| POST | `/api/auth/logout` | Logout user | Yes |
| POST | `/api/auth/refresh` | Refresh token | Yes |

### User Routes

| Method | Endpoint | Description | Auth |
|--------|----------|-------------|------|
| GET | `/api/users/me` | Get current user | Yes |
| PUT | `/api/users/me` | Update current user | Yes |
| DELETE | `/api/users/me` | Delete current user | Yes |
| GET | `/api/users` | Get all users | Admin |
| GET | `/api/users/:id` | Get user by ID | Admin |

## 🧪 Testing

### Unit Tests
```javascript
// tests/unit/auth.service.test.js
const authService = require('../../src/services/auth.service');

describe('Auth Service', () => {
  describe('generateToken', () => {
    test('should generate valid JWT token', () => {
      const token = authService.generateToken({ id: '123' });
      expect(token).toBeDefined();
      expect(typeof token).toBe('string');
    });
  });
});
```

### Integration Tests
```javascript
// tests/integration/auth.test.js
const request = require('supertest');
const app = require('../../src/app');

describe('POST /api/auth/register', () => {
  test('should register new user', async () => {
    const res = await request(app)
      .post('/api/auth/register')
      .send({
        name: 'Test User',
        email: 'test@example.com',
        password: 'Test123!',
      });
    
    expect(res.status).toBe(201);
    expect(res.body).toHaveProperty('token');
  });
});
```

## 🔧 Middleware Examples

### Authentication Middleware
```javascript
// middleware/auth.middleware.js
const jwt = require('jsonwebtoken');

const authenticate = async (req, res, next) => {
  try {
    const token = req.headers.authorization?.split(' ')[1];
    
    if (!token) {
      return res.status(401).json({ message: 'No token provided' });
    }
    
    const decoded = jwt.verify(token, process.env.JWT_SECRET);
    req.user = decoded;
    next();
  } catch (error) {
    res.status(401).json({ message: 'Invalid token' });
  }
};
```

### Error Handler Middleware
```javascript
// middleware/error.middleware.js
const errorHandler = (err, req, res, next) => {
  const statusCode = err.statusCode || 500;
  
  res.status(statusCode).json({
    status: 'error',
    statusCode,
    message: err.message,
    ...(process.env.NODE_ENV === 'development' && { stack: err.stack }),
  });
};
```

### Validation Middleware
```javascript
// middleware/validate.middleware.js
const validate = (schema) => {
  return (req, res, next) => {
    const { error } = schema.validate(req.body);
    
    if (error) {
      return res.status(400).json({
        message: 'Validation error',
        details: error.details[0].message,
      });
    }
    
    next();
  };
};
```

## 🗂️ Models Example

```javascript
// models/User.model.js
const mongoose = require('mongoose');
const bcrypt = require('bcryptjs');

const userSchema = new mongoose.Schema({
  name: {
    type: String,
    required: [true, 'Name is required'],
    trim: true,
  },
  email: {
    type: String,
    required: [true, 'Email is required'],
    unique: true,
    lowercase: true,
  },
  password: {
    type: String,
    required: [true, 'Password is required'],
    minlength: 8,
    select: false,
  },
  role: {
    type: String,
    enum: ['user', 'admin'],
    default: 'user',
  },
}, {
  timestamps: true,
});

// Hash password before saving
userSchema.pre('save', async function(next) {
  if (!this.isModified('password')) return next();
  this.password = await bcrypt.hash(this.password, 12);
  next();
});

// Compare password method
userSchema.methods.comparePassword = async function(candidatePassword) {
  return await bcrypt.compare(candidatePassword, this.password);
};

module.exports = mongoose.model('User', userSchema);
```

## 📝 Logging

### Winston Logger
```javascript
// utils/logger.js
const winston = require('winston');

const logger = winston.createLogger({
  level: process.env.LOG_LEVEL || 'info',
  format: winston.format.combine(
    winston.format.timestamp(),
    winston.format.json()
  ),
  transports: [
    new winston.transports.File({ filename: 'error.log', level: 'error' }),
    new winston.transports.File({ filename: 'combined.log' }),
  ],
});

if (process.env.NODE_ENV !== 'production') {
  logger.add(new winston.transports.Console({
    format: winston.format.simple(),
  }));
}

module.exports = logger;
```

## 🌐 Environment Variables

```env
# Application
NODE_ENV=development
PORT=5000
APP_NAME=NodeStarter

# Database
DATABASE_URL=mongodb://localhost:27017/node_starter

# Authentication
JWT_SECRET=your_super_secret_jwt_key
JWT_EXPIRE=7d
REFRESH_TOKEN_SECRET=your_refresh_token_secret

# Security
CORS_ORIGIN=http://localhost:3000
RATE_LIMIT_WINDOW=15
RATE_LIMIT_MAX=100

# Email (if applicable)
EMAIL_HOST=smtp.mailtrap.io
EMAIL_PORT=2525
EMAIL_USER=your_email_user
EMAIL_PASS=your_email_pass
```

## 🚀 Deployment

### Using PM2 (Recommended)

```bash
# Install PM2
npm install -g pm2

# Start app
pm2 start server.js --name "node-api"

# Save process list
pm2 save

# Set up startup script
pm2 startup
```

### Docker Deployment

```dockerfile
# Dockerfile
FROM node:18-alpine

WORKDIR /app

COPY package*.json ./
RUN npm ci --only=production

COPY . .

EXPOSE 5000

CMD ["node", "server.js"]
```

### Environment-Specific Configs

```bash
# Development
npm run dev

# Staging
NODE_ENV=staging npm start

# Production
NODE_ENV=production npm start
```

## 📦 Key Dependencies

```json
{
  "express": "^4.18.2",
  "mongoose": "^8.0.3",
  "jsonwebtoken": "^9.0.2",
  "bcryptjs": "^2.4.3",
  "joi": "^17.11.0",
  "helmet": "^7.1.0",
  "cors": "^2.8.5",
  "express-rate-limit": "^7.1.5",
  "dotenv": "^16.3.1",
  "morgan": "^1.10.0",
  "winston": "^3.11.0"
}
```

## 🎯 Best Practices

1. **Error Handling**: Use async/await with try-catch or catchAsync wrapper
2. **Validation**: Validate all inputs with Joi
3. **Security**: Never trust client input, always validate
4. **Logging**: Log important events and errors
5. **Testing**: Aim for 80%+ coverage
6. **Environment**: Use environment variables for config
7. **Documentation**: Keep API docs updated

## 📖 Learning Resources

- [Node.js Documentation](https://nodejs.org/docs)
- [Express.js Guide](https://expressjs.com/guide)
- [Mongoose Docs](https://mongoosejs.com/docs)
- [JWT.io](https://jwt.io)

## 🤝 Contributing

Contributions welcome! See [CONTRIBUTING.md](../../CONTRIBUTING.md)

## 📄 License

MIT License - see [LICENSE](../../LICENSE)

---

**Happy Coding with Node.js! 🟢**
