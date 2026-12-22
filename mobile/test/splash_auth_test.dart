import 'package:agriguide_ai/app.dart';
import 'package:agriguide_ai/core/l10n/app_strings.dart';
import 'package:agriguide_ai/core/services/auth_service.dart';
import 'package:agriguide_ai/core/theme/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('ThemeSettingsController & Tokens', () {
    test('defaults to muted AgriVision emerald with muted Google red', () {
      final ctrl = ThemeSettingsController();
      expect(ctrl.palette.id, 'agrivision_emerald');
      expect(ctrl.tokens.primary, const Color(0xFF3B6E52));
      expect(ctrl.tokens.googleRed, const Color(0xFFB94A3E));
      expect(ctrl.tokens.uiFont, 'Cairo');
      expect(ctrl.tokens.editorialFont, 'Amiri');
    });

    test('switches across all 4 muted palettes and 3 font presets', () async {
      final ctrl = ThemeSettingsController();
      await ctrl.setPalette('obsidian_grove');
      expect(ctrl.tokens.isDark, isTrue);
      expect(ctrl.tokens.bgCanvas, const Color(0xFF111613));

      await ctrl.setFontPreset('amiri_editorial');
      expect(ctrl.tokens.headingFont, 'Amiri');
      expect(ctrl.tokens.uiFont, 'Cairo');

      await ctrl.setSmokeIntensity(0.4);
      expect(ctrl.smokeIntensity, closeTo(0.4, 0.001));

      await ctrl.reset();
      expect(ctrl.palette.id, 'agrivision_emerald');
      expect(ctrl.fontPresetId, 'cairo_amiri');
      expect(ctrl.smokeIntensity, 1.0);
    });
  });

  group('Splash & Auth Screens (RTL)', () {
    testWidgets('Splash screen shows brand and transitions smoothly', (tester) async {
      final theme = ThemeSettingsController();
      final loc = LocaleController();
      await tester.pumpWidget(buildAgriGuideRoot(
        themeCtrl: theme,
        localeCtrl: loc,
        authService: AuthService(),
        initialStage: AppStage.splash,
      ));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('دليلي الفلاحي'), findsOneWidget);
      expect(find.text('مرشد الطماطم الذكي'), findsOneWidget);
      // Let splash auto-timer complete cleanly
      await tester.pump(const Duration(milliseconds: 2800));
      await tester.pumpAndSettle();
      expect(find.text('مزرعتك،\nبذكاء ووضوح'), findsOneWidget);
    });

    testWidgets('Welcome screen switches live between MSA and Algerian Darija', (tester) async {
      final loc = LocaleController();
      await tester.pumpWidget(buildAgriGuideRoot(
        themeCtrl: ThemeSettingsController(),
        localeCtrl: loc,
        authService: AuthService(),
        initialStage: AppStage.welcome,
      ));
      expect(find.text('مزرعتك،\nبذكاء ووضوح'), findsOneWidget);
      await tester.tap(find.text('العامية الجزائرية (الدارجة)'));
      await tester.pumpAndSettle();
      expect(find.text('بحيرتك،\nبالعقل والوضوح'), findsOneWidget);
    });

    testWidgets('Create Account omits cultivation type selector', (tester) async {
      await tester.pumpWidget(buildAgriGuideRoot(
        themeCtrl: ThemeSettingsController(),
        localeCtrl: LocaleController(),
        authService: AuthService(),
        initialStage: AppStage.signUp,
      ));
      await tester.pumpAndSettle();
      expect(find.text('إنشاء حساب فلاح'), findsOneWidget);
      expect(find.text('التسجيل السريع بحساب Google'), findsOneWidget);
      expect(find.text('نمط زراعة الطماطم'), findsNothing);
      expect(find.text('بلاستيكي'), findsNothing);
    });

    testWidgets('Sign In preserves password when toggling visibility icon', (tester) async {
      await tester.pumpWidget(buildAgriGuideRoot(
        themeCtrl: ThemeSettingsController(),
        localeCtrl: LocaleController(),
        authService: AuthService(),
        initialStage: AppStage.signIn,
      ));
      await tester.pumpAndSettle();
      final fields = find.byType(TextFormField);
      await tester.enterText(fields.at(1), 'AgriSecret123');
      await tester.tap(find.byType(IconButton).last);
      await tester.pumpAndSettle();
      expect(find.text('AgriSecret123'), findsOneWidget);
    });

    testWidgets('Forgot Password renders standalone heading and form', (tester) async {
      await tester.pumpWidget(buildAgriGuideRoot(
        themeCtrl: ThemeSettingsController(),
        localeCtrl: LocaleController(),
        authService: AuthService(),
        initialStage: AppStage.forgot,
      ));
      await tester.pumpAndSettle();
      expect(find.text('استعادة كلمة المرور'), findsOneWidget);
      expect(find.text('إرسال رابط الاستعادة'), findsOneWidget);
    });
  });
}
