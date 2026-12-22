import 'package:flutter/material.dart';
import 'app_icons.dart';
import 'package:provider/provider.dart';

import '../../core/l10n/app_strings.dart';
import '../../core/theme/app_tokens.dart';
import 'theme_settings_sheet.dart';

/// Top navigation bar for Auth screens with floating unboxed Phosphor icons.
class TopAuthBar extends StatelessWidget {
  const TopAuthBar({
    super.key,
    required this.onBack,
  });

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final t = context.watch<ThemeSettingsController>().tokens;
    final loc = context.watch<LocaleController>();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Row(
        children: [
          // Back arrow (unboxed floating!)
          IconButton(
            onPressed: onBack,
            tooltip: 'رجوع',
            style: IconButton.styleFrom(
              padding: const EdgeInsets.all(6),
              minimumSize: const Size(36, 36),
              backgroundColor: Colors.transparent,
            ),
            icon: PhosphorIcon(
              PhosphorIconsLight.arrowRight,
              size: 22,
              color: t.inkPrimary,
            ),
          ),
          const Spacer(),
          // Live language pill (MSA <-> Algerian Darija)
          Material(
            color: t.bgSurface.withValues(alpha: 0.9),
            shape: StadiumBorder(side: BorderSide(color: t.borderHairline, width: 1)),
            child: InkWell(
              borderRadius: BorderRadius.circular(999),
              onTap: loc.toggle,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6.5),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    PhosphorIcon(
                      PhosphorIconsLight.translate,
                      size: 15,
                      color: t.primary,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      loc.s.langPill,
                      style: TextStyle(
                        fontFamily: t.uiFont,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: t.inkSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 4),
          // Live Theme Variables Settings trigger (unboxed floating!)
          IconButton(
            onPressed: () => showThemeSettingsSheet(context),
            tooltip: loc.s.settingsTitle,
            style: IconButton.styleFrom(
              padding: const EdgeInsets.all(6),
              minimumSize: const Size(36, 36),
              backgroundColor: Colors.transparent,
            ),
            icon: PhosphorIcon(
              PhosphorIconsLight.slidersHorizontal,
              size: 20,
              color: t.inkSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

/// Recessed flat Apple-style input sitting directly on the transparent canvas.
/// All Phosphor icons float without any background box.
class FlatRecessedField extends StatelessWidget {
  const FlatRecessedField({
    super.key,
    required this.label,
    required this.hint,
    required this.prefixIcon,
    required this.controller,
    this.obscureText = false,
    this.keyboardType,
    this.textDirection,
    this.suffix,
    this.validator,
    this.onChanged,
  });

  final String label;
  final String hint;
  final IconData prefixIcon;
  final TextEditingController controller;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextDirection? textDirection;
  final Widget? suffix;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    final t = context.watch<ThemeSettingsController>().tokens;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 7),
          child: Text(
            label,
            style: TextStyle(
              fontFamily: t.uiFont,
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: t.inkSecondary,
            ),
          ),
        ),
        TextFormField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          textDirection: textDirection,
          validator: validator,
          onChanged: onChanged,
          style: TextStyle(
            fontFamily: t.uiFont,
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: t.inkPrimary,
          ),
          cursorColor: t.primary,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              fontFamily: t.uiFont,
              fontSize: 13.5,
              fontWeight: FontWeight.w400,
              color: t.inkMuted,
            ),
            filled: true,
            fillColor: t.bgSubtle,
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            prefixIcon: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: PhosphorIcon(
                prefixIcon,
                size: 19,
                color: t.inkSecondary,
              ),
            ),
            prefixIconConstraints: const BoxConstraints(minWidth: 44, minHeight: 44),
            suffixIcon: suffix,
            suffixIconConstraints: const BoxConstraints(minWidth: 44, minHeight: 44),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(t.radiusInput),
              borderSide: BorderSide(color: t.borderHairline, width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(t.radiusInput),
              borderSide: BorderSide(color: t.primary, width: 1.4),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(t.radiusInput),
              borderSide: BorderSide(color: t.googleRed, width: 1.1),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(t.radiusInput),
              borderSide: BorderSide(color: t.googleRed, width: 1.4),
            ),
            errorStyle: TextStyle(
              fontFamily: t.uiFont,
              fontSize: 11.5,
              color: t.googleRed,
            ),
          ),
        ),
      ],
    );
  }
}

/// Primary flat muted-emerald CTA button.
class FlatPrimaryButton extends StatelessWidget {
  const FlatPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final t = context.watch<ThemeSettingsController>().tokens;

    return SizedBox(
      width: double.infinity,
      height: 52,
      child: FilledButton(
        onPressed: isLoading ? null : onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: t.primary,
          foregroundColor: t.primaryInk,
          disabledBackgroundColor: t.primary.withValues(alpha: 0.55),
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(t.radiusInput),
          ),
          textStyle: TextStyle(
            fontFamily: t.uiFont,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
        child: isLoading
            ? SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: t.primaryInk,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) ...[
                    PhosphorIcon(icon!, size: 18, color: t.primaryInk),
                    const SizedBox(width: 8),
                  ],
                  Text(label),
                ],
              ),
      ),
    );
  }
}

/// Muted Google Red CTA button with unboxed white Phosphor Google logo.
class FlatGoogleButton extends StatelessWidget {
  const FlatGoogleButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final t = context.watch<ThemeSettingsController>().tokens;

    return SizedBox(
      width: double.infinity,
      height: 52,
      child: FilledButton(
        onPressed: isLoading ? null : onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: t.googleRed,
          foregroundColor: Colors.white,
          disabledBackgroundColor: t.googleRed.withValues(alpha: 0.55),
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(t.radiusInput),
          ),
          textStyle: TextStyle(
            fontFamily: t.uiFont,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            const PhosphorIcon(
              PhosphorIconsLight.googleLogo,
              size: 19,
              color: Colors.white,
            ),
            const SizedBox(width: 9),
            Text(label),
          ],
        ),
      ),
    );
  }
}

/// Minimal hairline divider with centered Arabic word ("أو" / "ولا").
class HairlineOrDivider extends StatelessWidget {
  const HairlineOrDivider({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    final t = context.watch<ThemeSettingsController>().tokens;
    return Row(
      children: [
        Expanded(child: Container(height: 1, color: t.borderHairline)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Text(
            text,
            style: TextStyle(
              fontFamily: t.uiFont,
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: t.inkMuted,
            ),
          ),
        ),
        Expanded(child: Container(height: 1, color: t.borderHairline)),
      ],
    );
  }
}
