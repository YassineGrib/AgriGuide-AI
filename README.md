# دليلي الفلاحي — AgriGuide AI

تطبيق ذكي لدعم قرارات مزارعي **الطماطم في الجزائر** (الحقلية المفتوحة والبيوت البلاستيكية)، بواجهة **العربية الفصحى والعامية الجزائرية (الدارجة)** عبر جميع ولايات الجزائر الـ 58.

---

## 1. المعمارية المتفق عليها
- **التخصص الزراعي:** محصول **الطماطم فقط** في الجزائر (حقلي مفتوح + بيت بلاستيكي/صوبة، وأصناف مثل `Rio Grande`, `Heinz`, `Toufan`, `Sahel`, الكرزية).
- **تطبيق الهاتف (`mobile/`):** **Flutter** (Android / iOS / Web) مع **Firebase Auth** (بريد/كلمة مرور + Google Sign-In) و**Firebase Storage** لصور الأمراض.
- **الويب والخلفية (`web/` — الخطوة القادمة):** مشروع **Next.js** واحد يضم:
  - `/` صفحة الهبوط (Landing Page) مع رابط تحميل APK
  - `/admin` لوحة التحكم (إحصائيات، إدارة المستخدمين، المحتوى الزراعي، مراجعة التشخيصات، تنبيهات جماعية حسب الولاية)
  - `/api/v1/*` API Routes مع **Firebase Admin SDK** وطبقة AI مرنة (**Gemini** افتراضيًا و**OpenAI** بديلًا عبر `.env`) و**Open-Meteo** للطقس.
- **الخدمات الذكية الـ 5:**
  1. السقي (FAO-56)
  2. كشف أمراض الطماطم من الصور (Vision AI + التحقق الميداني والعلاج)
  3. تحديد وقت الحصاد الأمثل (GDD + تنبيهات محلية `flutter_local_notifications`)
  4. تقدير المردودية والإنتاج (طن / طن لكل هكتار)
  5. الجدوى الاقتصادية (بالدينار الجزائري + نقل الإنتاج تلقائيًا + تصدير PDF عربي)
- **وحدات إضافية متفق عليها:** إدارة المزرعة والحقول، مساعد زراعي بالدردشة (Chatbot) مرتبط بسياق المزرعة، وتخزين مؤقت (Offline Cache).

---

## 2. قواعد التصميم المعتمدة (UI/UX v2 — Muted Apple-Flat)
المصدر الموحّد للمتغيرات: [`design/tokens.json`](design/tokens.json) وملف التصميم القابل للتعديل: [`design/agriguide-splash-auth.figcraft`](design/agriguide-splash-auth.figcraft).

- **ألوان هادئة مطفية (Muted):** 4 لوحات ألوان قابلة للتبديل مباشرة من الإعدادات (`agrivision_emerald` الافتراضي `#F4F5F3` / `#3B6E52` / `#B85645`، `tebessa_terracotta`، `apple_pure_slate`، و`obsidian_grove` الليلي الهادئ).
- **الخطوط (Variables):** 3 خيارات قابلة للتبديل (`Cairo + Amiri` الافتراضي، `Cairo Pure`، و`Amiri Editorial`). جميع الخطوط مضمّنة محليًا داخل `mobile/assets/fonts/`.
- **أيقونات Phosphor Light عائمة بدون خلفية:** مضمّنة مباشرة عبر `mobile/assets/fonts/Phosphor-Light.ttf` و[`mobile/lib/shared/widgets/app_icons.dart`](mobile/lib/shared/widgets/app_icons.dart) (متوافقة مع Flutter 3.50 بدون توريث `IconData`). **ممنوع** وضع أي مربع أو دائرة أو خلفية حول الأيقونات أو الشعار.
- **اللوغو:** أيقونة `PhosphorIconsLight.leaf` وحدها فقط (بدون أي إطار أو شكل).
- **الزخرفة:** سموك جرادينت خفيف + أقواس رفيعة منبثقة من **زوايا الشاشة فقط** (تم حذف المربع/المعيّن في وسط `Splash` وبطاقة `Welcome`، وحذف الإطار المزدوج حول أيقونة المفتاح في `Forgot Password`).
- **نماذج المصادقة شفافة:** لا توجد بطاقة بيضاء تغلّف حقول الإدخال في `Sign In` و`Create Account` و`Forgot Password`.
- **إنشاء الحساب:** بدون حقل «نمط الزراعة» (سيُضاف لاحقًا في وحدة المزرعة والحقول).
- **زر Google:** باللون الأحمر المطفي (`tokens.googleRed`: `#B94A3E` فاتح / `#C75C50` داكن) مع نص وأيقونة بيضاء عائمة.

---

## 3. التقدم الحالي والخطوة القادمة
- ✅ **مكتمل (المرحلة 1 — Splash & Auth):**
  - `design/agriguide-splash-auth.figcraft` (v2 Muted — 5 شاشات، 17 متغيرًا متعدد الأوضاع) + صور المعاينة في `design/renders/`
  - `design/tokens.json` (v2.0.0)
  - `firebase/` (`firestore.rules`, `firestore.indexes.json`, `storage.rules`)
  - `mobile/` تطبيق Flutter الفعلي لشاشات **Splash**، **Welcome & Dialect**، **Sign In**، **Create Account** (مع منتقي 58 ولاية جزائرية)، **Forgot Password**، **ThemeSettingsSheet** الحيّ، واختبارات الوحدة/الواجهة (`7/7` ناجحة) + بناء APK موقّع (`v0.1.0-preview`).
- ⏭️ **الخطوة القادمة (المرحلة 2):**
  - تصميم وبرمجة **الشاشة الرئيسية (Home) + إدارة المزرعة والحقول (Plots) + الطقس (Open-Meteo) + الخدمات الذكية الـ 5 للطماطم** بنفس نظام المتغيرات والهدوء البصري.
  - بعدها بناء **`web/`** (Next.js Landing + Admin Dashboard + `/api/v1/*`) وربط **Firebase** و**Gemini/OpenAI**.

---

## 4. التشغيل المحلي على حاسوبك (مع هاتف Samsung وFigCraft Desktop)

```bash
git clone https://github.com/YassineGrib/AgriGuide-AI.git
cd AgriGuide-AI/mobile
flutter pub get
flutter run   # يشغّل التطبيق مباشرة على هاتفك Samsung عبر USB مع Hot Reload
```

- لتشغيل المعاينة على الويب محليًا: `flutter run -d chrome`
- لفتح ملف التصميم وتعديله: افتح `design/agriguide-splash-auth.figcraft` ببرنامج **FigCraft Desktop**.
- **عند الفتح في Antigravity Desktop:** افتح مجلد `AgriGuide-AI` وقل للوكيل المحلي: *«اقرأ README.md وشغّل التطبيق على هاتفي Samsung وافتح ملف design/agriguide-splash-auth.figcraft في FigCraft»*.
- **ملاحظة Gradle/Android:** يتطلب المشروع `compileSdk = 36` (مضبوط مسبقًا في `mobile/android/app/build.gradle.kts`) و`minSdk = 23`. يُطبَّق `com.google.gms.google-services` تلقائيًا بمجرد وضع `mobile/android/app/google-services.json` عند ربط Firebase.
