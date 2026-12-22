import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'shared/widgets/app_icons.dart';
import 'package:provider/provider.dart';

import 'core/l10n/app_strings.dart';
import 'core/services/auth_service.dart';
import 'core/theme/app_tokens.dart';
import 'features/auth/auth_preview_home_screen.dart';
import 'features/auth/create_account_screen.dart';
import 'features/auth/forgot_password_screen.dart';
import 'features/auth/sign_in_screen.dart';
import 'features/auth/welcome_dialect_screen.dart';
import 'features/splash/splash_screen.dart';
import 'shared/widgets/theme_settings_sheet.dart';

enum AppStage { splash, welcome, signIn, signUp, forgot, homePreview }

class AgriGuideApp extends StatefulWidget {
  const AgriGuideApp({super.key, this.initialStage = AppStage.splash});

  final AppStage initialStage;

  @override
  State<AgriGuideApp> createState() => _AgriGuideAppState();
}

class _AgriGuideAppState extends State<AgriGuideApp> {
  late AppStage _stage = widget.initialStage;

  void _go(AppStage next) {
    if (!mounted || _stage == next) return;
    setState(() => _stage = next);
  }

  Widget _buildActiveScreen() {
    switch (_stage) {
      case AppStage.splash:
        return SplashScreen(
          key: const ValueKey('splash'),
          onFinished: () => _go(AppStage.welcome),
        );
      case AppStage.welcome:
        return WelcomeDialectScreen(
          key: const ValueKey('welcome'),
          onContinue: () => _go(AppStage.signIn),
          onSignIn: () => _go(AppStage.signIn),
        );
      case AppStage.signIn:
        return SignInScreen(
          key: const ValueKey('signIn'),
          onBack: () => _go(AppStage.welcome),
          onForgotPassword: () => _go(AppStage.forgot),
          onCreateAccount: () => _go(AppStage.signUp),
          onAuthenticated: () => _go(AppStage.homePreview),
        );
      case AppStage.signUp:
        return CreateAccountScreen(
          key: const ValueKey('signUp'),
          onBack: () => _go(AppStage.signIn),
          onSignIn: () => _go(AppStage.signIn),
          onAuthenticated: () => _go(AppStage.homePreview),
        );
      case AppStage.forgot:
        return ForgotPasswordScreen(
          key: const ValueKey('forgot'),
          onBackToLogin: () => _go(AppStage.signIn),
        );
      case AppStage.homePreview:
        return AuthPreviewHomeScreen(
          key: const ValueKey('homePreview'),
          onSignOut: () => _go(AppStage.welcome),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeCtrl = context.watch<ThemeSettingsController>();
    final t = themeCtrl.tokens;

    return MaterialApp(
      title: 'دليلي الفلاحي — AgriGuide AI',
      debugShowCheckedModeBanner: false,
      theme: themeCtrl.buildThemeData(),
      locale: const Locale('ar', 'DZ'),
      supportedLocales: const [Locale('ar', 'DZ'), Locale('ar')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: Directionality(
        textDirection: TextDirection.rtl,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final showDesktopFrame = kIsWeb && constraints.maxWidth > 560;
            final screen = AnimatedSwitcher(
              duration: const Duration(milliseconds: 260),
              switchInCurve: Curves.easeOutCubic,
              switchOutCurve: Curves.easeInCubic,
              child: _buildActiveScreen(),
            );

            if (!showDesktopFrame) {
              return screen;
            }

            // Sleek minimal phone preview stage on desktop web browsers
            return _DesktopFlutterPreviewStage(
              stage: _stage,
              tokens: t,
              onSelectStage: _go,
              child: screen,
            );
          },
        ),
      ),
    );
  }
}

class _DesktopFlutterPreviewStage extends StatelessWidget {
  const _DesktopFlutterPreviewStage({
    required this.stage,
    required this.tokens,
    required this.onSelectStage,
    required this.child,
  });

  final AppStage stage;
  final AppTokens tokens;
  final ValueChanged<AppStage> onSelectStage;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final t = tokens;
    final loc = context.watch<LocaleController>();
    final backdrop = t.isDark ? const Color(0xFF0A0D0B) : const Color(0xFFE7EAE6);
    final barBg = t.isDark ? const Color(0xFF151B17) : Colors.white;

