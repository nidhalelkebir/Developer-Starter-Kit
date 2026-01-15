# Frontend

A React-based frontend application for the Developer Starter Kit.

## 🚀 Quick Start

```bash
# Install dependencies
npm install

# Start development server
npm start

# Build for production
npm run build
```

## 📁 Structure

```
src/
├── assets/          # Images, fonts, static files
├── components/      # Reusable React components
├── pages/           # Page components
├── services/        # API service layer
├── utils/           # Helper functions
├── hooks/           # Custom React hooks
├── store/           # State management (Context/Redux)
├── styles/          # Global styles
└── App.js           # Main application component
```

## 🛠️ Available Scripts

- `npm start` - Start development server (http://localhost:3000)
- `npm run build` - Create production build
- `npm test` - Run tests
- `npm run lint` - Check code quality
- `npm run format` - Format code with Prettier

## 📦 Key Dependencies

- **React** - UI library
- **React Router** - Client-side routing
- **Axios** - HTTP client

## 🎨 Styling

This project uses [CSS Modules / Styled Components / Tailwind - choose one] for styling.

## 🧪 Testing

Tests are written using React Testing Library and Jest.

```bash
npm test
```

## 🌐 Environment Variables

Create a `.env` file in the frontend directory:

```env
REACT_APP_API_URL=http://localhost:5000/api
REACT_APP_ENV=development
```

## 🚀 Deployment

```bash
npm run build
```

Deploy the `build/` folder to your hosting service (Vercel, Netlify, etc.)
