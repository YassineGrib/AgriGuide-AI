import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'app.dart';
import 'core/l10n/app_strings.dart';
import 'core/services/auth_service.dart';
import 'core/theme/app_tokens.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase cleanly only when real credentials are configured.
  if (DefaultFirebaseOptions.isConfigured) {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  }

  final themeCtrl = ThemeSettingsController();
  final localeCtrl = LocaleController();
  final authService = AuthService();

  await Future.wait([
    themeCtrl.load(),
    localeCtrl.load(),
  ]);

  runApp(
    buildAgriGuideRoot(
      themeCtrl: themeCtrl,
      localeCtrl: localeCtrl,
      authService: authService,
    ),
  );
}
