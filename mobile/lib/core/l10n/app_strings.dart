import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum AppDialect { msa, dz }

class LocaleController extends ChangeNotifier {
  static const _kDialect = 'ag_dialect';
  AppDialect _dialect = AppDialect.msa;

  AppDialect get dialect => _dialect;
  bool get isDarija => _dialect == AppDialect.dz;
  AppStrings get s => AppStrings(isDarija: isDarija);

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getString(_kDialect);
      if (saved == 'dz') {
        _dialect = AppDialect.dz;
        notifyListeners();
      }
    } catch (_) {}
  }

  Future<void> setDialect(AppDialect next) async {
    if (_dialect == next) return;
    _dialect = next;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kDialect, next == AppDialect.dz ? 'dz' : 'msa');
  }

  Future<void> toggle() =>
      setDialect(_dialect == AppDialect.msa ? AppDialect.dz : AppDialect.msa);
}

class AppStrings {
  const AppStrings({required this.isDarija});
  final bool isDarija;

  String t(String msa, String dz) => isDarija ? dz : msa;

  String get brand => 'دليلي الفلاحي';
  String get subtitle => t('مرشد الطماطم الذكي', 'معاونك الذكي في الطماطيش');
  String get langPill => t('فصحى · دارجة', 'دارجة · فصحى');
  String get splashFooter => t(
    'الجزائر · 58 ولاية · الفصحى والدارجة',
    'الدزاير · 58 ولاية · الفصحى والدارجة',
  );

  // Welcome
  String get heroTitle => t('مزرعتك،\nبذكاء ووضوح', 'بحيرتك،\nبالعقل والوضوح');
  String get heroSub => t(
    'قرارات السقي، كشف الأمراض، الحصاد، والجدوى لمحصول الطماطم — في مكان واحد هادئ.',
    'وقتاش تسقي، كشف أمراض الورق، نهار الجني، وحساب الربح تاع الطماطيش — كامل في بلاصة وحدة.',
  );
  String get serviceIrr => t('السقي', 'السقي');
  String get serviceDis => t('الأمراض', 'المرض');
  String get serviceFeas => t('الجدوى', 'الفايدة');
  String get pickLangTitle => t('اختر لغة التواصل المريحة لك', 'خيّر اللغة اللي تريحك');
  String get pickLangHint => t(
    'يمكنك تغييرها لاحقًا في أي وقت من الإعدادات',
    'تقدر تبدّلها وقت ما حبيت من البارامتر',
  );
  String get msaTitle => 'العربية الفصحى';
  String get msaSub => 'توصيات علمية دقيقة بلغة عربية واضحة';
  String get dzTitle => 'العامية الجزائرية (الدارجة)';
  String get dzSub => 'نصائح خفيفة وساهلة بالدارجة تاعنا';
  String get startNow => t('ابدأ الآن', 'ابدا درك');
  String get haveAccount => t('لدي حساب بالفعل؟', 'عندك حساب من قبل؟');
  String get signIn => t('تسجيل الدخول', 'دخول للحساب');

  // Sign In
  String get signInTitle => t('تسجيل الدخول', 'دخول للحساب');
  String get signInSub => t(
    'أهلًا بعودتك إلى مزرعة الطماطم الخاصة بك',
    'مرحبا بيك مرة أخرى في بحيرة الطماطيش تاعك',
  );
  String get email => t('البريد الإلكتروني', 'الإيميل (البريد)');
  String get emailHint => 'farmer@agriguide.dz';
  String get password => t('كلمة المرور', 'كلمة السر');
  String get passwordHint => '••••••••••';
  String get forgotLink => t('نسيت كلمة المرور؟', 'نسيت كلمة السر؟');
  String get loginBtn => t('دخول', 'ادخل');
  String get orWord => t('أو', 'ولا');
  String get googleContinue => t('المتابعة بحساب Google', 'كمّل بحساب Google');
  String get trustLine => t(
    'بيانات مزرعتك محفوظة ومشفّرة بالكامل',
    'معلومات بحيرتك راهي محمية ومخبّية مليح',
  );
  String get newFarmer => t('فلاح جديد؟', 'فلاح جديد معانا؟');
  String get createFree => t('إنشاء حساب مجاني', 'افتح حساب باطل');

