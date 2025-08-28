# 🚀 Render Deployment Checklist

## ✅ Pre-Deployment Checklist

- [ ] **Git Repository**: Code is committed and pushed to Git
- [ ] **Render Account**: Created account at [render.com](https://render.com)
- [ ] **PostgreSQL Database**: Database ready (Render PostgreSQL or external)
- [ ] **Environment Variables**: DATABASE_URL and SESSION_SECRET ready

## 🔧 Files Created for Render

- [x] `render.yaml` - Render configuration
- [x] `requirements.txt` - Python dependencies
- [x] `Procfile` - Process management (already exists)
- [x] `RENDER_DEPLOYMENT.md` - Detailed deployment guide

## 🚀 Deployment Steps

### Option 1: Render Dashboard (Recommended)

1. **Go to [render.com/dashboard](https://render.com/dashboard)**
2. **Click "New +"**
3. **Select "Web Service"**
4. **Connect your Git repository**
5. **Configure the service:**
   - **Name**: `eventcraft-pro`
   - **Environment**: `Python 3`
   - **Build Command**: `pip install -r requirements.txt`
   - **Start Command**: `gunicorn app:app`
   - **Plan**: `Free` (or choose paid plan)
6. **Add Environment Variables:**
   ```
   FLASK_ENV=production
   DATABASE_URL=your_postgresql_connection_string
   SESSION_SECRET=your_secret_key
   ```
7. **Click "Create Web Service"**

### Option 2: Auto-deploy with render.yaml

1. **Push your code** with `render.yaml` to Git
2. **Render will auto-detect** the configuration
3. **Create the service** using the detected config

## 🌐 Database Setup Options

### Render PostgreSQL (Easiest)
1. In Render dashboard, go to "New +" → "PostgreSQL"
2. Create new database
3. Copy connection string to environment variables
4. Link it to your web service

### External Database
- Use services like:
  - [Supabase](https://supabase.com) (Free tier available)
  - [Neon](https://neon.tech) (Free tier available)
  - [Railway](https://railway.app) (Free tier available)

## 🔒 Environment Variables Required

Set these in Render dashboard:

```
FLASK_ENV=production
DATABASE_URL=postgresql://username:password@host:port/database
SESSION_SECRET=your_very_long_random_secret_key
```

## ⚠️ Important Notes

1. **File Uploads**: Render supports file uploads
   - Your current upload system will work
   - Files are stored on the server

2. **Database**: Use PostgreSQL
   - SQLite won't work on Render
   - Render PostgreSQL is recommended

3. **Sessions**: Sessions work normally on Render
   - No serverless limitations
   - Traditional Flask session handling

4. **Performance**: Render provides consistent performance
   - No cold starts like serverless
   - Always-on service

## 🐛 Troubleshooting

### Build Errors
- Check Python version compatibility
- Ensure all dependencies are in `requirements.txt`
- Check for syntax errors in Python files

### Runtime Errors
- Check environment variables
- Verify database connection
- Check Render service logs

### Database Issues
- Ensure DATABASE_URL is correct
- Check if database is accessible from Render
- Verify database schema matches your models

## 🎯 Post-Deployment

- [ ] **Test your app** at the provided Render URL
- [ ] **Check database connection**
- [ ] **Test file uploads**
- [ ] **Test user registration/login**
- [ ] **Test invitation creation**
- [ ] **Test template rendering**

## 📞 Support Resources

- [Render Documentation](https://render.com/docs)
- [Render Community](https://community.render.com)
- [Flask on Render](https://render.com/docs/deploy-flask)

## 🎉 Success!

After deployment, your app will be available at:
`https://your-service-name.onrender.com`

---

**Note**: Render provides a more traditional hosting environment compared to serverless platforms, making it ideal for Flask applications with file uploads and persistent sessions.
