# ⚛️ React Starter Kit

![React](https://img.shields.io/badge/React-18.2.0-blue.svg)
![License](https://img.shields.io/badge/license-MIT-green.svg)

A production-ready React starter template with best practices, routing, state management, and modern tooling.

## ✨ Features

- ⚛️ **React 18** - Latest React with concurrent features
- 🛣️ **React Router v6** - Client-side routing
- 🎨 **CSS Modules** - Scoped styling
- 📦 **Axios** - HTTP client
- 🧪 **Testing Library** - Comprehensive testing setup
- 🔧 **ESLint & Prettier** - Code quality and formatting
- 🚀 **Optimized Build** - Production-ready configuration
- 🌐 **Environment Variables** - Config management
- 📱 **Responsive** - Mobile-first design

## 🚀 Quick Start

```bash
# Clone this starter
npx degit yourusername/react-starter my-react-app
cd my-react-app

# Install dependencies
npm install

# Start development server
npm start
```

Visit `http://localhost:3000`

## 📁 Project Structure

```
react-starter/
├── public/
│   ├── index.html
│   └── favicon.ico
├── src/
│   ├── assets/
│   │   ├── images/
│   │   └── styles/
│   ├── components/
│   │   ├── common/
│   │   │   ├── Button/
│   │   │   ├── Input/
│   │   │   └── Modal/
│   │   └── layout/
│   │       ├── Header/
│   │       ├── Footer/
│   │       └── Sidebar/
│   ├── pages/
│   │   ├── Home/
│   │   ├── About/
│   │   └── NotFound/
│   ├── hooks/
│   │   ├── useAuth.js
│   │   └── useFetch.js
│   ├── services/
│   │   ├── api.js
│   │   └── auth.js
│   ├── utils/
│   │   ├── constants.js
│   │   └── helpers.js
│   ├── store/
│   │   └── context/
│   ├── App.js
│   ├── App.css
│   └── index.js
├── .env.example
├── .gitignore
├── package.json
└── README.md
```

## 🛠️ Available Scripts

```bash
npm start          # Start development server
npm run build      # Create production build
npm test           # Run tests
npm run test:coverage  # Run tests with coverage
npm run lint       # Check code quality
npm run format     # Format code
```

## 🎨 Component Structure

Each component follows this structure:

```
ComponentName/
├── index.js           # Component logic
├── ComponentName.module.css  # Component styles
└── ComponentName.test.js     # Component tests
```

### Example Component

```jsx
// src/components/common/Button/index.js
import styles from './Button.module.css';

function Button({ children, variant = 'primary', onClick, ...props }) {
  return (
    <button 
      className={`${styles.button} ${styles[variant]}`}
      onClick={onClick}
      {...props}
    >
      {children}
    </button>
  );
}

export default Button;
```

## 🧭 Routing

```jsx
// src/App.js
import { BrowserRouter, Routes, Route } from 'react-router-dom';
import Home from './pages/Home';
import About from './pages/About';
import NotFound from './pages/NotFound';

function App() {
  return (
    <BrowserRouter>
      <Routes>
        <Route path="/" element={<Home />} />
        <Route path="/about" element={<About />} />
        <Route path="*" element={<NotFound />} />
      </Routes>
    </BrowserRouter>
  );
}
```

## 🔌 API Integration

```jsx
// src/services/api.js
import axios from 'axios';

const api = axios.create({
  baseURL: process.env.REACT_APP_API_URL,
  timeout: 10000,
});

// Request interceptor
api.interceptors.request.use(
  (config) => {
    const token = localStorage.getItem('token');
    if (token) {
      config.headers.Authorization = `Bearer ${token}`;
    }
    return config;
  },
  (error) => Promise.reject(error)
);

// Response interceptor
api.interceptors.response.use(
  (response) => response,
  (error) => {
    if (error.response?.status === 401) {
      // Handle unauthorized
    }
    return Promise.reject(error);
  }
);

export default api;
```

## 🪝 Custom Hooks

### useFetch Hook

```jsx
// src/hooks/useFetch.js
import { useState, useEffect } from 'react';
import api from '../services/api';

function useFetch(url) {
  const [data, setData] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  useEffect(() => {
    const fetchData = async () => {
      try {
        const response = await api.get(url);
        setData(response.data);
      } catch (err) {
        setError(err.message);
      } finally {
        setLoading(false);
      }
    };

    fetchData();
  }, [url]);

  return { data, loading, error };
}

export default useFetch;
```

## 🗂️ State Management

### Context API Example

```jsx
// src/store/context/AuthContext.js
import { createContext, useContext, useState } from 'react';

const AuthContext = createContext();

export function AuthProvider({ children }) {
  const [user, setUser] = useState(null);

  const login = (userData) => {
    setUser(userData);
    localStorage.setItem('user', JSON.stringify(userData));
  };

  const logout = () => {
    setUser(null);
    localStorage.removeItem('user');
  };

  return (
    <AuthContext.Provider value={{ user, login, logout }}>
      {children}
    </AuthContext.Provider>
  );
}

export function useAuth() {
  return useContext(AuthContext);
}
```

## 🧪 Testing

```jsx
// src/components/common/Button/Button.test.js
import { render, screen, fireEvent } from '@testing-library/react';
import Button from './index';

describe('Button Component', () => {
  test('renders button with text', () => {
    render(<Button>Click Me</Button>);
    expect(screen.getByText('Click Me')).toBeInTheDocument();
  });

  test('calls onClick handler', () => {
    const handleClick = jest.fn();
    render(<Button onClick={handleClick}>Click</Button>);
    fireEvent.click(screen.getByText('Click'));
    expect(handleClick).toHaveBeenCalledTimes(1);
  });
});
```

## 🌐 Environment Variables

Create `.env` file:

```env
REACT_APP_API_URL=http://localhost:5000/api
REACT_APP_ENV=development
REACT_APP_GOOGLE_ANALYTICS_ID=UA-XXXXX-X
```

Access in code:
```javascript
const apiUrl = process.env.REACT_APP_API_URL;
```

## 📦 Key Dependencies

```json
{
  "react": "^18.2.0",
  "react-dom": "^18.2.0",
  "react-router-dom": "^6.20.0",
  "axios": "^1.6.0"
}
```

## 🎨 Styling Approaches

### CSS Modules (Default)
```jsx
import styles from './Component.module.css';
<div className={styles.container}>Content</div>
```

### Styled Components (Optional)
```bash
npm install styled-components
```

```jsx
import styled from 'styled-components';

const Button = styled.button`
  padding: 10px 20px;
  background: #007bff;
  color: white;
`;
```

## 🚀 Deployment

### Build for Production

```bash
npm run build
```

### Deploy to Vercel

```bash
npm install -g vercel
vercel
```

### Deploy to Netlify

```bash
npm install -g netlify-cli
netlify deploy --prod
```

## 📚 Best Practices

1. **Component Organization**: Keep components small and focused
2. **File Naming**: PascalCase for components, camelCase for utilities
3. **State Management**: Use local state when possible, context for global
4. **Performance**: Use React.memo, useMemo, useCallback when needed
5. **Error Handling**: Always handle errors in async operations
6. **Testing**: Aim for 80%+ test coverage
7. **Accessibility**: Use semantic HTML and ARIA attributes

## 🔧 Configuration

### ESLint Config
```json
{
  "extends": ["react-app"],
  "rules": {
    "no-console": "warn",
    "no-unused-vars": "error"
  }
}
```

### Prettier Config
```json
{
  "semi": true,
  "trailingComma": "es5",
  "singleQuote": true,
  "printWidth": 80
}
```

## 📖 Learning Resources

- [React Documentation](https://react.dev)
- [React Router](https://reactrouter.com)
- [Testing Library](https://testing-library.com/react)

## 🤝 Contributing

Contributions welcome! See [CONTRIBUTING.md](../../CONTRIBUTING.md)

## 📄 License

MIT License - see [LICENSE](../../LICENSE)

---

**Happy Coding with React! ⚛️**
