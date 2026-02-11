# إعداد GitHub للمشروع

## خطوات رفع المشروع على GitHub

### 1. إنشاء مستودع جديد على GitHub

1. اذهب إلى [GitHub](https://github.com)
2. انقر على زر "New repository" أو "New"
3. أدخل اسم المستودع (مثلاً: `otp-bottom-sheet`)
4. اختر Public أو Private
5. **لا** تضع علامة على "Initialize this repository with a README"
6. انقر على "Create repository"

### 2. تهيئة Git في المشروع المحلي

افتح Terminal في مجلد المشروع وقم بتنفيذ الأوامر التالية:

```bash
# تهيئة Git
git init

# إضافة جميع الملفات
git add .

# عمل commit أولي
git commit -m "Initial commit: OTP Bottom Sheet Package"

# إضافة remote repository (استبدل YOUR_USERNAME و REPO_NAME بالقيم الصحيحة)
git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git

# دفع التغييرات إلى GitHub
git branch -M main
git push -u origin main
```

### 3. مثال كامل للأوامر

```bash
cd "f:\test componenet\test_package_app"

# تهيئة Git
git init

# إضافة جميع الملفات
git add .

# عمل commit
git commit -m "Initial commit: OTP Bottom Sheet Package with API integration"

# إضافة remote (استبدل بالقيم الصحيحة)
git remote add origin https://github.com/YOUR_USERNAME/otp-bottom-sheet.git

# تغيير اسم الفرع إلى main
git branch -M main

# رفع المشروع
git push -u origin main
```

### 4. تحديث README.md

تأكد من تحديث رابط GitHub في ملف `README.md`:

```yaml
dependencies:
  test_package_app:
    git:
      url: https://github.com/YOUR_USERNAME/REPO_NAME.git
      ref: main
```

### 5. إضافة Tags للإصدارات

عند إصدار نسخة جديدة:

```bash
# إنشاء tag للإصدار
git tag -a v0.0.1 -m "Version 0.0.1: Initial release"

# رفع tags
git push origin v0.0.1
```

### 6. تحديثات مستقبلية

عند إجراء تغييرات:

```bash
# إضافة التغييرات
git add .

# عمل commit
git commit -m "Description of changes"

# رفع التغييرات
git push origin main
```

## ملاحظات مهمة

- تأكد من أن ملف `.gitignore` موجود ويحتوي على الملفات المطلوب تجاهلها
- لا ترفع `pubspec.lock` في packages (يتم تجاهله تلقائياً)
- تأكد من تحديث `CHANGELOG.md` عند إصدار نسخة جديدة
- أضف وصف واضح في README.md

## استخدام الحزمة من GitHub

بعد رفع المشروع، يمكن استخدامه في `pubspec.yaml`:

```yaml
dependencies:
  test_package_app:
    git:
      url: https://github.com/YOUR_USERNAME/REPO_NAME.git
      ref: main  # أو اسم الفرع/التاغ
```
