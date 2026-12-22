import 'package:flutter/material.dart';
import '../../shared/widgets/app_icons.dart';
import 'package:provider/provider.dart';

import '../../core/l10n/app_strings.dart';
import '../../core/theme/app_tokens.dart';
import '../../shared/widgets/ambient_backdrop.dart';
import '../../shared/widgets/apple_inputs.dart';
import '../../shared/widgets/theme_settings_sheet.dart';

/// 02 · Welcome & Dialect Selection Screen
/// - Clean Hero card with ZERO abstract floating square/diamond inside!
/// - Unboxed floating Phosphor leaf icon
/// - Instant MSA <-> Algerian Darija toggle
class WelcomeDialectScreen extends StatelessWidget {
  const WelcomeDialectScreen({
    super.key,
    required this.onContinue,
    required this.onSignIn,
  });

  final VoidCallback onContinue;
  final VoidCallback onSignIn;

  @override
  Widget build(BuildContext context) {
    final t = context.watch<ThemeSettingsController>().tokens;
    final loc = context.watch<LocaleController>();
    final s = loc.s;

    return Scaffold(
      body: AmbientBackdrop(
        smokeTopRight: false,
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(22, 12, 22, 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Top minimal brand bar + settings trigger
                Row(
                  children: [
                    PhosphorIcon(
                      PhosphorIconsLight.leaf,
                      size: 21,
                      color: t.primary,
                    ),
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
                    Text(
                      'AGRIGUIDE',
                      textDirection: TextDirection.ltr,
                      style: TextStyle(
                        fontFamily: t.uiFont,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.8,
                        color: t.inkMuted,
                      ),
                    ),
                    const SizedBox(width: 6),
                    IconButton(
                      onPressed: () => showThemeSettingsSheet(context),
                      style: IconButton.styleFrom(
                        padding: const EdgeInsets.all(6),
                        minimumSize: const Size(34, 34),
                        backgroundColor: Colors.transparent,
                      ),
                      icon: PhosphorIcon(
                        PhosphorIconsLight.slidersHorizontal,
                        size: 19,
                        color: t.inkSecondary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),

                // Calm Welcome Hero Card (NO floating abstract square/diamond!)
                Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: t.bgSurface,
                    borderRadius: BorderRadius.circular(t.radiusHero),
                    border: Border.all(color: t.borderHairline, width: 1),
                  ),
                  child: Stack(
                    children: [
                      if (t.smokeIntensity > 0.01)
                        Positioned(
                          top: -80,
                          left: -60,
                          child: IgnorePointer(
                            child: Container(
                              width: 240,
                              height: 240,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: RadialGradient(
                                  colors: [
                                    t.smokePrimary.withValues(
                                      alpha: (t.smokePrimary.a * t.smokeIntensity).clamp(0.0, 0.4),
                                    ),
                                    t.smokePrimary.withValues(alpha: 0),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      if (t.smokeIntensity > 0.01)
                        Positioned(
                          bottom: -75,
                          right: -45,
                          child: IgnorePointer(
                            child: Container(
                              width: 200,
                              height: 200,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: RadialGradient(
                                  colors: [
                                    t.smokeAccent.withValues(
                                      alpha: (t.smokeAccent.a * t.smokeIntensity).clamp(0.0, 0.34),
                                    ),
                                    t.smokeAccent.withValues(alpha: 0),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(22, 24, 22, 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Standalone unboxed leaf icon
                            PhosphorIcon(
                              PhosphorIconsLight.leaf,
                              size: 32,
                              color: t.primary,
                            ),
                            const SizedBox(height: 18),
                            Text(
                              s.heroTitle,
                              style: TextStyle(
                                fontFamily: t.headingFont,
                                fontSize: 29,
                                fontWeight: FontWeight.w700,
                                height: 1.25,
                                color: t.inkPrimary,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              s.heroSub,
                              style: TextStyle(
                                fontFamily: t.editorialFont,
                                fontSize: 16.5,
                                height: 1.55,
                                color: t.inkSecondary,
                              ),
                            ),
                            const SizedBox(height: 20),
                            Container(height: 1, color: t.borderHairline),
                            const SizedBox(height: 14),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                _MiniService(
                                  icon: PhosphorIconsLight.drop,
                                  label: s.serviceIrr,
                                  color: t.primary,
                                  t: t,
                                ),
                                _MiniService(
                                  icon: PhosphorIconsLight.sparkle,
                                  label: s.serviceDis,
                                  color: t.accentTomato,
                                  t: t,
                                ),
                                _MiniService(
                                  icon: PhosphorIconsLight.coins,
                                  label: s.serviceFeas,
                                  color: t.accentAmber,
                                  t: t,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 26),
                Text(
                  s.pickLangTitle,
                  style: TextStyle(
                    fontFamily: t.uiFont,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: t.inkPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  s.pickLangHint,
                  style: TextStyle(
                    fontFamily: t.uiFont,
                    fontSize: 12.5,
                    color: t.inkMuted,
                  ),
                ),
                const SizedBox(height: 14),

                // Dialect Card 1: MSA
                _DialectCard(
                  icon: PhosphorIconsLight.translate,
                  iconColor: t.primary,
                  title: s.msaTitle,
                  subtitle: s.msaSub,
                  selected: !loc.isDarija,
                  onTap: () => loc.setDialect(AppDialect.msa),
                  t: t,
                ),
                const SizedBox(height: 12),

                // Dialect Card 2: Algerian Darija
                _DialectCard(
                  icon: PhosphorIconsLight.sparkle,
                  iconColor: t.accentTomato,
                  title: s.dzTitle,
                  subtitle: s.dzSub,
                  selected: loc.isDarija,
                  onTap: () => loc.setDialect(AppDialect.dz),
                  t: t,
                ),

                const SizedBox(height: 28),
                FlatPrimaryButton(
                  label: s.startNow,
                  icon: PhosphorIconsLight.arrowLeft,
                  onPressed: onContinue,
                ),
                const SizedBox(height: 10),
                TextButton(
                  onPressed: onSignIn,
                  child: Text(
                    '${s.haveAccount}  ${s.signIn}',
                    style: TextStyle(
                      fontFamily: t.uiFont,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: t.primary,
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

class _MiniService extends StatelessWidget {
  const _MiniService({
    required this.icon,
    required this.label,
    required this.color,
    required this.t,
  });

  final IconData icon;
  final String label;
  final Color color;
  final AppTokens t;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        PhosphorIcon(icon, size: 17, color: color),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            fontFamily: t.uiFont,
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: t.inkSecondary,
          ),
        ),
      ],
    );
  }
}

class _DialectCard extends StatelessWidget {
  const _DialectCard({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
    required this.t,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;
  final AppTokens t;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: t.bgSurface,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: selected ? t.primary : t.borderHairline,
              width: selected ? 1.4 : 1,
            ),
          ),
          child: Row(
            children: [
              // Floating unboxed icon!
              PhosphorIcon(icon, size: 23, color: iconColor),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontFamily: t.uiFont,
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                        color: t.inkPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontFamily: t.uiFont,
                        fontSize: 12,
                        color: t.inkSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              if (selected)
                PhosphorIcon(PhosphorIconsLight.check, size: 20, color: t.primary)
              else
                Container(
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: t.borderHairline, width: 1.3),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
