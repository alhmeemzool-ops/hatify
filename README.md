# Hatify 🇸🇩📱

سوق إعلانات مبوبة للهواتف في السودان، Android أولاً.

## ما تم بناؤه
- واجهة Dark/Gold عربية.
- تسجيل دخول برقم الهاتف وOTP عبر Firebase Auth.
- 18 ولاية ومدن رئيسية.
- نشر إعلان حتى 6 صور.
- Firestore للإعلانات والمستخدمين والتقارير.
- Firebase Storage للصور.
- بحث وماركة وولاية.
- تفاصيل الإعلان.
- اتصال وواتساب خارج التطبيق.
- إعلاناتي: تم البيع/الحذف.
- قواعد Firestore وStorage مبدئية.

## التشغيل
1. ثبّت Flutter وAndroid Studio.
2. داخل المشروع:
   ```bash
   flutter pub get
   dart pub global activate flutterfire_cli
   firebase login
   flutterfire configure
   ```
3. اختر مشروع Firebase والمنصة Android. سيُنشئ FlutterFire ملف `lib/firebase_options.dart` الصحيح. هذه هي الطريقة الموصى بها في توثيق Firebase الرسمي. 
4. في Firebase Console فعّل Phone Authentication وCloud Firestore وStorage.
5. انشر قواعد `firebase/firestore.rules` و`firebase/storage.rules`.
6. شغّل:
   ```bash
   flutter run
   ```

## ملاحظات قبل الإطلاق
- إعداد Firebase الحقيقي لا يمكن تضمينه بدون مشروعك وملف الإعداد الخاص بك.
- يجب ضبط Phone Auth واختبار أرقام الاختبار في Firebase قبل الإنتاج.
- لا تجمع صورة الهوية الوطنية في النسخة الأولى إلا بعد تحديد سياسة خصوصية، مدة الاحتفاظ، صلاحيات الوصول، والأساس القانوني لذلك.
- WhatsApp هنا يفتح تطبيق واتساب خارج Hatify؛ لا توجد رسائل داخلية.
- Firestore قد يحتاج Indexes إضافية عند توسيع الفلاتر.

## الخطوة التالية للإنتاج
Admin Dashboard، التقييمات، المفضلة، الإشعارات، التحقق التجاري، مكافحة الإعلانات المكررة، وتحسين الصور.
