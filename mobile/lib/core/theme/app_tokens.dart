import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Immutable muted color palette definition (mirrored 1:1 from design/tokens.json v2).
class AppColorPalette {
  const AppColorPalette({
    required this.id,
    required this.nameAr,
    required this.nameDz,
    required this.nameEn,
    required this.isDark,
    required this.bgCanvas,
    required this.bgSurface,
    required this.bgSubtle,
    required this.primary,
    required this.primaryDeep,
    required this.primaryInk,
    required this.accentTomato,
    required this.googleRed,
    required this.accentAmber,
    required this.inkPrimary,
    required this.inkSecondary,
    required this.inkMuted,
    required this.borderHairline,
    required this.cornerStroke,
  });

  final String id;
  final String nameAr;
  final String nameDz;
  final String nameEn;
  final bool isDark;
  final Color bgCanvas;
  final Color bgSurface;
  final Color bgSubtle;
  final Color primary;
  final Color primaryDeep;
  final Color primaryInk;
  final Color accentTomato;
  final Color googleRed;
  final Color accentAmber;
  final Color inkPrimary;
  final Color inkSecondary;
  final Color inkMuted;
  final Color borderHairline;
  final Color cornerStroke;

  String labelFor(bool isDarija) => isDarija ? nameDz : nameAr;

  static const agrivisionEmerald = AppColorPalette(
    id: 'agrivision_emerald',
    nameAr: 'أخضر هادئ (المرجع)',
    nameDz: 'خضر هادي',
    nameEn: 'Muted Sage Emerald',
    isDark: false,
    bgCanvas: Color(0xFFF4F5F3),
    bgSurface: Color(0xFFFFFFFF),
    bgSubtle: Color(0xFFECEFEA),
    primary: Color(0xFF3B6E52),
    primaryDeep: Color(0xFF2D5640),
    primaryInk: Color(0xFFFFFFFF),
    accentTomato: Color(0xFFB85645),
    googleRed: Color(0xFFB94A3E),
    accentAmber: Color(0xFFBD924A),
    inkPrimary: Color(0xFF1D2320),
    inkSecondary: Color(0xFF626E68),
    inkMuted: Color(0xFF8E9892),
    borderHairline: Color(0xFFDFE4E0),
    cornerStroke: Color(0x213B6E52),
  );

  static const tebessaTerracotta = AppColorPalette(
    id: 'tebessa_terracotta',
    nameAr: 'تراب تبسة الهادئ',
    nameDz: 'طين تبسة الهادي',
    nameEn: 'Muted Tebessa Clay',
    isDark: false,
    bgCanvas: Color(0xFFF7F4EE),
    bgSurface: Color(0xFFFFFFFF),
    bgSubtle: Color(0xFFEFEAE1),
    primary: Color(0xFF436652),
    primaryDeep: Color(0xFF334F3F),
    primaryInk: Color(0xFFFFFFFF),
    accentTomato: Color(0xFFB15749),
    googleRed: Color(0xFFB34B3E),
    accentAmber: Color(0xFFB58E4D),
    inkPrimary: Color(0xFF221F1B),
    inkSecondary: Color(0xFF6C645A),
    inkMuted: Color(0xFF968E84),
    borderHairline: Color(0xFFE5DFD5),
    cornerStroke: Color(0x21B15749),
  );

  static const applePureSlate = AppColorPalette(
    id: 'apple_pure_slate',
    nameAr: 'رمادي أبل الهادئ',
    nameDz: 'أبل صافي هادي',
    nameEn: 'Muted Apple Slate',
    isDark: false,
    bgCanvas: Color(0xFFF5F5F7),
    bgSurface: Color(0xFFFFFFFF),
    bgSubtle: Color(0xFFECECEE),
    primary: Color(0xFF3F6451),
    primaryDeep: Color(0xFF2F4C3D),
    primaryInk: Color(0xFFFFFFFF),
    accentTomato: Color(0xFFAD5348),
    googleRed: Color(0xFFB5483D),
    accentAmber: Color(0xFFB28B4B),
    inkPrimary: Color(0xFF1D1D1F),
    inkSecondary: Color(0xFF636368),
    inkMuted: Color(0xFF919196),
    borderHairline: Color(0xFFE1E1E5),
    cornerStroke: Color(0x171D1D1F),
  );