    final tabs = [
      (AppStage.splash, 'Splash'),
      (AppStage.welcome, 'Welcome'),
      (AppStage.signIn, 'Sign In'),
      (AppStage.signUp, 'Sign Up'),
      (AppStage.forgot, 'Forgot'),
    ];

    return Scaffold(
      backgroundColor: backdrop,
      body: Builder(
        builder: (innerCtx) => Column(
          children: [
            // Minimalist top quick-switcher bar for inspecting real Flutter screens
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: barBg,
                border: Border(bottom: BorderSide(color: t.borderHairline, width: 1)),
              ),
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 10,
                runSpacing: 8,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      PhosphorIcon(PhosphorIconsLight.leaf, size: 19, color: t.primary),
                      const SizedBox(width: 8),
                      Text(
                        'Flutter Live Preview · دليلي الفلاحي',
                        style: TextStyle(
                          fontFamily: t.uiFont,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: t.inkPrimary,
                        ),
                      ),
                    ],
                  ),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      ...tabs.map((entry) {
                        final active = stage == entry.$1;
                        return InkWell(
                          borderRadius: BorderRadius.circular(99),
                          onTap: () => onSelectStage(entry.$1),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: active ? t.primary : Colors.transparent,
                              borderRadius: BorderRadius.circular(99),
                              border: Border.all(
                                color: active ? t.primary : t.borderHairline,
                              ),
                            ),
                            child: Text(
                              entry.$2,
                              textDirection: TextDirection.ltr,
                              style: TextStyle(
                                fontFamily: t.uiFont,
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                                color: active ? t.primaryInk : t.inkSecondary,
                              ),
                            ),
                          ),
                        );
                      }),
                      const SizedBox(width: 4),
                      InkWell(
                        borderRadius: BorderRadius.circular(99),
                        onTap: loc.toggle,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(99),
                            border: Border.all(color: t.borderHairline),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              PhosphorIcon(PhosphorIconsLight.translate, size: 14, color: t.primary),
                              const SizedBox(width: 5),
                              Text(
                                loc.isDarija ? 'الدارجة' : 'الفصحى',
                                style: TextStyle(
                                  fontFamily: t.uiFont,
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                  color: t.inkPrimary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      InkWell(
                        borderRadius: BorderRadius.circular(99),
                        onTap: () => showThemeSettingsSheet(innerCtx),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(99),
                            border: Border.all(color: t.borderHairline),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              PhosphorIcon(PhosphorIconsLight.palette, size: 14, color: t.primary),
                              const SizedBox(width: 5),
                              Text(
                                'الإعدادات',
                                style: TextStyle(
                                  fontFamily: t.uiFont,
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                  color: t.inkPrimary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Centered crisp phone viewport (393 x 852 scaled down softly if needed)
            Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                  child: FittedBox(
                    fit: BoxFit.contain,
                    child: Container(
                      width: 393,
                      height: 852,
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        color: t.bgCanvas,
                        borderRadius: BorderRadius.circular(44),
                        border: Border.all(
                          color: t.isDark ? const Color(0xFF28322C) : const Color(0xFFD5DBD6),
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: t.isDark ? 0.45 : 0.12),
                            blurRadius: 48,
                            offset: const Offset(0, 22),
                          ),
                        ],
                      ),
                      child: child,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Helper to create root Provider tree cleanly in main.dart and tests.
Widget buildAgriGuideRoot({
  ThemeSettingsController? themeCtrl,
  LocaleController? localeCtrl,
  AuthService? authService,
  AppStage initialStage = AppStage.splash,
}) {
  return MultiProvider(
    providers: [
      ChangeNotifierProvider<ThemeSettingsController>.value(
        value: themeCtrl ?? ThemeSettingsController(),
      ),
      ChangeNotifierProvider<LocaleController>.value(
        value: localeCtrl ?? LocaleController(),
      ),
      ChangeNotifierProvider<AuthService>.value(
        value: authService ?? AuthService(),
      ),
    ],
    child: AgriGuideApp(initialStage: initialStage),
  );
}
