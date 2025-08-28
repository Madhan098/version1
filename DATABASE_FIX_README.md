# Database Schema Fix for EventCraft

## Problem
You're getting an Internal Server Error when trying to access the dashboard because the database schema is missing several columns that are defined in your models.

## Missing Columns
The following columns are missing from your `invitations` table:
- `main_image` (VARCHAR(255))
- `bride_image` (VARCHAR(255))
- `groom_image` (VARCHAR(255))
- `birthday_image` (VARCHAR(255))
- `couple_image` (VARCHAR(255))
- `graduate_image` (VARCHAR(255))
- `honoree_image` (VARCHAR(255))
- `gallery_images` (TEXT)
- `view_count` (INTEGER DEFAULT 0)
- `is_active` (BOOLEAN DEFAULT TRUE)

## Solution

### Option 1: Run the Migration Script (Recommended)
1. Make sure you have the required dependencies installed:
   ```bash
   pip install -r requirements.txt
   ```

2. Run the migration script:
   ```bash
   python migrate_db.py
   ```

3. The script will automatically detect your database type and add the missing columns.

### Option 2: Manual Database Update (PostgreSQL)
If you're using PostgreSQL, you can manually run these SQL commands:

```sql
ALTER TABLE invitations ADD COLUMN main_image VARCHAR(255);
ALTER TABLE invitations ADD COLUMN bride_image VARCHAR(255);
ALTER TABLE invitations ADD COLUMN groom_image VARCHAR(255);
ALTER TABLE invitations ADD COLUMN birthday_image VARCHAR(255);
ALTER TABLE invitations ADD COLUMN couple_image VARCHAR(255);
ALTER TABLE invitations ADD COLUMN graduate_image VARCHAR(255);
ALTER TABLE invitations ADD COLUMN honoree_image VARCHAR(255);
ALTER TABLE invitations ADD COLUMN gallery_images TEXT;
ALTER TABLE invitations ADD COLUMN view_count INTEGER DEFAULT 0;
ALTER TABLE invitations ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
```

### Option 3: Reset Database (Development Only)
If you're in development and can afford to lose data:

1. Delete the database file:
   ```bash
   rm database/eventcraft.db
   ```

2. Restart your application - it will recreate the database with the correct schema.

## What I've Fixed

1. **Created `migrate_db.py`** - A script to automatically fix the database schema
2. **Updated `routes.py`** - Added error handling to prevent crashes when columns are missing
3. **Updated dashboard template** - Added safe attribute access to prevent template errors

## After Running the Migration

1. Restart your Flask application
2. Try logging in again
3. The dashboard should now work without errors

## For Production (Render)

If you're deploying to Render and using PostgreSQL:

1. Set the `DATABASE_URL` environment variable in your Render dashboard
2. Run the migration script on your production database
3. Or manually execute the ALTER TABLE commands in your PostgreSQL database

## Troubleshooting

If you still get errors after running the migration:

1. Check the migration script output for any error messages
2. Verify that all columns were added successfully
3. Check your database logs for any remaining issues

## Support

If you continue to have issues, please check:
1. Database connection settings
2. User permissions (for PostgreSQL)
3. Application logs for specific error messages