  static const obsidianGrove = AppColorPalette(
    id: 'obsidian_grove',
    nameAr: 'ليلي هادئ (Dark)',
    nameDz: 'ليلي هادي',
    nameEn: 'Muted Obsidian Grove',
    isDark: true,
    bgCanvas: Color(0xFF111613),
    bgSurface: Color(0xFF19201C),
    bgSubtle: Color(0xFF202924),
    primary: Color(0xFF588F71),
    primaryDeep: Color(0xFF47755C),
    primaryInk: Color(0xFF0E1411),
    accentTomato: Color(0xFFC77163),
    googleRed: Color(0xFFC75C50),
    accentAmber: Color(0xFFC8A464),
    inkPrimary: Color(0xFFECEFEA),
    inkSecondary: Color(0xFF9DA7A1),
    inkMuted: Color(0xFF6E7973),
    borderHairline: Color(0xFF28332C),
    cornerStroke: Color(0x1CECEFEA),
  );

  static const List<AppColorPalette> all = [
    agrivisionEmerald,
    tebessaTerracotta,
    applePureSlate,
    obsidianGrove,
  ];

  static AppColorPalette byId(String id) =>
      all.firstWhere((p) => p.id == id, orElse: () => agrivisionEmerald);
}

/// Switchable font & radius preset (Cairo + Amiri).
class AppFontPreset {
  const AppFontPreset({
    required this.id,
    required this.nameAr,
    required this.nameDz,
    required this.descAr,
    required this.descDz,
    required this.uiFont,
    required this.headingFont,
    required this.editorialFont,
    required this.radiusHero,
    required this.radiusCard,
    required this.radiusInput,
  });

  final String id;
  final String nameAr;
  final String nameDz;
  final String descAr;
  final String descDz;
  final String uiFont;
  final String headingFont;
  final String editorialFont;
  final double radiusHero;
  final double radiusCard;
  final double radiusInput;

  static const cairoAmiri = AppFontPreset(
    id: 'cairo_amiri',
    nameAr: 'Cairo + Amiri (متوازن)',
    nameDz: 'كايرو + أميري',
    descAr: 'Cairo للتحكم والوضوح، و Amiri للعناوين الفرعية الهادئة',
    descDz: 'كايرو للكتابة والوضوح، وأميري للمسة الراقية',
    uiFont: 'Cairo',
    headingFont: 'Cairo',
    editorialFont: 'Amiri',
    radiusHero: 28,
    radiusCard: 22,
    radiusInput: 15,
  );

  static const cairoPure = AppFontPreset(
    id: 'cairo_pure',
    nameAr: 'Cairo الكامل (نقي)',
    nameDz: 'كايرو برك',
    descAr: 'تجانس عصري هادئ مستوحى من أنظمة أبل',
    descDz: 'خط واحد صافي وعصري في كل الشاشات',
    uiFont: 'Cairo',
    headingFont: 'Cairo',
    editorialFont: 'Cairo',
    radiusHero: 24,
    radiusCard: 18,
    radiusInput: 13,
  );

  static const amiriEditorial = AppFontPreset(
    id: 'amiri_editorial',
    nameAr: 'Amiri عناوين + Cairo واجهة',
    nameDz: 'أميري للعناوين',
    descAr: 'طابع عربي تحريري راقٍ مع وضوح Cairo في الحقول',
    descDz: 'عناوين كلاسيكية فخمة مع أزرار واضحة',
    uiFont: 'Cairo',
    headingFont: 'Amiri',
    editorialFont: 'Amiri',
    radiusHero: 30,
    radiusCard: 24,
    radiusInput: 16,
  );

  static const List<AppFontPreset> all = [
    cairoAmiri,
    cairoPure,
    amiriEditorial,
  ];

