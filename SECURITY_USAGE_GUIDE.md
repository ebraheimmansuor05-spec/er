# 🔐 دليل الأمان والاستخدام

## 📖 دليل الاستخدام السريع

### استخدام SecureStorageService

#### 1. حفظ بيانات آمنة
```dart
import 'package:flutter_application_1/core/function/secure_storage_service.dart';

// حفظ التوكن
await SecureStorageService.saveAuthToken('your_token_here');

// حفظ البريد الإلكتروني
await SecureStorageService.saveUserEmail('user@example.com');

// حفظ معرف المستخدم
await SecureStorageService.saveUserId('user_123');
```

#### 2. قراءة البيانات الآمنة
```dart
// قراءة التوكن
final token = await SecureStorageService.getAuthToken();

// قراءة البريد الإلكتروني
final email = await SecureStorageService.getUserEmail();

// قراءة معرف المستخدم
final userId = await SecureStorageService.getUserId();

// التحقق من تسجيل الدخول
final isLoggedIn = await SecureStorageService.isUserLoggedIn();
```

#### 3. حذف البيانات الآمنة
```dart
// حذف التوكن فقط
await SecureStorageService.deleteAuthToken();

// حذف جميع البيانات الآمنة (عند تسجيل الخروج)
await SecureStorageService.deleteAllSecureData();
```

---

## 🔒 أفضل الممارسات الأمنية

### 1. حفظ الجلسات
```dart
// في login/signup success
await SecureStorageService.saveAuthToken(token);

// في splash/main.dart - التحقق من الجلسة
final isLoggedIn = await SecureStorageService.isUserLoggedIn();
if (isLoggedIn) {
  // توجيه للـ Home
} else {
  // توجيه للـ onboarding
}
```

### 2. تسجيل الخروج الآمن
```dart
// في logout
await SecureStorageService.deleteAllSecureData();
emit(AuthUnauthenticated());
// توجيه للـ login
```

### 3. حماية كلمات المرور
```dart
// ❌ لا تفعل هذا
String password = inputPassword;
await storage.write(key: 'password', value: password);

// ✅ افعل هذا بدلاً منه
String token = await loginAPI(email, password);
await SecureStorageService.saveAuthToken(token);
// لا تحفظ كلمة المرور أبداً
```

### 4. Validation قبل الحفظ
```dart
// ✅ دائماً تحقق من البيانات
if (email.isEmpty || !email.contains('@')) {
  showError('Invalid email');
  return;
}

if (password.length < 6) {
  showError('Password too short');
  return;
}

// فقط بعد التحقق، احفظ
await SecureStorageService.saveAuthToken(token);
```

---

## 🚀 التكامل مع Backend API

### مثال على login API:
```dart
Future<void> login({
  required String email,
  required String password,
}) async {
  emit(LoginLoading());
  
  try {
    // استدعاء API
    final response = await http.post(
      Uri.parse('https://your-api.com/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'email': email,
        'password': password,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final token = data['access_token'];
      
      // حفظ بآمان
      await SecureStorageService.saveAuthToken(token);
      await SecureStorageService.saveUserEmail(email);
      
      emit(LoginSuccess());
    } else {
      emit(LoginError('Invalid credentials'));
    }
  } catch (e) {
    emit(LoginError('Network error: ${e.toString()}'));
  }
}
```

---

## 🛡️ معايير الأمان

### مستويات التشفير:
| المنصة | الطريقة | المستوى |
|------|--------|--------|
| Android | AES-GCM-256 | عالي جداً |
| iOS | Keychain | عالي جداً |

### المفاتيح الآمنة:
```dart
static const _authTokenKey = 'auth_token';      // آمن - مشفر
static const _userEmailKey = 'user_email';      // آمن - مشفر
static const _userIdKey = 'user_id';            // آمن - مشفر
```

---

## ⚠️ حالات الخطأ والمعالجة

### معالجة أخطاء Secure Storage:
```dart
try {
  await SecureStorageService.saveAuthToken(token);
} catch (e) {
  // يمكن أن يحدث خطأ إذا كان الجهاز مقفول
  print('Error saving token: $e');
  // أظهر رسالة خطأ للمستخدم
}
```

### معالجة انتهاء الصلاحية:
```dart
Future<void> _refreshTokenIfNeeded() async {
  final token = await SecureStorageService.getAuthToken();
  
  if (token == null) {
    // لا توجد جلسة
    emit(AuthUnauthenticated());
    return;
  }
  
  // في تطبيق حقيقي، تحقق من صلاحية الـ token
  if (isTokenExpired(token)) {
    await SecureStorageService.deleteAuthToken();
    emit(AuthUnauthenticated());
  }
}
```

---

## 🧪 الاختبار

### اختبار Secure Storage:
```dart
void main() {
  group('SecureStorageService', () {
    test('save and retrieve token', () async {
      const token = 'test_token_123';
      
      // حفظ
      await SecureStorageService.saveAuthToken(token);
      
      // قراءة
      final retrieved = await SecureStorageService.getAuthToken();
      
      expect(retrieved, token);
    });

    test('delete token', () async {
      await SecureStorageService.deleteAuthToken();
      final token = await SecureStorageService.getAuthToken();
      
      expect(token, null);
    });
  });
}
```

---

## 📱 تطبيق عملي كامل

### مثال على flow كامل:

```
┌─────────────────────────────────────────┐
│ User opens app                          │
│ └─> Splash Screen                       │
│     └─> Check SecureStorage             │
│         ├─> Token found? YES            │
│         │   └─> Go to Home              │
│         └─> Token found? NO             │
│             └─> Go to Login/SignUp      │
└─────────────────────────────────────────┘

┌─────────────────────────────────────────┐
│ User clicks Login                       │
│ └─> Login Screen                        │
│     └─> Validate input                  │
│     └─> Call API                        │
│     └─> Save token securely             │
│     └─> Go to Home                      │
└─────────────────────────────────────────┘

┌─────────────────────────────────────────┐
│ User clicks Logout                      │
│ └─> Delete all secure data              │
│ └─> Go back to Login                    │
└─────────────────────────────────────────┘
```

---

## 📋 قائمة التحقق الأمنية

### قبل النشر على App Store/Play Store:

- [ ] تم إزالة جميع hardcoded credentials
- [ ] يتم حفظ التوكنات بآمان فقط
- [ ] كلمات المرور لا تُحفظ أبداً
- [ ] استخدام HTTPS فقط
- [ ] تم اختبار التوكنات المنتهية الصلاحية
- [ ] معالجة شاملة للأخطاء
- [ ] تسجيل خروج آمن
- [ ] بدون معلومات حساسة في Logs

---

## 🔗 الموارد والمراجع

- [Flutter Secure Storage](https://pub.dev/packages/flutter_secure_storage)
- [Flutter BLoC Pattern](https://bloclibrary.dev/)
- [OWASP Mobile Security](https://owasp.org/www-project-mobile-security/)

---

**تم الإنشاء:** 2026-03-11  
**الإصدار:** v1.0  
**الحالة:** ✅ مكتمل
