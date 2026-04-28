# 🏠 Local Live Server Setup - EdTech Website

This guide will help you run your complete EdTech website on a local live server.

---

## 🎯 What We're Setting Up

- **Backend**: Node.js/Express on port 4000
- **Frontend**: React app compiled and served from backend
- **Database**: Your MongoDB (local or cloud)
- **Email**: Configured with your SMTP settings
- **File Uploads**: Cloudinary integration
- **Payments**: Razorpay (test mode)

---

## 📋 Prerequisites

### Required Installed:
- ✅ **Node.js** (v14 or higher) - [Download](https://nodejs.org/)
- ✅ **npm** (comes with Node.js)
- ✅ **Git** (optional, for version control)

### Required Credentials (Get these first):

1. **MongoDB Atlas**
   - Sign up at [mongodb.com/cloud/atlas](https://www.mongodb.com/cloud/atlas)
   - Create a cluster (free tier available)
   - Get connection string: `mongodb+srv://username:password@cluster.mongodb.net/dbname`

2. **Cloudinary** (for image uploads)
   - Sign up at [cloudinary.com](https://cloudinary.com)
   - Get API credentials from Dashboard

3. **Razorpay** (for payments - use TEST keys)
   - Sign up at [razorpay.com](https://razorpay.com)
   - Get test API keys from Settings

4. **Gmail/Email** (for sending OTPs and emails)
   - Enable 2FA on Gmail
   - Create App Password: [myaccount.google.com/apppasswords](https://myaccount.google.com/apppasswords)
   - Or use any SMTP service

---

## 🚀 Quick Start (3 Steps)

### **Step 1: Run Setup Script**

**For macOS/Linux:**
```bash
chmod +x setup-local.sh
./setup-local.sh
```

**For Windows:**
```bash
setup-local.bat
```

This will:
- Install dependencies
- Create `.env` files
- Build frontend for production

### **Step 2: Configure Environment Variables**

Edit `server/.env` and add your real credentials:

```env
# Database Configuration
MONGODB_URI=mongodb+srv://your-username:your-password@your-cluster.mongodb.net/edtech_db

# Mail Configuration
MAIL_HOST=smtp.gmail.com
MAIL_USER=your-email@gmail.com
MAIL_PASS=your-app-password-16-chars

# JWT Secret (generate a random string, min 32 chars)
JWT_SECRET=your_very_long_random_string_here_min_32_chars

# Cloudinary Configuration
CLOUDINARY_NAME=your-cloudinary-name
CLOUDINARY_API_KEY=your-api-key
CLOUDINARY_API_SECRET=your-api-secret

# Razorpay Configuration (Use TEST keys for local testing)
RAZORPAY_KEY_ID=rzp_test_xxxxx
RAZORPAY_KEY_SECRET=xxxxx

# Server Port & CORS
PORT=4000
CORS_ORIGIN=http://localhost:4000,http://127.0.0.1:4000
NODE_ENV=production
```

### **Step 3: Start the Server**

```bash
npm run dev-local
```

Or manually:
```bash
npm run build
cd server
npm start
```

✅ **Your site is now live at:** `http://localhost:4000`

---

## 🔧 Manual Setup (If Script Doesn't Work)

### 1. Install Dependencies

```bash
# Install frontend dependencies
npm install

# Install backend dependencies
cd server
npm install
cd ..
```

### 2. Create Environment Files

```bash
# Create backend .env
cp server/.env.example server/.env

# Create frontend .env.local
echo "VITE_API_URL=http://localhost:4000/api/v1" > .env.local
```

### 3. Update Credentials

Edit both `.env` files with your real credentials (see Step 2 above)

### 4. Build Frontend

```bash
npm run build
```

This creates a `dist/` folder with optimized production build.

### 5. Start Backend Server

```bash
cd server
npm start
```

You should see:
```
App is running at port 4000
```

---

## 🌐 Access Your Site

- **Frontend**: http://localhost:4000
- **API**: http://localhost:4000/api/v1
- **Health Check**: http://localhost:4000/api/v1/health

---

## 🧪 Testing the Setup

### 1. Test API Connection
```bash
curl http://localhost:4000/api/v1/health
```

Should return:
```json
{"success": true, "message": "Your server is up and running"}
```

### 2. Test Frontend
- Open http://localhost:4000 in browser
- Should load your EdTech website
- Check browser console (F12 → Console tab)
- Should see no errors

### 3. Test Features
- **Signup**: Try creating an account (test OTP sending)
- **Login**: Test login functionality
- **Courses**: Browse courses (test API calls)
- **Payments**: Use Razorpay test cards (see below)

### 4. Test Razorpay Payments
Use these test card numbers (in local/test mode):
- **Card**: 4111 1111 1111 1111
- **CVV**: 123 (any 3 digits)
- **Expiry**: Any future date (MM/YY format)

---

## 👀 Access from Other Devices on Network

To access from other machines on your local network:

1. **Find your local IP**:
   ```bash
   # macOS/Linux
   ifconfig | grep "inet " | grep -v 127.0.0.1

   # Windows
   ipconfig
   ```

2. **Update CORS in `server/.env`**:
   ```env
   CORS_ORIGIN=http://localhost:4000,http://127.0.0.1:4000,http://192.168.x.x:4000
   ```

3. **Others can access via**:
   ```
   http://192.168.x.x:4000
   ```

---

## 🐛 Troubleshooting

### ❌ Port 4000 Already in Use
```bash
# macOS/Linux - Kill process on port 4000
lsof -ti:4000 | xargs kill -9

# Windows - Kill process on port 4000
netstat -ano | findstr :4000
taskkill /PID <PID> /F
```

### ❌ MongoDB Connection Failed
- Check connection string in `.env`
- Verify IP whitelist in MongoDB Atlas (should be 0.0.0.0/0 for local)
- Check username/password are correct
- Ensure MongoDB cluster is running

### ❌ Frontend Not Building
```bash
# Clear node_modules and reinstall
rm -rf node_modules dist
npm install
npm run build
```

### ❌ Email Not Sending
- Enable "Less secure app access" in Gmail
- Or use App Password (recommended)
- Check email credentials in `.env`
- Check email's spam folder

### ❌ Cloudinary Upload Fails
- Verify API credentials in `.env`
- Check file size (default 100MB limit)
- Ensure `/tmp` directory exists on your system

### ❌ Website Shows "Cannot GET /"
- Make sure frontend is built: `npm run build`
- Ensure `dist/` folder exists
- Restart backend server

---

## 📊 File Structure During Local Run

```
project-root/
├── dist/                    # ← Frontend built files (served by backend)
├── server/
│   ├── server.js           # ← Backend server
│   ├── .env                # ← Backend credentials (CREATE THIS)
│   ├── routes/
│   ├── models/
│   └── ... (other backend files)
├── src/                    # Frontend source (React)
├── .env.local              # Frontend config
├── package.json
└── ... (other files)
```

---

## 📝 Development vs Production Mode

### Development (Hot Reload)
```bash
npm run dev
```
- Frontend reloads on changes
- Backend reloads with nodemon
- Slower startup, better for development

### Production (Local Live Server)
```bash
npm run dev-local
```
- Frontend built once to `dist/`
- Backend serves from dist/
- Faster performance, like real production

---

## 🔒 Security Notes

⚠️ **For Local Testing Only**:
- Keep `.env` file in `.gitignore` (never commit credentials)
- Use test API keys (Razorpay, etc.)
- Access only from trusted networks
- Change JWT_SECRET to random value

---

## 🆘 Need Help?

1. **Check logs**: Look at terminal output for error messages
2. **Database**: Verify MongoDB connection
3. **APIs**: Check CORS settings
4. **Email**: Verify SMTP credentials
5. **Files**: Ensure all `.env` values are filled

---

## ✅ Checklist Before Going Live

- [ ] All `.env` credentials filled in
- [ ] `npm run build` completes without errors
- [ ] `npm run dev-local` starts server successfully
- [ ] Website loads at `http://localhost:4000`
- [ ] Can signup and receive OTP emails
- [ ] Can login to website
- [ ] Can browse courses
- [ ] Payment test completes (use test cards)
- [ ] File uploads work

Once all tests pass, you're ready to deploy to production! 🎉

---

**Happy Hosting! 🚀**