  static AppFontPreset byId(String id) =>
      all.firstWhere((f) => f.id == id, orElse: () => cairoAmiri);
}

/// Active resolved token bundle consumed across all widgets.
class AppTokens {
  const AppTokens({
    required this.isDark,
    required this.bgCanvas,
    required this.bgSurface,
    required this.bgSubtle,
    required this.primary,
    required this.primaryDeep,
    required this.primaryInk,
    required this.accentTomato,
    required this.googleRed,
    required this.accentAmber,
    required this.inkPrimary,
    required this.inkSecondary,
    required this.inkMuted,
    required this.borderHairline,
    required this.smokePrimary,
    required this.smokeAccent,
    required this.smokeWarm,
    required this.cornerStroke,
    required this.uiFont,
    required this.headingFont,
    required this.editorialFont,
    required this.radiusHero,
    required this.radiusCard,
    required this.radiusInput,
    required this.smokeIntensity,
    required this.showCornerAbstracts,
  });

  final bool isDark;
  final Color bgCanvas;
  final Color bgSurface;
  final Color bgSubtle;
  final Color primary;
  final Color primaryDeep;
  final Color primaryInk;
  final Color accentTomato;
  final Color googleRed;
  final Color accentAmber;
  final Color inkPrimary;
  final Color inkSecondary;
  final Color inkMuted;
  final Color borderHairline;
  final Color smokePrimary;
  final Color smokeAccent;
  final Color smokeWarm;
  final Color cornerStroke;
  final String uiFont;
  final String headingFont;
  final String editorialFont;
  final double radiusHero;
  final double radiusCard;
  final double radiusInput;
  final double smokeIntensity;
  final bool showCornerAbstracts;
}

/// Persistent theme variables controller — editable live from Settings.
class ThemeSettingsController extends ChangeNotifier {
  ThemeSettingsController();

  static const _kPalette = 'ag_palette_id';
  static const _kFont = 'ag_font_preset_id';
  static const _kPrimary = 'ag_custom_primary';
  static const _kSmoke = 'ag_smoke_intensity';
  static const _kCorners = 'ag_show_corners';

  /// Curated muted custom primary swatches users can pick in Settings.
  static const List<Color> mutedPrimarySwatches = [
    Color(0xFF3B6E52), // Sage Emerald (default)
    Color(0xFF476359), // Pine Slate
    Color(0xFF566B4F), // Olive Grove
    Color(0xFF4B6270), // Coastal Dusk
    Color(0xFF7B6248), // Warm Cedar
  ];

  String _paletteId = AppColorPalette.agrivisionEmerald.id;
  String _fontPresetId = AppFontPreset.cairoAmiri.id;
  Color? _customPrimary;
  double _smokeIntensity = 1.0;
  bool _showCornerAbstracts = true;

  String get paletteId => _paletteId;
  String get fontPresetId => _fontPresetId;
  Color? get customPrimary => _customPrimary;
  double get smokeIntensity => _smokeIntensity;
  bool get showCornerAbstracts => _showCornerAbstracts;

  AppColorPalette get palette => AppColorPalette.byId(_paletteId);
  AppFontPreset get fontPreset => AppFontPreset.byId(_fontPresetId);

  AppTokens get tokens {
    final p = palette;
    final f = fontPreset;
    final effectivePrimary = _customPrimary ?? p.primary;
    final effectiveDeep = _customPrimary != null
        ? Color.lerp(_customPrimary!, Colors.black, 0.2)!
        : p.primaryDeep;
    final baseSmokeP = p.isDark ? 0.16 : 0.11;
    final baseSmokeA = p.isDark ? 0.12 : 0.08;
    final baseSmokeW = p.isDark ? 0.09 : 0.06;

    return AppTokens(
      isDark: p.isDark,
      bgCanvas: p.bgCanvas,
      bgSurface: p.bgSurface,
      bgSubtle: p.bgSubtle,
      primary: effectivePrimary,
      primaryDeep: effectiveDeep,
      primaryInk: p.primaryInk,
      accentTomato: p.accentTomato,
      googleRed: p.googleRed,
      accentAmber: p.accentAmber,
      inkPrimary: p.inkPrimary,
      inkSecondary: p.inkSecondary,
      inkMuted: p.inkMuted,
      borderHairline: p.borderHairline,
      smokePrimary: effectivePrimary.withValues(alpha: baseSmokeP),
      smokeAccent: p.accentTomato.withValues(alpha: baseSmokeA),
      smokeWarm: p.accentAmber.withValues(alpha: baseSmokeW),
      cornerStroke: p.cornerStroke,
      uiFont: f.uiFont,
      headingFont: f.headingFont,
      editorialFont: f.editorialFont,
      radiusHero: f.radiusHero,
      radiusCard: f.radiusCard,
      radiusInput: f.radiusInput,
      smokeIntensity: _smokeIntensity,
      showCornerAbstracts: _showCornerAbstracts,
    );
  }

