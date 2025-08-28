# 🎉 EventCraft - Digital Invitation Platform

A beautiful and modern digital invitation platform built with Flask, featuring elegant templates, wish management, and seamless sharing.

## 🚀 **One-Click Deployment to Render**

### **What You Need to Do (3 Simple Steps):**

1. **📤 Upload to GitHub**
   - Fork or upload this repository to your GitHub account
   - **No code changes needed** - everything is pre-configured!

2. **🔗 Connect to Render**
   - Go to [Render Dashboard](https://dashboard.render.com)
   - Click "New +" → "Blueprint"
   - Connect your GitHub repository

3. **🎯 Click Deploy**
   - Render will automatically detect the `render.yaml` file
   - Click "Create New Blueprint Instance"
   - **Everything deploys automatically!**

## ✨ **Features**

- 🎨 **Beautiful Templates**: Wedding, Birthday, Anniversary, Graduation, Baby Shower, Retirement
- 💝 **Wish Management**: Guests can send wishes and messages
- 📱 **Responsive Design**: Works perfectly on all devices
- 🖼️ **Image Uploads**: Support for multiple images and galleries
- 🔗 **Easy Sharing**: Simple URL sharing for invitations
- 🎊 **Custom Events**: Create personalized event details

## 🛠️ **Technology Stack**

- **Backend**: Flask (Python)
- **Database**: PostgreSQL (auto-configured by Render)
- **Frontend**: HTML5, CSS3, JavaScript
- **Server**: Gunicorn
- **Deployment**: Render Blueprint

## 📁 **Project Structure**

```
eventcraft/
├── app.py                 # Main Flask application
├── render.yaml           # Render deployment blueprint
├── requirements.txt      # Python dependencies
├── Procfile             # Process configuration
├── runtime.txt          # Python version
├── templates/           # HTML templates
├── static/             # CSS, JS, images
├── uploads/            # User uploaded files
└── database/           # Local development database
```

## 🔧 **Automatic Configuration**

When you deploy to Render, these are automatically set up:

✅ **PostgreSQL Database** - `eventcraft-db`  
✅ **Web Service** - `eventcraft-pro`  
✅ **Environment Variables** - All secrets auto-generated  
✅ **File Uploads** - Uploads folder with proper permissions  
✅ **Health Check** - `/` endpoint for monitoring  

## 🌐 **After Deployment**

Once deployed, your app will be available at:
```
https://your-app-name.onrender.com
```

### **Health Check**
Visit the URL to see: `{"status": "healthy", "message": "EventCraft API is running"}`

## 📱 **How to Use**

1. **Create Account**: Sign up and log in
2. **Create Invitation**: Choose template and add details
3. **Upload Images**: Add photos and gallery images
4. **Share**: Get a shareable URL for your invitation
5. **Receive Wishes**: Guests can send wishes and messages

## 🆘 **Support**

- **Deployment Issues**: Check Render logs in dashboard
- **App Issues**: Check the health check endpoint
- **Database Issues**: Tables are created automatically

## 🎯 **Success Indicators**

Your deployment is successful when:
- ✅ Health check returns 200 OK
- ✅ No errors in Render logs
- ✅ Database tables created automatically
- ✅ File uploads working
- ✅ App accessible via public URL

---

## 🚀 **Ready to Deploy!**

**Just upload to GitHub, connect to Render, and click Blueprint!**

Everything else happens automatically. No coding, no configuration, no setup needed! 🎉