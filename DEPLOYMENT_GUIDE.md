# EdTech Website - Complete Deployment Guide

## 🚀 Deployment Options

### Option 1: Vercel (Frontend) + Railway/Render (Backend) - RECOMMENDED

#### Frontend Deployment (Vercel)

1. **Push code to GitHub**
   ```bash
   git init
   git add .
   git commit -m "Initial commit"
   git push -u origin main
   ```

2. **Deploy Frontend on Vercel**
   - Go to [vercel.com](https://vercel.com)
   - Click "New Project"
   - Import your GitHub repository
   - **Root Directory**: Select root (not `/server`)
   - **Build Command**: `npm run build`
   - **Output Directory**: `dist`
   - Add environment variable:
     - Key: `VITE_API_URL`
     - Value: `https://your-backend-url.com/api/v1`
   - Click Deploy

3. **Get your Vercel URL** (e.g., `https://your-app.vercel.app`)

#### Backend Deployment on Railway

1. **Go to [railway.app](https://railway.app)**
2. **Create New Project** → Deploy from GitHub repo
3. **Select the repository** and authorize
4. **Add Service Variables** (Environment Variables):
   ```
   MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/db_name
   MAIL_HOST=smtp.gmail.com
   MAIL_USER=your-email@gmail.com
   MAIL_PASS=your-app-password
   JWT_SECRET=your-secret-key-here
   CLOUDINARY_NAME=your-cloudinary-name
   CLOUDINARY_API_KEY=your-api-key
   CLOUDINARY_API_SECRET=your-api-secret
   RAZORPAY_KEY_ID=your-razorpay-key-id
   RAZORPAY_KEY_SECRET=your-razorpay-key-secret
   PORT=4000
   CORS_ORIGIN=https://your-frontend-url.vercel.app
   ```

5. **Set Root Directory**: `/server`
6. **Configure Start Command**: `node server.js`
7. **Deploy** and get your Railway URL (e.g., `https://your-backend-railway.up.railway.app`)

8. **Update Frontend Environment Variable**:
   - Go to Vercel project settings
   - Update `VITE_API_URL` = `https://your-backend-railway.up.railway.app/api/v1`
   - Redeploy frontend

#### Backend Deployment on Render

1. **Go to [render.com](https://render.com)**
2. **Create New Web Service**
3. **Connect GitHub repository**
4. **Configuration**:
   - **Name**: `edtech-backend`
   - **Root Directory**: `server`
   - **Runtime**: Node
   - **Build Command**: `npm install`
   - **Start Command**: `node server.js`

5. **Add Environment Variables** from `.env.example`
6. **Deploy** and get your Render URL

---

### Option 2: Docker + AWS/DigitalOcean/Any VPS

#### Prerequisites
- Docker installed locally
- AWS/DigitalOcean/other VPS account

#### Local Docker Build
```bash
cd server
docker build -t edtech-backend .
docker run -p 4000:4000 --env-file .env edtech-backend
```

#### Deploy to AWS ECS (Elastic Container Service)
1. Create ECR repository
2. Push Docker image:
   ```bash
   aws ecr get-login-password --region us-east-1 | docker login --username AWS --password-stdin your-account-id.dkr.ecr.us-east-1.amazonaws.com
   docker tag edtech-backend:latest your-account-id.dkr.ecr.us-east-1.amazonaws.com/edtech-backend:latest
   docker push your-account-id.dkr.ecr.us-east-1.amazonaws.com/edtech-backend:latest
   ```
3. Create ECS Cluster and Task Definition
4. Deploy service

#### Deploy to DigitalOcean App Platform
1. Push Docker image to Docker Hub
2. Link GitHub to DigitalOcean Apps
3. Create new app from repository
4. DigitalOcean automatically detects Dockerfile
5. Configure environment variables
6. Deploy

---

### Option 3: Heroku (Deprecated - Not Recommended)
Heroku discontinued free tier. Consider Railway or Render instead.

---

## 📋 Pre-Deployment Checklist

- [ ] **MongoDB Cluster Created**
  - Go to [MongoDB Atlas](https://www.mongodb.com/cloud/atlas)
  - Create a cluster
  - Create a database user
  - Whitelist all IPs (0.0.0.0/0 for simplicity)
  - Get connection string: `mongodb+srv://user:password@cluster.mongodb.net/dbname`

- [ ] **Cloudinary Account Setup**
  - Sign up at [cloudinary.com](https://cloudinary.com)
  - Get API credentials from Dashboard

- [ ] **Razorpay Account Setup**
  - Sign up at [razorpay.com](https://razorpay.com)
  - Get API keys from Settings

- [ ] **Email Configuration**
  - For Gmail: Enable "Less secure app access" or use App Password
  - Or use any SMTP service (SendGrid, AWS SES, etc.)

- [ ] **Update API URL in Frontend**
  - Frontend uses `VITE_API_URL` environment variable
  - Must point to your deployed backend

---

## 🔄 Sequential Deployment Steps

### Step 1: Prepare Code
```bash
# Create .env file in server directory with all variables
cp server/.env.example server/.env
# Fill in all the values

# Create .env.local in root for frontend
cp .env.example .env.local
VITE_API_URL=http://localhost:4000/api/v1
```

### Step 2: Test Locally
```bash
# Terminal 1: Start frontend
npm start

# Terminal 2: Start backend
cd server && npm run dev
```

### Step 3: Build for Production
```bash
npm run build
```

### Step 4: Deploy Backend First
- Deploy to Railway/Render/Docker (see options above)
- Get backend URL (e.g., `https://backend-url.com`)

### Step 5: Deploy Frontend
- Set `VITE_API_URL` to your backend URL
- Deploy to Vercel/Netlify/Similar

---

## 🔗 Update CORS for Production

In [server/server.js](server/server.js), update CORS configuration:

```javascript
app.use(cors({
    origin: process.env.CORS_ORIGIN || '*',
    credentials: true,
}));
```

Set `CORS_ORIGIN` environment variable to your frontend URL(s).

---

## ✅ Verification After Deployment

1. **Test API Connection**
   ```bash
   curl https://your-backend-url.com/
   ```
   Should return: `{"success": true, "message": "Your server is up and running"}`

2. **Test Frontend**
   - Open https://your-frontend-url
   - Check browser console for API errors

3. **Test Authentication**
   - Try signup/login
   - Check if OTP emails are sending

4. **Test Payments** (Razorpay)
   - Use test credentials
   - Verify payment flow

---

## 🐛 Troubleshooting

### Frontend can't connect to backend
- Check `VITE_API_URL` environment variable
- Verify CORS settings on backend
- Check browser console for exact error

### Database connection fails
- Verify MongoDB connection string
- Check IP whitelist in MongoDB Atlas
- Ensure username/password are URL-encoded

### Email not sending
- Check email credentials
- Enable less secure apps (Gmail) or use App Password
- Check spam folder

### File uploads fail
- Verify Cloudinary credentials
- Check file upload limits
- Verify `/tmp` directory exists on server

---

## 📚 Useful Resources

- [Vercel Deployment](https://vercel.com/docs)
- [Railway Documentation](https://docs.railway.app/)
- [Render Documentation](https://render.com/docs)
- [MongoDB Atlas](https://docs.atlas.mongodb.com/)
- [Docker Documentation](https://docs.docker.com/)

---

## 🎯 Next Steps

1. Choose deployment option (Option 1 recommended for simplicity)
2. Set up MongoDB cluster
3. Get API keys from Cloudinary & Razorpay
4. Deploy backend first
5. Deploy frontend with backend URL
6. Test everything thoroughly

**Happy Deploying! 🚀**