  ThemeData buildThemeData() {
    final t = tokens;
    final scheme = ColorScheme(
      brightness: t.isDark ? Brightness.dark : Brightness.light,
      primary: t.primary,
      onPrimary: t.primaryInk,
      secondary: t.accentTomato,
      onSecondary: Colors.white,
      error: t.googleRed,
      onError: Colors.white,
      surface: t.bgSurface,
      onSurface: t.inkPrimary,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: t.bgCanvas,
      fontFamily: t.uiFont,
      splashFactory: NoSplash.splashFactory,
      dividerColor: t.borderHairline,
      textTheme: TextTheme(
        displaySmall: TextStyle(
          fontFamily: t.headingFont,
          fontSize: 30,
          fontWeight: FontWeight.w700,
          color: t.inkPrimary,
          height: 1.25,
        ),
        headlineMedium: TextStyle(
          fontFamily: t.headingFont,
          fontSize: 25,
          fontWeight: FontWeight.w700,
          color: t.inkPrimary,
          height: 1.3,
        ),
        titleMedium: TextStyle(
          fontFamily: t.uiFont,
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: t.inkPrimary,
        ),
        bodyMedium: TextStyle(
          fontFamily: t.uiFont,
          fontSize: 13.5,
          color: t.inkSecondary,
          height: 1.5,
        ),
      ),
    );
  }

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _paletteId = prefs.getString(_kPalette) ?? _paletteId;
      _fontPresetId = prefs.getString(_kFont) ?? _fontPresetId;
      final pVal = prefs.getInt(_kPrimary);
      _customPrimary = pVal != null ? Color(pVal) : null;
      _smokeIntensity = prefs.getDouble(_kSmoke) ?? 1.0;
      _showCornerAbstracts = prefs.getBool(_kCorners) ?? true;
      notifyListeners();
    } catch (_) {
      // Keep defaults gracefully if storage is unavailable (e.g. tests).
    }
  }

  Future<void> setPalette(String id) async {
    _paletteId = id;
    _customPrimary = null;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kPalette, id);
    await prefs.remove(_kPrimary);
  }

  Future<void> setCustomPrimary(Color? color) async {
    _customPrimary = color;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    if (color == null) {
      await prefs.remove(_kPrimary);
    } else {
      await prefs.setInt(_kPrimary, color.toARGB32());
    }
  }

  Future<void> setFontPreset(String id) async {
    _fontPresetId = id;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kFont, id);
  }

  Future<void> setSmokeIntensity(double value) async {
    _smokeIntensity = value.clamp(0.0, 2.0);
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_kSmoke, _smokeIntensity);
  }

  Future<void> setShowCornerAbstracts(bool value) async {
    _showCornerAbstracts = value;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kCorners, value);
  }

  Future<void> reset() async {
    _paletteId = AppColorPalette.agrivisionEmerald.id;
    _fontPresetId = AppFontPreset.cairoAmiri.id;
    _customPrimary = null;
    _smokeIntensity = 1.0;
    _showCornerAbstracts = true;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_kPalette);
    await prefs.remove(_kFont);
    await prefs.remove(_kPrimary);
    await prefs.remove(_kSmoke);
    await prefs.remove(_kCorners);
  }
}
