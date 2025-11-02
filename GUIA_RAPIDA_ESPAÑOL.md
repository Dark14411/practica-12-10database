# 🚀 Guía Rápida - User Management App

## 📋 Pasos para Configurar

### 1. Ejecutar SQL en Supabase

1. Ve a tu Dashboard de Supabase: https://supabase.com/dashboard
2. Abre tu proyecto
3. Ve a **SQL Editor** (en el menú lateral)
4. Haz clic en **"New Query"**
5. Abre el archivo `EJECUTAR_EN_SUPABASE.sql`
6. Copia TODO el contenido del archivo
7. Pégalo en el SQL Editor
8. Haz clic en **"RUN"** o presiona `Ctrl + Enter`
9. Espera a que termine (deberías ver "Success" sin errores)

### 2. Verificar Storage Bucket

1. En tu Dashboard de Supabase, ve a **Storage**
2. Deberías ver un bucket llamado `avatars`
3. Haz clic en los 3 puntos al lado del bucket
4. Si no dice "Public", haz clic en **"Make public"**
5. Verifica que aparezca la insignia naranja "Public"

### 3. Configurar URL de Redirección

1. En tu Dashboard, ve a **Authentication** → **URL Configuration**
2. En la sección "Redirect URLs", agrega:
   ```
   io.supabase.flutterquickstart://login-callback/
   ```
3. Haz clic en **"Save"** o **"Add URL"**

### 4. Instalar Dependencias de Flutter

Abre una terminal en la carpeta del proyecto y ejecuta:

```bash
flutter pub get
```

### 5. Ejecutar la App

```bash
flutter run
```

O si quieres ejecutar en web:

```bash
flutter run -d chrome
```

## ✅ Verificación

Tu archivo `lib/main.dart` ya está configurado con tus credenciales:
- **URL**: https://tradrpzmbypbnshjuxxj.supabase.co
- **Anon Key**: Ya configurada ✓

## 🧪 Probar la App

1. **Iniciar Sesión**:
   - Ingresa tu email
   - Haz clic en "Send Magic Link"
   - Revisa tu correo electrónico
   - Haz clic en el enlace del email
   - Serás redirigido automáticamente a la app

2. **Actualizar Perfil**:
   - Ingresa tu nombre de usuario
   - Ingresa tu sitio web (opcional)
   - Haz clic en "Update"

3. **Subir Avatar**:
   - Haz clic en "Upload"
   - Selecciona una imagen de tu galería
   - Espera a que se suba
   - ¡Verás tu imagen en el perfil!

4. **Cerrar Sesión**:
   - Haz clic en "Sign Out"
   - Volverás a la pantalla de login

## 📱 Estructura del Proyecto

```
lib/
├── main.dart                  ← Inicialización y credenciales
├── app/view/app.dart         ← Widget principal con routing
├── pages/
│   ├── login_page.dart       ← Página de login
│   └── account_page.dart     ← Página de perfil
└── components/
    └── avatar.dart           ← Componente de subida de imagen
```

## 🐛 Solución de Problemas

### Si el login no funciona:
- Verifica tu conexión a internet
- Revisa que las credenciales sean correctas en `main.dart`
- Verifica que el proyecto de Supabase esté activo

### Si los deep links no funcionan:
- Asegúrate de haber agregado la URL de redirección en Supabase
- Verifica que `AndroidManifest.xml` tenga la configuración correcta
- Intenta hacer clic en el enlace de nuevo

### Si no se sube la imagen:
- Verifica que el bucket `avatars` exista y sea público
- Asegúrate de haber ejecutado todo el SQL correctamente
- Revisa los permisos de la app para acceder a la galería

## 📚 Archivos Importantes

| Archivo | Descripción |
|---------|-------------|
| `EJECUTAR_EN_SUPABASE.sql` | ⭐ Script SQL principal - ¡Ejecuta este primero! |
| `lib/main.dart` | Configuración de Supabase (ya configurado) |
| `lib/pages/login_page.dart` | Página de autenticación |
| `lib/pages/account_page.dart` | Página de perfil de usuario |
| `lib/components/avatar.dart` | Widget de subida de fotos |
| `QUICKSTART_CHECKLIST.md` | Lista de verificación detallada |
| `USER_MANAGEMENT_README.md` | Documentación completa |

## 🎯 Resumen Rápido

1. ✅ Ejecuta `EJECUTAR_EN_SUPABASE.sql` en el SQL Editor
2. ✅ Verifica que el bucket `avatars` sea público
3. ✅ Agrega la URL de redirección en Authentication
4. ✅ Ejecuta `flutter pub get`
5. ✅ Ejecuta `flutter run`
6. ✅ ¡Prueba la app con tu email!

## 💡 Comandos Útiles

```bash
# Instalar dependencias
flutter pub get

# Limpiar proyecto
flutter clean

# Ejecutar en Android/iOS
flutter run

# Ejecutar en Chrome
flutter run -d chrome

# Ver dispositivos disponibles
flutter devices

# Verificar configuración de Flutter
flutter doctor
```

## 🔐 Credenciales Configuradas

Tu app ya está configurada con:
- **Project URL**: https://tradrpzmbypbnshjuxxj.supabase.co
- **Anon Key**: Configurada en `main.dart`
- **Deep Link**: io.supabase.flutterquickstart://login-callback/

## 📞 ¿Necesitas Ayuda?

- Revisa `QUICKSTART_CHECKLIST.md` para una guía paso a paso
- Lee `USER_MANAGEMENT_README.md` para documentación completa
- Verifica los logs de Supabase en el Dashboard
- Revisa los errores en la consola de Flutter

---

**¡Tu app está lista para funcionar! 🎉**

Solo ejecuta el SQL, instala las dependencias y corre la app.
