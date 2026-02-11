# دليل استخدام OTP Page (الصفحة الكاملة)

## الانتقال إلى صفحة OTP الكاملة

### الطريقة الأساسية:

```dart
import 'package:test_package_app/test_package_app.dart';

// الانتقال إلى صفحة OTP
OtpPage.navigate(
  context: context,
  title: 'Verify Your Account',
  subtitle: 'Enter the verification code',
  apiBaseUrl: 'https://msgly.online',
  apiKey: 'your-api-key',
  onCompleted: (otp) {
    print('OTP entered: $otp');
    // معالجة OTP
  },
);
```

### مع إضافة شعار التطبيق:

```dart
OtpPage.navigate(
  context: context,
  title: 'Verify Your Account',
  subtitle: 'Enter the verification code',
  logo: Image.asset('assets/logo.png'), // أو أي Widget آخر
  logoHeight: 100,
  logoWidth: 100,
  apiBaseUrl: 'https://msgly.online',
  apiKey: 'your-api-key',
  onCompleted: (otp) {
    // معالجة OTP
  },
);
```

### مع تخصيص كامل (ألوان، خطوط، شعار):

```dart
OtpPage.navigate(
  context: context,
  title: 'أدخل رمز التحقق',
  subtitle: 'سيتم إرسال رمز التحقق إلى رقم هاتفك',
  
  // الشعار
  logo: Container(
    padding: EdgeInsets.all(16),
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [Colors.blue.shade400, Colors.blue.shade600],
      ),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Icon(Icons.verified_user, size: 50, color: Colors.white),
  ),
  logoHeight: 120,
  logoWidth: 120,
  
  // الألوان
  backgroundColor: Colors.white,
  primaryColor: Colors.blue,
  textColor: Colors.black87,
  borderColor: Colors.grey.shade300,
  filledBorderColor: Colors.blue,
  buttonBackgroundColor: Colors.blue,
  buttonTextColor: Colors.white,
  appBarColor: Colors.blue,
  appBarTextColor: Colors.white,
  
  // الخطوط
  fontFamily: 'Cairo', // أو أي خط آخر
  
  // API
  apiBaseUrl: 'https://msgly.online',
  apiKey: 'your-api-key',
  showPhoneInput: true,
  autoSendOtp: true,
  
  // Callback
  onCompleted: (otp) {
    print('OTP: $otp');
  },
);
```

## المميزات الإضافية في الصفحة الكاملة:

### 1. AppBar قابل للتخصيص:
```dart
appBarTitle: 'التحقق من الهوية',
appBarColor: Colors.blue,
appBarTextColor: Colors.white,
showBackButton: true, // إظهار/إخفاء زر الرجوع
backButtonIcon: Icons.arrow_back_ios, // تخصيص أيقونة الرجوع
```

### 2. تخصيص الخطوط:
```dart
fontFamily: 'Roboto', // أو 'Cairo' للعربية
titleStyle: TextStyle(
  fontSize: 28,
  fontWeight: FontWeight.bold,
  fontFamily: 'Cairo',
),
subtitleStyle: TextStyle(
  fontSize: 16,
  fontFamily: 'Cairo',
),
```

### 3. الحصول على قيمة OTP:
```dart
final otp = await OtpPage.navigate(
  context: context,
  title: 'Enter OTP',
  // ... باقي الإعدادات
);

if (otp != null) {
  print('User entered: $otp');
} else {
  print('User cancelled');
}
```

## الفرق بين OtpPage و OtpBottomSheet:

| الميزة | OtpPage | OtpBottomSheet |
|--------|---------|----------------|
| العرض | صفحة كاملة | Bottom Sheet |
| AppBar | ✅ متاح | ❌ غير متاح |
| الشعار | ✅ متاح | ❌ غير متاح |
| تخصيص الخطوط | ✅ متاح | ✅ متاح |
| الانتقال | `Navigator.push` | `showModalBottomSheet` |

## مثال كامل:

```dart
ElevatedButton(
  onPressed: () {
    OtpPage.navigate(
      context: context,
      title: 'Verify Your Account',
      subtitle: 'Enter the code sent to your phone',
      logo: Image.asset('assets/logo.png'),
      logoHeight: 100,
      logoWidth: 100,
      apiBaseUrl: 'https://msgly.online',
      apiKey: 'your-api-key',
      primaryColor: Colors.blue,
      appBarColor: Colors.blue,
      appBarTextColor: Colors.white,
      fontFamily: 'Roboto',
      onCompleted: (otp) {
        Navigator.pop(context); // إغلاق الصفحة
        // معالجة OTP
        verifyOtp(otp);
      },
    );
  },
  child: Text('Verify OTP'),
)
```

## ملاحظات مهمة:

1. **الانتقال**: استخدم `OtpPage.navigate()` للانتقال إلى الصفحة
2. **العودة**: يمكن للمستخدم العودة باستخدام زر الرجوع أو `Navigator.pop()`
3. **القيمة**: يمكن الحصول على قيمة OTP من `onCompleted` أو من قيمة `Future` التي ترجعها `navigate()`
4. **الشعار**: يمكن استخدام أي Widget كشعار (Image, Icon, Container, إلخ)
