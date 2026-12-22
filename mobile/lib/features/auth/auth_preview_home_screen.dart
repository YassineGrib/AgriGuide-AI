import 'package:flutter/material.dart';
import '../../shared/widgets/app_icons.dart';
import 'package:provider/provider.dart';

import '../../core/data/wilayas_dz.dart';
import '../../core/l10n/app_strings.dart';
import '../../core/services/auth_service.dart';
import '../../core/theme/app_tokens.dart';
import '../../shared/widgets/ambient_backdrop.dart';
import '../../shared/widgets/apple_inputs.dart';
import '../../shared/widgets/theme_settings_sheet.dart';

/// Temporary clean destination after completing Splash & Auth in preview mode.
class AuthPreviewHomeScreen extends StatelessWidget {
  const AuthPreviewHomeScreen({super.key, required this.onSignOut});

  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    final t = context.watch<ThemeSettingsController>().tokens;
    final loc = context.watch<LocaleController>();
    final s = loc.s;
    final auth = context.watch<AuthService>();
    final user = auth.currentUser;
    final wilaya = WilayaDz.byCode(user?.wilayaCode ?? '12');

    return Scaffold(
      body: AmbientBackdrop(
        smokeCenter: true,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Row(
                  children: [
                    PhosphorIcon(PhosphorIconsLight.leaf, size: 22, color: t.primary),
                    const SizedBox(width: 8),
                    Text(
                      s.brand,
                      style: TextStyle(
                        fontFamily: t.uiFont,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: t.inkPrimary,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () => showThemeSettingsSheet(context),
                      icon: PhosphorIcon(
                        PhosphorIconsLight.slidersHorizontal,
                        size: 20,
                        color: t.inkSecondary,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                PhosphorIcon(
                  PhosphorIconsLight.checkCircle,
                  size: 54,
                  color: t.primary,
                ),
                const SizedBox(height: 20),
                Text(
                  s.welcomeBack,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: t.headingFont,
                    fontSize: 25,
                    fontWeight: FontWeight.w700,
                    color: t.inkPrimary,
                  ),
                ),
                if (user != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    '${user.displayName} · ${wilaya.displayLabel}',
                    style: TextStyle(
                      fontFamily: t.uiFont,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: t.primary,
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                Text(
                  s.authSuccessSub,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: t.editorialFont,
                    fontSize: 16.5,
                    height: 1.55,
                    color: t.inkSecondary,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  s.modePreview,
                  style: TextStyle(
                    fontFamily: t.uiFont,
                    fontSize: 11.5,
                    color: t.inkMuted,
                  ),
                ),
                const Spacer(),
                FlatPrimaryButton(
                  label: s.openSettings,
                  icon: PhosphorIconsLight.palette,
                  onPressed: () => showThemeSettingsSheet(context),
                ),
                const SizedBox(height: 10),
                TextButton.icon(
                  onPressed: () async {
                    await auth.signOut();
                    onSignOut();
                  },
                  icon: PhosphorIcon(
                    PhosphorIconsLight.signOut,
                    size: 18,
                    color: t.googleRed,
                  ),
                  label: Text(
                    s.signOut,
                    style: TextStyle(
                      fontFamily: t.uiFont,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: t.googleRed,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
