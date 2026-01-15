# Deployment Guide

Complete guide for deploying the Developer Starter Kit to various platforms.

## Table of Contents

- [Pre-Deployment Checklist](#pre-deployment-checklist)
- [Environment Setup](#environment-setup)
- [Frontend Deployment](#frontend-deployment)
- [Backend Deployment](#backend-deployment)
- [Database Setup](#database-setup)
- [Domain & SSL](#domain--ssl)
- [CI/CD Pipeline](#cicd-pipeline)

---

## Pre-Deployment Checklist

Before deploying to production:

- [ ] All tests passing
- [ ] Environment variables configured
- [ ] Security checklist reviewed
- [ ] Database backups configured
- [ ] Error monitoring setup (Sentry, etc.)
- [ ] Performance optimized
- [ ] Documentation updated
- [ ] SSL certificate ready
- [ ] Domain configured
- [ ] Load testing completed

## Environment Setup

### Production Environment Variables

```env
# Application
NODE_ENV=production
PORT=5000

# Database
DATABASE_URL=your_production_db_url

# Security
JWT_SECRET=your_super_secure_secret_256_bits
CORS_ORIGIN=https://yourdomain.com

# API Keys
# Add your production API keys
```

**⚠️ NEVER commit production secrets to version control!**

## Frontend Deployment

### Option 1: Vercel (Recommended for React)

#### Prerequisites
```bash
npm install -g vercel
```

#### Deploy

```bash
cd frontend

# Login
vercel login

# Deploy
vercel --prod
```

#### Configure Environment Variables

In Vercel dashboard:
```
REACT_APP_API_URL=https://api.yourdomain.com
```

#### Custom Domain

```bash
vercel domains add yourdomain.com
```

### Option 2: Netlify

#### Using Netlify CLI

```bash
# Install Netlify CLI
npm install -g netlify-cli

# Login
netlify login

# Deploy
cd frontend
npm run build
netlify deploy --prod --dir=build
```

#### Using Git Integration

1. Connect GitHub repository
2. Configure build settings:
   - Build command: `npm run build`
   - Publish directory: `build`
3. Add environment variables
4. Deploy!

### Option 3: AWS S3 + CloudFront

```bash
# Build frontend
npm run build

# Upload to S3
aws s3 sync build/ s3://your-bucket-name --delete

# Invalidate CloudFront cache
aws cloudfront create-invalidation \
  --distribution-id YOUR_DIST_ID \
  --paths "/*"
```

---

## Backend Deployment

### Option 1: Heroku

#### Prerequisites
```bash
# Install Heroku CLI
# Download from: https://devcenter.heroku.com/articles/heroku-cli
```

#### Deploy

```bash
cd backend

# Login
heroku login

# Create app
heroku create your-app-name

# Set environment variables
heroku config:set NODE_ENV=production
heroku config:set JWT_SECRET=your_secret
heroku config:set DATABASE_URL=your_db_url

# Deploy
git push heroku main

# Open app
heroku open
```

### Option 2: DigitalOcean App Platform

1. Create new app in DigitalOcean dashboard
2. Connect GitHub repository
3. Configure build settings:
   - Build Command: `npm install`
   - Run Command: `node server.js`
4. Set environment variables
5. Deploy!

### Option 3: VPS (Ubuntu/Debian)

#### 1. Setup Server

```bash
# Update system
sudo apt update && sudo apt upgrade -y

# Install Node.js
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt install -y nodejs

# Install PM2
sudo npm install -g pm2

# Install Nginx
sudo apt install nginx -y
```

#### 2. Deploy Application

```bash
# Clone repository
git clone https://github.com/yourusername/your-repo.git
cd your-repo/backend

# Install dependencies
npm install --production

# Set environment variables
nano .env
# Add your production environment variables

# Start with PM2
pm2 start server.js --name "backend-api"
pm2 save
pm2 startup
```

#### 3. Configure Nginx

```bash
sudo nano /etc/nginx/sites-available/api
```

```nginx
server {
    listen 80;
    server_name api.yourdomain.com;

    location / {
        proxy_pass http://localhost:5000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    }
}
```

```bash
# Enable site
sudo ln -s /etc/nginx/sites-available/api /etc/nginx/sites-enabled/

# Test configuration
sudo nginx -t

# Restart Nginx
sudo systemctl restart nginx
```

### Option 4: Docker + AWS ECS

#### Dockerfile

```dockerfile
FROM node:18-alpine

WORKDIR /app

COPY package*.json ./
RUN npm ci --only=production

COPY . .

EXPOSE 5000

CMD ["node", "server.js"]
```

#### Build and Push

```bash
# Build image
docker build -t your-app-name:latest .

# Tag for AWS ECR
docker tag your-app-name:latest \
  YOUR_AWS_ACCOUNT.dkr.ecr.REGION.amazonaws.com/your-app-name:latest

# Push to ECR
docker push YOUR_AWS_ACCOUNT.dkr.ecr.REGION.amazonaws.com/your-app-name:latest
```

---

## Database Setup

### MongoDB Atlas (Recommended)

1. Create account at [MongoDB Atlas](https://www.mongodb.com/cloud/atlas)
2. Create new cluster
3. Add database user
4. Whitelist IP addresses (or 0.0.0.0/0 for all)
5. Get connection string
6. Update `DATABASE_URL` in environment variables

### Self-Hosted MongoDB

```bash
# Install MongoDB
sudo apt install mongodb-server

# Start MongoDB
sudo systemctl start mongodb
sudo systemctl enable mongodb

# Create database and user
mongo
use your_database
db.createUser({
  user: "your_user",
  pwd: "your_password",
  roles: [{ role: "readWrite", db: "your_database" }]
})
```

---

## Domain & SSL

### Using Certbot (Let's Encrypt)

```bash
# Install Certbot
sudo apt install certbot python3-certbot-nginx

# Get SSL certificate
sudo certbot --nginx -d yourdomain.com -d www.yourdomain.com

# Auto-renewal is set up automatically
# Test renewal
sudo certbot renew --dry-run
```

### Using Cloudflare

1. Add site to Cloudflare
2. Update nameservers at domain registrar
3. Enable SSL/TLS (Full or Full Strict)
4. Configure page rules if needed

---

## CI/CD Pipeline

### GitHub Actions

Create `.github/workflows/deploy.yml`:

```yaml
name: Deploy

on:
  push:
    branches: [main]

jobs:
  deploy-frontend:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      
      - name: Setup Node.js
        uses: actions/setup-node@v3
        with:
          node-version: '18'
      
      - name: Install dependencies
        run: |
          cd frontend
          npm ci
      
      - name: Build
        run: |
          cd frontend
          npm run build
        env:
          REACT_APP_API_URL: ${{ secrets.REACT_APP_API_URL }}
      
      - name: Deploy to Vercel
        uses: amondnet/vercel-action@v20
        with:
          vercel-token: ${{ secrets.VERCEL_TOKEN }}
          vercel-org-id: ${{ secrets.VERCEL_ORG_ID }}
          vercel-project-id: ${{ secrets.VERCEL_PROJECT_ID }}
          working-directory: ./frontend

  deploy-backend:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      
      - name: Deploy to Heroku
        uses: akhileshns/heroku-deploy@v3.12.14
        with:
          heroku_api_key: ${{ secrets.HEROKU_API_KEY }}
          heroku_app_name: "your-app-name"
          heroku_email: "your-email@example.com"
          appdir: "backend"
```

---

## Monitoring & Logging

### Error Tracking (Sentry)

```bash
npm install @sentry/node
```

```javascript
// backend/src/app.js
const Sentry = require('@sentry/node');

Sentry.init({
  dsn: process.env.SENTRY_DSN,
  environment: process.env.NODE_ENV,
});

// Error handler
app.use(Sentry.Handlers.errorHandler());
```

### Performance Monitoring

- Use PM2 monitoring: `pm2 monit`
- Set up uptime monitoring (UptimeRobot, Pingdom)
- Configure log rotation

---

## Rollback Strategy

### Quick Rollback

```bash
# Using PM2
pm2 delete backend-api
git checkout previous-stable-commit
npm install
pm2 start server.js --name "backend-api"

# Using Heroku
heroku rollback
```

### Database Rollback

Always maintain database backups:
```bash
# MongoDB backup
mongodump --uri="mongodb://connection-string" --out=/backup/path

# Restore
mongorestore --uri="mongodb://connection-string" /backup/path
```

---

## Performance Optimization

### Frontend

- Enable gzip compression
- Use CDN for static assets
- Implement lazy loading
- Optimize images
- Use service workers (PWA)

### Backend

- Enable caching (Redis)
- Use connection pooling
- Optimize database queries
- Implement rate limiting
- Use load balancer

---

## Security Checklist

- [ ] HTTPS enabled
- [ ] Security headers configured
- [ ] Rate limiting active
- [ ] Secrets in environment variables
- [ ] CORS configured properly
- [ ] Database secured
- [ ] Regular backups
- [ ] Monitoring enabled
- [ ] Logs properly configured
- [ ] Firewall rules set

---

## Post-Deployment

1. Test all functionality
2. Monitor error logs
3. Check performance metrics
4. Verify SSL certificate
5. Test from different locations
6. Monitor database performance
7. Set up alerts
8. Document any issues

---

## Useful Commands

```bash
# Check app status
pm2 status
pm2 logs backend-api

# Restart app
pm2 restart backend-api

# Check Nginx status
sudo systemctl status nginx

# View Nginx logs
sudo tail -f /var/log/nginx/error.log

# Check disk space
df -h

# Check memory usage
free -m
```

---

## Support

For deployment issues:
- Check application logs
- Review error monitoring tools
- Consult platform documentation
- Open issue on GitHub

---

**Congratulations on deploying your application! 🚀**