  // Create Account (NO cultivation type per user directive!)
  String get signUpTitle => t('إنشاء حساب فلاح', 'افتح حساب فلاح');
  String get signUpSub => t(
    'أدخل بياناتك لتخصيص الطقس والتوصيات لولايتك',
    'عمّر معلوماتك باش نعطوك الطقس والنصائح على حساب ولايتك',
  );
  String get fullName => t('الاسم الكامل', 'الاسم واللقب');
  String get fullNameHint => t('محمد بن علي', 'محمد بن علي');
  String get wilayaLabel => t('الولاية (58 ولاية جزائرية)', 'الولاية (58 ولاية)');
  String get wilayaSearchHint => t('ابحث باسم الولاية أو الرقم...', 'قلّب باسم الولاية ولا الرقم...');
  String get passwordRule => t('8 أحرف على الأقل', '8 حروف على الأقل');
  String get signUpBtn => t('إنشاء الحساب', 'افتح الحساب');
  String get googleSignUp => t('التسجيل السريع بحساب Google', 'سجّل بالخف بحساب Google');

  // Forgot Password
  String get forgotTitle => t('استعادة كلمة المرور', 'رجّع كلمة السر');
  String get forgotSub => t(
    'أدخل بريدك الإلكتروني المسجّل وسنرسل لك رابطًا آمنًا لإعادة تعيين كلمة المرور فورًا.',
    'حطّ الإيميل اللي فتحت بيه الحساب وراح نبعثولك رابط باش تبدّل كلمة السر بالخف.',
  );
  String get sendReset => t('إرسال رابط الاستعادة', 'ابعثلي الرابط');
  String get forgotHint => t(
    'تفقّد مجلد الرسائل غير المرغوب فيها إن لم تجد الرابط.',
    'شوف علبة الرسائل المزعجة (Spam) إذا ما لقيتش الرابط.',
  );
  String get backLogin => t('العودة إلى تسجيل الدخول', 'ارجع للدخول');
  String get resetSentTitle => t('تم إرسال الرابط', 'تبعث الرابط');
  String get resetSentMsg => t(
    'تفقد بريدك الإلكتروني لإكمال إعادة تعيين كلمة المرور.',
    'شوف الإيميل تاعك باش تبدّل كلمة السر.',
  );

  // Validation
  String get errEmail => t('يرجى إدخال بريد إلكتروني صحيح', 'دخّل إيميل صحيح من فضلك');
  String get errPassword => t('كلمة المرور يجب أن تكون 8 أحرف على الأقل', 'كلمة السر لازم 8 حروف على الأقل');
  String get errName => t('يرجى إدخال الاسم الكامل', 'دخّل الاسم واللقب');

  // Settings Sheet
  String get settingsTitle => t('متغيرات المظهر والإعدادات', 'إعدادات الشكل والألوان');
  String get settingsSub => t(
    'كل تغيير هنا يتطبّق فورًا ويُحفظ تلقائيًا',
    'كل حاجة تبدّلها تبان درك وتتخبّى وحدها',
  );
  String get secPalette => t('لوحة الألوان (Muted)', 'الألوان الهادية');
  String get secCustomAccent => t('درجة الأخضر الأساسي', 'درجة اللون الخضر');
  String get secFonts => t('الخطوط المعتمدة', 'الخطوط');
  String get secEffects => t('اللمسات البصرية', 'اللمسات الخفيفة');
  String get smokeLabel => t('شدّة السموك جرادينت', 'خفّة السموك جرادينت');
  String get cornersLabel => t('أشكال الزوايا الخفيفة', 'أشكال الزوايا');
  String get langLabel => t('اللغة / اللهجة', 'اللغة / اللهجة');
  String get resetDefaults => t('إعادة الضبط', 'رجّع الافتراضي');
  String get done => t('تم', 'خلاص');

  // Preview Home after auth
  String get welcomeBack => t('مرحبًا بك في دليلي الفلاحي', 'مرحبا بيك في دليلي الفلاحي');
  String get authSuccessSub => t(
    'تم إكمال مرحلة البداية والمصادقة بنجاح. الخطوة القادمة هي تصميم وبرمجة الرئيسية والخدمات الـ 5 للطماطم.',
    'كمّلنا شاشات الدخول بنجاح. الخطوة الجاية نصممو ونخدمو الرئيسية وخدمات الطماطيش في خمسة.',
  );
  String get modePreview => t('وضع المعاينة (قبل ربط Firebase)', 'وضع المعاينة (قبل ربط Firebase)');
  String get openSettings => t('تجربة متغيرات المظهر', 'جرّب تبديل الألوان والخطوط');
  String get signOut => t('تسجيل الخروج والعودة', 'اخرج وارجع للبداية');
}
