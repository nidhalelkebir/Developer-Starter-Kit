# Backend

An Express.js-based backend API for the Developer Starter Kit.

## 🚀 Quick Start

```bash
# Install dependencies
npm install

# Start development server
npm run dev

# Start production server
npm start
```

## 📁 Structure

```
src/
├── config/          # Configuration files
├── controllers/     # Route controllers (business logic)
├── models/          # Database models
├── routes/          # API routes
├── middleware/      # Custom middleware
├── services/        # Business logic layer
├── utils/           # Helper functions
├── validators/      # Input validation schemas
└── app.js           # Express app setup
```

## 🛠️ Available Scripts

- `npm run dev` - Start development server with hot reload
- `npm start` - Start production server
- `npm test` - Run tests
- `npm run lint` - Check code quality
- `npm run format` - Format code with Prettier

## 📦 Key Dependencies

- **Express** - Web framework
- **Mongoose** - MongoDB ORM
- **JWT** - Authentication
- **Helmet** - Security headers
- **Express Rate Limit** - Rate limiting
- **Joi** - Input validation

## 🔐 Security Features

- Helmet for security headers
- Rate limiting
- Input validation
- JWT authentication
- CORS configuration

## 🌐 Environment Variables

Create a `.env` file in the backend directory:

```env
NODE_ENV=development
PORT=5000
DATABASE_URL=mongodb://localhost:27017/yourdb
JWT_SECRET=your_secret_key_here
```

## 📚 API Documentation

### Authentication Endpoints

```
POST /api/auth/register - Register new user
POST /api/auth/login - User login
POST /api/auth/logout - User logout
GET /api/auth/me - Get current user
```

### Example Endpoints

```
GET /api/users - Get all users
GET /api/users/:id - Get user by ID
POST /api/users - Create user
PUT /api/users/:id - Update user
DELETE /api/users/:id - Delete user
```

## 🧪 Testing

```bash
npm test
npm run test:watch
```

## 🚀 Deployment

1. Set environment variables
2. Build if necessary
3. Start with `npm start`
4. Use PM2 for production process management

```bash
npm install -g pm2
pm2 start src/app.js --name "backend-api"
```
