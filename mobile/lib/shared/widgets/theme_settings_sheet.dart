import 'package:flutter/material.dart';
import 'app_icons.dart';
import 'package:provider/provider.dart';

import '../../core/l10n/app_strings.dart';
import '../../core/theme/app_tokens.dart';

/// Live Design Variables / Settings Sheet — lets the user customize palettes,
/// fonts (Cairo / Amiri), smoke intensity, corner arcs, and dialect in real time.
Future<void> showThemeSettingsSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const _ThemeSettingsSheet(),
  );
}

class _ThemeSettingsSheet extends StatelessWidget {
  const _ThemeSettingsSheet();

  @override
  Widget build(BuildContext context) {
    final themeCtrl = context.watch<ThemeSettingsController>();
    final locCtrl = context.watch<LocaleController>();
    final t = themeCtrl.tokens;
    final s = locCtrl.s;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.84,
        ),
        decoration: BoxDecoration(
          color: t.bgSurface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
          border: Border(top: BorderSide(color: t.borderHairline, width: 1)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle
            Padding(
              padding: const EdgeInsets.only(top: 12, bottom: 8),
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: t.borderHairline,
                  borderRadius: BorderRadius.circular(99),
                ),
              ),
            ),
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Row(
                children: [
                  PhosphorIcon(PhosphorIconsLight.palette, size: 22, color: t.primary),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.settingsTitle,
                          style: TextStyle(
                            fontFamily: t.headingFont,
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: t.inkPrimary,
                          ),
                        ),
                        Text(
                          s.settingsSub,
                          style: TextStyle(
                            fontFamily: t.uiFont,
                            fontSize: 11.5,
                            color: t.inkMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: themeCtrl.reset,
                    child: Text(
                      s.resetDefaults,
                      style: TextStyle(
                        fontFamily: t.uiFont,
                        fontSize: 12,
                        color: t.inkSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Divider(height: 1, color: t.borderHairline),
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 26),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 1. Dialect Toggle
                    _SectionLabel(icon: PhosphorIconsLight.translate, label: s.langLabel, t: t),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: _SelectablePill(
                            label: 'العربية الفصحى',
                            selected: !locCtrl.isDarija,
                            onTap: () => locCtrl.setDialect(AppDialect.msa),
                            t: t,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _SelectablePill(
                            label: 'الدارجة الجزائرية',
                            selected: locCtrl.isDarija,
                            onTap: () => locCtrl.setDialect(AppDialect.dz),
                            t: t,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // 2. Muted Color Palettes
                    _SectionLabel(icon: PhosphorIconsLight.palette, label: s.secPalette, t: t),
                    const SizedBox(height: 10),
                    ...AppColorPalette.all.map((pal) {
                      final active = themeCtrl.paletteId == pal.id && themeCtrl.customPrimary == null;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(14),
                          onTap: () => themeCtrl.setPalette(pal.id),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                            decoration: BoxDecoration(
                              color: active ? t.primary.withValues(alpha: 0.06) : t.bgSubtle,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: active ? pal.primary : t.borderHairline,
                                width: active ? 1.4 : 1,
                              ),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    pal.labelFor(locCtrl.isDarija),
                                    style: TextStyle(
                                      fontFamily: t.uiFont,
                                      fontSize: 13.5,
                                      fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                                      color: t.inkPrimary,
                                    ),
                                  ),
                                ),
                                _Dot(color: pal.bgCanvas, border: t.borderHairline),
                                _Dot(color: pal.primary),
                                _Dot(color: pal.googleRed),
                                _Dot(color: pal.accentAmber),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                    const SizedBox(height: 14),

                    // 3. Muted Custom Primary Swatches
                    Text(
                      s.secCustomAccent,
                      style: TextStyle(
                        fontFamily: t.uiFont,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: t.inkSecondary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: ThemeSettingsController.mutedPrimarySwatches.map((color) {
                        final selected = (themeCtrl.customPrimary?.toARGB32() ??
                                themeCtrl.palette.primary.toARGB32()) ==
                            color.toARGB32();
                        return Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: GestureDetector(
                            onTap: () => themeCtrl.setCustomPrimary(color),
                            child: Container(
                              width: 30,
                              height: 30,
                              decoration: BoxDecoration(
                                color: color,
                                shape: BoxShape.circle,
                                border: selected
                                    ? Border.all(color: t.inkPrimary, width: 2)
                                    : null,
                              ),
                              child: selected
                                  ? const Icon(Icons.check, size: 15, color: Colors.white)
                                  : null,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 22),

                    // 4. Font Presets (Cairo + Amiri)
                    _SectionLabel(icon: PhosphorIconsLight.textAa, label: s.secFonts, t: t),
                    const SizedBox(height: 10),
                    ...AppFontPreset.all.map((fp) {
                      final active = themeCtrl.fontPresetId == fp.id;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(14),
                          onTap: () => themeCtrl.setFontPreset(fp.id),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                            decoration: BoxDecoration(
                              color: active ? t.primary.withValues(alpha: 0.06) : t.bgSubtle,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: active ? t.primary : t.borderHairline,
                                width: active ? 1.4 : 1,
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  locCtrl.isDarija ? fp.nameDz : fp.nameAr,
                                  style: TextStyle(
                                    fontFamily: fp.headingFont,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: t.inkPrimary,
                                  ),
                                ),
                                Text(
                                  locCtrl.isDarija ? fp.descDz : fp.descAr,
                                  style: TextStyle(
                                    fontFamily: t.uiFont,
                                    fontSize: 11.5,
                                    color: t.inkSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                    const SizedBox(height: 18),

                    // 5. Visual Effects (Smoke + Corners)
                    _SectionLabel(icon: PhosphorIconsLight.sparkle, label: s.secEffects, t: t),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            s.smokeLabel,
                            style: TextStyle(fontFamily: t.uiFont, fontSize: 13, color: t.inkPrimary),
                          ),
                        ),
                        Text(
                          '${(themeCtrl.smokeIntensity * 100).round()}%',
                          style: TextStyle(fontFamily: t.uiFont, fontSize: 12, color: t.inkMuted),
                        ),
                      ],
                    ),
                    Slider(
                      value: themeCtrl.smokeIntensity,
                      min: 0.0,
                      max: 2.0,
                      divisions: 20,
                      activeColor: t.primary,
                      inactiveColor: t.borderHairline,
                      onChanged: themeCtrl.setSmokeIntensity,
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        s.cornersLabel,
                        style: TextStyle(fontFamily: t.uiFont, fontSize: 13, color: t.inkPrimary),
                      ),
                      value: themeCtrl.showCornerAbstracts,
                      activeThumbColor: t.primary,
                      onChanged: themeCtrl.setShowCornerAbstracts,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.icon, required this.label, required this.t});
  final IconData icon;
  final String label;
  final AppTokens t;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        PhosphorIcon(icon, size: 17, color: t.primary),
        const SizedBox(width: 7),
        Text(
          label,
          style: TextStyle(
            fontFamily: t.uiFont,
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
            color: t.inkSecondary,
          ),
        ),
      ],
    );
  }
}

class _SelectablePill extends StatelessWidget {
  const _SelectablePill({
    required this.label,
    required this.selected,
    required this.onTap,
    required this.t,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final AppTokens t;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        height: 44,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? t.primary.withValues(alpha: 0.08) : t.bgSubtle,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? t.primary : t.borderHairline,
            width: selected ? 1.4 : 1,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: t.uiFont,
            fontSize: 12.5,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? t.primary : t.inkSecondary,
          ),
        ),
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.color, this.border});
  final Color color;
  final Color? border;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 14,
      height: 14,
      margin: const EdgeInsets.only(right: 5),
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: border ?? Colors.black.withValues(alpha: 0.08), width: 0.7),
      ),
    );
  }
}
