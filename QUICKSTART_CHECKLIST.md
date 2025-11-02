# ✅ User Management App - Quick Start Checklist

Follow this checklist to get your app up and running!

## 📋 Pre-Setup Checklist

- [ ] Flutter SDK installed and configured
- [ ] Android Studio or VS Code installed
- [ ] Git installed (if cloning from repository)
- [ ] A valid email address for testing

## 🔧 Supabase Setup Checklist

### Create Project
- [ ] Go to [supabase.com](https://supabase.com)
- [ ] Sign up or log in
- [ ] Click "New Project"
- [ ] Enter project name
- [ ] Set a strong database password
- [ ] Choose a region (closest to you)
- [ ] Wait for project to be created (1-2 minutes)

### Database Schema Setup
- [ ] Open Supabase Dashboard
- [ ] Go to SQL Editor
- [ ] Open `supabase_schema.sql` from the project
- [ ] Copy all SQL code
- [ ] Paste into SQL Editor
- [ ] Click "Run" or press Ctrl+Enter
- [ ] Verify no errors in the output

### Storage Setup
- [ ] Go to Storage in Dashboard
- [ ] Check if `avatars` bucket exists
- [ ] If not, create new bucket named `avatars`
- [ ] Make bucket **public** (click three dots → Make public)
- [ ] Verify bucket shows "Public" badge

### Authentication Setup
- [ ] Go to Authentication → URL Configuration
- [ ] Scroll to "Redirect URLs"
- [ ] Add: `io.supabase.flutterquickstart://login-callback/`
- [ ] Click "Add URL" or "Save"

### Get Credentials
- [ ] Go to Settings → API
- [ ] Copy **Project URL** (save it somewhere)
- [ ] Copy **anon public** key (save it somewhere)
- [ ] Keep these credentials handy

## 📱 Flutter App Setup Checklist

### Configure Credentials
- [ ] Open `lib/main.dart` in your editor
- [ ] Find `await Supabase.initialize(`
- [ ] Replace `'YOUR_SUPABASE_URL'` with your Project URL
- [ ] Replace `'YOUR_SUPABASE_PUBLISHABLE_KEY'` with your anon key
- [ ] Save the file

### Install Dependencies
- [ ] Open terminal in project root
- [ ] Run: `flutter pub get`
- [ ] Wait for packages to download
- [ ] Verify no errors

### Verify Android Configuration
- [ ] Check `android/app/src/main/AndroidManifest.xml` has:
  - [ ] `INTERNET` permission
  - [ ] Deep link intent-filter with `io.supabase.flutterquickstart`
  - [ ] `READ_EXTERNAL_STORAGE` permission
  - [ ] `WRITE_EXTERNAL_STORAGE` permission
  - [ ] `CAMERA` permission

### (Optional) iOS Configuration
If running on iOS:
- [ ] Open `ios/Runner/Info.plist`
- [ ] Add `CFBundleURLTypes` section (see guide)
- [ ] Add photo library permission
- [ ] Add camera permission
- [ ] Save file

## 🚀 Running the App Checklist

### First Run
- [ ] Connect Android device or start emulator
- [ ] Run: `flutter run`
- [ ] Wait for app to build and install
- [ ] App should launch successfully

### Test Authentication
- [ ] Enter your email address
- [ ] Click "Send Magic Link"
- [ ] See success message
- [ ] Check your email inbox
- [ ] Check spam folder if not found
- [ ] Click the magic link in email
- [ ] App should redirect to profile page

### Test Profile Management
- [ ] See profile page after login
- [ ] Update username field
- [ ] Update website field
- [ ] Click "Update" button
- [ ] See success message
- [ ] Refresh to verify changes saved

### Test Avatar Upload
- [ ] Click "Upload" button on profile page
- [ ] Grant photo library permissions if asked
- [ ] Select an image from gallery
- [ ] Wait for upload to complete
- [ ] See image displayed on profile
- [ ] Refresh to verify image persists

### Test Sign Out
- [ ] Click "Sign Out" button
- [ ] App should redirect to login page
- [ ] Verify you can sign in again

## 🔍 Verification Checklist

### Database
- [ ] Open Supabase Dashboard → Table Editor
- [ ] See `profiles` table
- [ ] See your profile data after login

### Storage
- [ ] Open Supabase Dashboard → Storage
- [ ] Open `avatars` bucket
- [ ] See your uploaded image(s)

### Authentication
- [ ] Open Supabase Dashboard → Authentication
- [ ] See your user in the users list
- [ ] Verify email is confirmed

## 🐛 Troubleshooting Checklist

### If Login Doesn't Work
- [ ] Check internet connection
- [ ] Verify Supabase credentials are correct
- [ ] Check email is valid
- [ ] Look for error messages in console
- [ ] Try with different email address
- [ ] Check Supabase project is active

### If Deep Links Don't Work
- [ ] Verify redirect URL in Supabase Dashboard
- [ ] Check AndroidManifest.xml intent-filter
- [ ] Ensure scheme matches exactly
- [ ] Try clicking link again
- [ ] Restart the app
- [ ] Test on real device instead of emulator

### If Image Upload Fails
- [ ] Check storage bucket exists and is public
- [ ] Verify storage policies are set
- [ ] Check permissions in AndroidManifest.xml
- [ ] Grant photo permissions to app
- [ ] Try smaller image file
- [ ] Check Supabase storage quota

### If Profile Doesn't Save
- [ ] Check database connection
- [ ] Verify RLS policies are set
- [ ] Check user is authenticated
- [ ] Look for errors in console
- [ ] Check Supabase logs in Dashboard

## 📚 Additional Resources Checklist

- [ ] Read `SUPABASE_SETUP_GUIDE.md` for detailed instructions
- [ ] Review `supabase_schema.sql` for database structure
- [ ] Check `SUPABASE_CONFIG.dart` for configuration help
- [ ] Read `USER_MANAGEMENT_README.md` for overview

## ✅ Final Verification

All systems go! You should now have:
- [ ] ✅ Supabase project configured
- [ ] ✅ Database schema created
- [ ] ✅ Storage bucket set up
- [ ] ✅ Flutter app running
- [ ] ✅ Authentication working
- [ ] ✅ Profile management working
- [ ] ✅ Image upload working

## 🎉 Success!

If all checkboxes are marked, you're ready to use the app!

---

**Need help?** Check the troubleshooting section or review the detailed guides.

**Found a bug?** Note the error message and check the console logs.

**Want to customize?** Start exploring the code in `lib/` folder!
