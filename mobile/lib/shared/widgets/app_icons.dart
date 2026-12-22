import 'package:flutter/widgets.dart';

/// Flutter 3.50-compatible Phosphor Light icon definitions backed directly by
/// the bundled `assets/fonts/Phosphor-Light.ttf` font (zero IconData subclassing).
class PhosphorIconsLight {
  const PhosphorIconsLight._();

  static const String _family = 'PhosphorLight';

  static const IconData leaf = IconData(0xe2da, fontFamily: _family);
  static const IconData envelopeSimple = IconData(0xe218, fontFamily: _family);
  static const IconData lockSimple = IconData(0xe308, fontFamily: _family);
  static const IconData eye = IconData(0xe220, fontFamily: _family);
  static const IconData eyeSlash = IconData(0xe224, fontFamily: _family);
  static const IconData user = IconData(0xe4c2, fontFamily: _family);
  static const IconData mapPin = IconData(0xe316, fontFamily: _family);
  static const IconData arrowRight = IconData(0xe06c, fontFamily: _family);
  static const IconData arrowLeft = IconData(0xe058, fontFamily: _family);
  static const IconData key = IconData(0xe2d6, fontFamily: _family);
  static const IconData paperPlaneTilt = IconData(0xe398, fontFamily: _family);
  static const IconData translate = IconData(0xe4a2, fontFamily: _family);
  static const IconData sparkle = IconData(0xe6a2, fontFamily: _family);
  static const IconData check = IconData(0xe182, fontFamily: _family);
  static const IconData checkCircle = IconData(0xe184, fontFamily: _family);
  static const IconData googleLogo = IconData(0xe292, fontFamily: _family);
  static const IconData palette = IconData(0xe6c8, fontFamily: _family);
  static const IconData textAa = IconData(0xe6ee, fontFamily: _family);
  static const IconData slidersHorizontal = IconData(0xe434, fontFamily: _family);
  static const IconData shieldCheck = IconData(0xe40c, fontFamily: _family);
  static const IconData drop = IconData(0xe210, fontFamily: _family);
  static const IconData coins = IconData(0xe78e, fontFamily: _family);
  static const IconData caretDown = IconData(0xe136, fontFamily: _family);
  static const IconData signOut = IconData(0xe42a, fontFamily: _family);
  static const IconData magnifyingGlass = IconData(0xe30c, fontFamily: _family);
  static const IconData sun = IconData(0xe472, fontFamily: _family);
  static const IconData houseLine = IconData(0xe2c4, fontFamily: _family);
  static const IconData bell = IconData(0xe0ce, fontFamily: _family);
  static const IconData chartBar = IconData(0xe150, fontFamily: _family);
  static const IconData plant = IconData(0xebae, fontFamily: _family);
}

/// Strictly floating unboxed Phosphor Light icon (never wraps in a background box).
class PhosphorIcon extends StatelessWidget {
  const PhosphorIcon(
    this.icon, {
    super.key,
    this.size = 20,
    this.color,
  });

  final IconData icon;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Icon(icon, size: size, color: color);
  }
}
