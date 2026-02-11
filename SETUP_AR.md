# دليل الإعداد السريع

## رفع المشروع على GitHub

### الخطوات:

1. **أنشئ مستودع جديد على GitHub**
   - اذهب إلى https://github.com/new
   - اختر اسم للمستودع (مثلاً: `otp-bottom-sheet`)
   - اختر Public أو Private
   - **لا** تضع علامة على "Initialize with README"
   - انقر "Create repository"

2. **في Terminal، نفذ الأوامر التالية:**

```bash
# انتقل إلى مجلد المشروع
cd "f:\test componenet\test_package_app"

# تهيئة Git
git init

# إضافة جميع الملفات
git add .

# عمل commit أولي
git commit -m "Initial commit: OTP Bottom Sheet Package"

# إضافة رابط المستودع (استبدل YOUR_USERNAME و REPO_NAME)
git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git

# تغيير اسم الفرع
git branch -M main

# رفع المشروع
git push -u origin main
```

3. **تحديث README.md**
   - افتح `README.md`
   - ابحث عن `your-username/test_package_app`
   - استبدله باسم المستودع الحقيقي

## تجربة المثال

```bash
# انتقل إلى مجلد المثال
cd example

# تثبيت الحزم
flutter pub get

# تشغيل التطبيق
flutter run
```

## استخدام الحزمة في مشروع آخر

أضف في `pubspec.yaml`:

```yaml
dependencies:
  test_package_app:
    git:
      url: https://github.com/YOUR_USERNAME/REPO_NAME.git
      ref: main
```

ثم نفذ:
```bash
flutter pub get
```

## الملفات المهمة

- `lib/otp_bottom_sheet.dart` - المكوّن الرئيسي
- `example/lib/main.dart` - مثال الاستخدام
- `README.md` - التوثيق الكامل
- `CHANGELOG.md` - سجل التغييرات

## الدعم

إذا واجهت أي مشاكل، افتح Issue على GitHub.
