# User Management App with Flutter & Supabase - Setup Guide

This Flutter app demonstrates user authentication, profile management, and file storage using Supabase.

## Features Implemented

✅ **Authentication**: Magic link email authentication
✅ **User Profiles**: Store and update user profile information
✅ **Profile Photos**: Upload and display profile avatars
✅ **Database**: Postgres with Row Level Security
✅ **Storage**: Supabase Storage for images

## Prerequisites

1. **Flutter SDK** installed on your system
2. **Supabase Account** - Create a free account at [supabase.com](https://supabase.com)
3. **Android Studio** or **Xcode** for mobile development

## Supabase Setup

### 1. Create a Supabase Project

1. Go to [Supabase Dashboard](https://supabase.com/dashboard)
2. Click "New Project"
3. Fill in your project details
4. Wait for the database to launch

### 2. Set up the Database Schema

Go to the SQL Editor in your Supabase Dashboard and run the following SQL:

```sql
-- Create profiles table
create table profiles (
  id uuid references auth.users on delete cascade not null primary key,
  updated_at timestamp with time zone,
  username text,
  website text,
  avatar_url text,
  
  constraint username_length check (char_length(username) >= 3)
);

-- Set up Row Level Security (RLS)
alter table profiles enable row level security;

create policy "Public profiles are viewable by everyone." 
  on profiles for select 
  using ( true );

create policy "Users can insert their own profile." 
  on profiles for insert 
  with check ( auth.uid() = id );

create policy "Users can update own profile." 
  on profiles for update 
  using ( auth.uid() = id );

-- Set up Storage
insert into storage.buckets (id, name)
  values ('avatars', 'avatars');

-- Set up access controls for storage
create policy "Avatar images are publicly accessible." 
  on storage.objects for select 
  using ( bucket_id = 'avatars' );

create policy "Anyone can upload an avatar." 
  on storage.objects for insert 
  with check ( bucket_id = 'avatars' );

create policy "Anyone can update their own avatar." 
  on storage.objects for update 
  using ( auth.uid() = owner ) 
  with check ( bucket_id = 'avatars' );
```

### 3. Create Storage Bucket

1. Go to **Storage** in your Supabase Dashboard
2. Create a new bucket called `avatars`
3. Make it **public** (click the three dots → "Make public")

### 4. Configure Deep Links

1. Go to **Authentication → URL Configuration** in Supabase Dashboard
2. Add this redirect URL: `io.supabase.flutterquickstart://login-callback/`

### 5. Get API Credentials

1. Go to **Settings → API** in your Supabase Dashboard
2. Copy the following:
   - **Project URL** (looks like: `https://xxxxxxxxxxxxx.supabase.co`)
   - **anon public key** (starts with `eyJ...`)

## Flutter App Configuration

### 1. Update Supabase Credentials

Open `lib/main.dart` and replace the placeholder values:

```dart
await Supabase.initialize(
  url: 'YOUR_SUPABASE_URL',  // Replace with your Project URL
  anonKey: 'YOUR_SUPABASE_PUBLISHABLE_KEY',  // Replace with your anon key
);
```

### 2. Install Dependencies

Run the following command in your terminal:

```bash
flutter pub get
```

### 3. Platform-Specific Setup

#### **Android** ✅ (Already configured)
The Android deep links are already set up in `AndroidManifest.xml`.

#### **iOS** (If you plan to run on iOS)

Edit `ios/Runner/Info.plist` and add:

```xml
<key>CFBundleURLTypes</key>
<array>
  <dict>
    <key>CFBundleTypeRole</key>
    <string>Editor</string>
    <key>CFBundleURLSchemes</key>
    <array>
      <string>io.supabase.flutterquickstart</string>
    </array>
  </dict>
</array>
```

#### **Web** (If you plan to run on web)

No additional configuration needed for web!

### 4. Configure image_picker

For **Android**, add to `android/app/src/main/AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE"/>
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE"/>
```

For **iOS**, add to `ios/Runner/Info.plist`:

```xml
<key>NSPhotoLibraryUsageDescription</key>
<string>We need access to your photo library to upload profile pictures</string>
<key>NSCameraUsageDescription</key>
<string>We need access to your camera to take profile pictures</string>
```

## Running the App

### On Android/iOS
```bash
flutter run
```

### On Web
```bash
flutter run -d chrome
```

Or for a local server:
```bash
flutter run -d web-server --web-hostname localhost --web-port 3000
```

## How to Use the App

1. **Sign In**
   - Enter your email address
   - Click "Send Magic Link"
   - Check your email for the sign-in link
   - Click the link to authenticate

2. **Profile Management**
   - After signing in, you'll see the Profile page
   - Update your username and website
   - Click "Update" to save changes

3. **Profile Photo**
   - Click "Upload" button on the profile page
   - Select an image from your gallery
   - The image will be uploaded to Supabase Storage
   - Your profile will be updated with the new avatar

4. **Sign Out**
   - Click "Sign Out" button
   - You'll be redirected to the login page

## Project Structure

```
lib/
├── main.dart                    # App initialization & Supabase setup
├── app/
│   └── view/
│       └── app.dart            # Main app widget with routing
├── pages/
│   ├── login_page.dart         # Email magic link authentication
│   └── account_page.dart       # User profile management
└── components/
    └── avatar.dart             # Profile photo upload widget
```

## Files Modified/Created

### ✅ Modified Files:
- `pubspec.yaml` - Added supabase_flutter & image_picker dependencies
- `lib/main.dart` - Added Supabase initialization
- `lib/app/view/app.dart` - Updated routing for auth flow
- `android/app/src/main/AndroidManifest.xml` - Added deep link configuration

### ✅ New Files Created:
- `lib/pages/login_page.dart` - Login page with magic link
- `lib/pages/account_page.dart` - User profile page
- `lib/components/avatar.dart` - Avatar upload component

## Key Features Explained

### Authentication Flow
- Uses **magic link** authentication (passwordless)
- User enters email → receives link → clicks link → authenticated
- Auth state is managed with Supabase's `onAuthStateChange` listener

### Row Level Security (RLS)
- Users can only read/write their own profile data
- Enforced at the database level for security
- No additional backend code needed

### Image Upload
- Images stored in Supabase Storage
- Generates signed URLs for secure access
- Automatically handles file extensions and timestamps

## Troubleshooting

### Deep Links Not Working
- Make sure you added the redirect URL in Supabase Dashboard
- Verify AndroidManifest.xml has the correct intent-filter
- Check that the scheme matches: `io.supabase.flutterquickstart`

### Package Errors
```bash
flutter clean
flutter pub get
```

### Build Errors
```bash
cd android
./gradlew clean
cd ..
flutter build apk
```

## Next Steps

- Add password reset functionality
- Implement social authentication (Google, Apple, etc.)
- Add email verification
- Create user search/directory features
- Add real-time presence indicators
- Implement user roles and permissions

## Resources

- [Supabase Flutter Documentation](https://supabase.com/docs/guides/getting-started/quickstarts/flutter)
- [Flutter Documentation](https://flutter.dev/docs)
- [Supabase Storage Docs](https://supabase.com/docs/guides/storage)
- [Row Level Security](https://supabase.com/docs/guides/auth/row-level-security)

## Support

For issues or questions:
- Check the [Supabase Community](https://github.com/supabase/supabase/discussions)
- Review Flutter documentation
- Check package documentation for supabase_flutter and image_picker

---

**Happy coding! 🚀**
