# 🚀 User Management App - Flutter & Supabase

A complete Flutter application demonstrating **user authentication**, **profile management**, and **file storage** using Supabase as the backend.

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Supabase](https://img.shields.io/badge/Supabase-3ECF8E?style=for-the-badge&logo=supabase&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)

## ✨ Features

- 🔐 **Magic Link Authentication** - Passwordless email authentication
- 👤 **User Profiles** - Create and update user information
- 📸 **Profile Photos** - Upload and display avatars
- 🔒 **Row Level Security** - Database-level security
- 💾 **Cloud Storage** - Supabase Storage integration
- 🎨 **Modern UI** - Clean, dark-themed interface

## 📸 Screenshots

```
[Login Page]     [Profile Page]     [Upload Avatar]
     │                 │                    │
     ▼                 ▼                    ▼
  Sign In          Profile Info        Photo Gallery
```

## 🏗️ Architecture

```
lib/
├── main.dart              # App initialization
├── app/view/app.dart      # Main app widget
├── pages/
│   ├── login_page.dart    # Authentication
│   └── account_page.dart  # Profile management
└── components/
    └── avatar.dart        # Image upload widget
```

## 🚀 Quick Start

### 1️⃣ Prerequisites

- Flutter SDK (>=3.0.0)
- Dart SDK (>=2.18.0)
- Supabase account
- Android Studio / VS Code

### 2️⃣ Supabase Setup

1. **Create a Supabase project** at [supabase.com](https://supabase.com)

2. **Run the database schema**:
   - Open SQL Editor in Supabase Dashboard
   - Copy and run the SQL from `supabase_schema.sql`

3. **Create Storage Bucket**:
   - Go to Storage → Create bucket
   - Name: `avatars`
   - Make it public

4. **Configure Deep Links**:
   - Go to Authentication → URL Configuration
   - Add redirect URL: `io.supabase.flutterquickstart://login-callback/`

5. **Get API Credentials**:
   - Go to Settings → API
   - Copy Project URL and anon key

### 3️⃣ Configure the App

Edit `lib/main.dart` and update:

```dart
await Supabase.initialize(
  url: 'YOUR_SUPABASE_URL',
  anonKey: 'YOUR_SUPABASE_ANON_KEY',
);
```

See `SUPABASE_CONFIG.dart` for detailed instructions.

### 4️⃣ Install Dependencies

```bash
flutter pub get
```

### 5️⃣ Run the App

```bash
# Android/iOS
flutter run

# Web
flutter run -d chrome

# Web with local server
flutter run -d web-server --web-hostname localhost --web-port 3000
```

## 📦 Dependencies

```yaml
dependencies:
  flutter: sdk
  supabase_flutter: ^2.0.0  # Supabase integration
  image_picker: ^1.0.5       # Image selection
  dio: ^5.4.0                # HTTP client
  flutter_riverpod: ^2.4.9   # State management
```

## 🔧 Configuration Files

| File | Purpose |
|------|---------|
| `SUPABASE_SETUP_GUIDE.md` | Complete setup instructions |
| `supabase_schema.sql` | Database schema & policies |
| `SUPABASE_CONFIG.dart` | Configuration reference |
| `android/app/src/main/AndroidManifest.xml` | Deep links setup |

## 🎯 How It Works

### Authentication Flow

1. User enters email
2. Supabase sends magic link
3. User clicks link in email
4. App receives deep link callback
5. User is authenticated

### Profile Management

1. Fetch user profile from database
2. Display current information
3. User updates fields
4. Save changes to Supabase

### Avatar Upload

1. User selects image from gallery
2. Image is compressed and uploaded to Storage
3. Signed URL is generated
4. Profile is updated with avatar URL

## 🔒 Security

- ✅ **Row Level Security** enabled on all tables
- ✅ **Secure Storage** with access policies
- ✅ **Auth State Management** with Supabase
- ✅ **Public anon key** safe for client apps
- ❌ **Never expose** service_role key

## 📱 Platform Support

| Platform | Status | Notes |
|----------|--------|-------|
| Android | ✅ Ready | Deep links configured |
| iOS | ⚠️ Manual Setup | Add Info.plist entries |
| Web | ✅ Ready | No extra config needed |
| macOS | ⚠️ Not tested | Should work with setup |
| Windows | ⚠️ Not tested | Should work with setup |
| Linux | ⚠️ Not tested | Should work with setup |

## 🐛 Troubleshooting

### Deep Links Not Working

```bash
# Verify AndroidManifest.xml has intent-filter
# Check redirect URL in Supabase Dashboard
# Ensure scheme matches: io.supabase.flutterquickstart
```

### Build Errors

```bash
flutter clean
flutter pub get
flutter run
```

### Image Picker Issues

Add permissions to AndroidManifest.xml (already done):
```xml
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE"/>
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE"/>
<uses-permission android:name="android.permission.CAMERA"/>
```

## 📚 Database Schema

```sql
profiles
├── id (uuid, primary key)
├── updated_at (timestamp)
├── username (text)
├── website (text)
└── avatar_url (text)
```

## 🎨 UI Theme

- **Color Scheme**: Dark theme with green accents
- **Primary Color**: Green (#4CAF50)
- **Button Styles**: Elevated buttons with rounded corners
- **Input Fields**: Material design text fields

## 🔄 State Management

This app demonstrates two approaches:
1. **Local State** - Using StatefulWidget for UI state
2. **Riverpod** - Already integrated for task management

## 📈 Future Enhancements

- [ ] Password reset functionality
- [ ] Social authentication (Google, Apple)
- [ ] Email verification
- [ ] User search/directory
- [ ] Real-time presence
- [ ] User roles & permissions
- [ ] Dark/Light theme toggle
- [ ] Multi-language support

## 📖 Documentation

- [Supabase Setup Guide](./SUPABASE_SETUP_GUIDE.md) - Complete setup instructions
- [Database Schema](./supabase_schema.sql) - SQL schema with comments
- [Config Reference](./SUPABASE_CONFIG.dart) - Configuration guide

## 🤝 Contributing

Feel free to:
- Report bugs
- Suggest features
- Submit pull requests
- Improve documentation

## 📄 License

This project is for educational purposes. Feel free to use and modify.

## 🔗 Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Supabase Documentation](https://supabase.com/docs)
- [Supabase Flutter Client](https://supabase.com/docs/reference/dart/introduction)
- [Image Picker Package](https://pub.dev/packages/image_picker)
- [Row Level Security Guide](https://supabase.com/docs/guides/auth/row-level-security)

## 💡 Tips

1. **Always test authentication** with a real email
2. **Check spam folder** for magic link emails
3. **Use Supabase logs** to debug API calls
4. **Enable RLS** on all tables for security
5. **Test on real devices** for image picker

## ⚠️ Important Notes

- Replace `YOUR_SUPABASE_URL` and `YOUR_SUPABASE_ANON_KEY` in `lib/main.dart`
- Run `flutter pub get` after cloning
- Set up Supabase project before running the app
- Magic links expire after a certain time
- Test deep links on real devices for best results

## 🎓 Learning Objectives

By studying this project, you'll learn:
- ✅ Supabase authentication integration
- ✅ Database operations with Supabase
- ✅ File upload with Supabase Storage
- ✅ Deep linking in Flutter
- ✅ State management with StatefulWidget
- ✅ Form handling and validation
- ✅ Image selection and upload
- ✅ Row Level Security implementation

---

**Made with ❤️ using Flutter & Supabase**

For questions or issues, refer to the documentation or check the Supabase community.
