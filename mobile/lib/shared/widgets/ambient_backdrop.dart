import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_tokens.dart';

/// Muted Apple-flat ambient backdrop:
/// - Soft radial smoke washes scaled by [ThemeSettingsController.smokeIntensity]
/// - Delicate thin concentric arcs emerging STRICTLY from screen corners
/// - Zero center floating diamonds, squares, or loud gradients!
class AmbientBackdrop extends StatelessWidget {
  const AmbientBackdrop({
    super.key,
    required this.child,
    this.smokeTopRight = true,
    this.smokeCenter = false,
  });

  final Widget child;
  final bool smokeTopRight;
  final bool smokeCenter;

  @override
  Widget build(BuildContext context) {
    final t = context.watch<ThemeSettingsController>().tokens;
    final s = t.smokeIntensity;

    return ColoredBox(
      color: t.bgCanvas,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Soft muted emerald smoke wash in top corner
          if (s > 0.01)
            Positioned(
              top: -130,
              right: smokeTopRight ? -110 : null,
              left: smokeTopRight ? null : -110,
              child: IgnorePointer(
                child: Container(
                  width: 390,
                  height: 390,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        t.smokePrimary.withValues(
                          alpha: (t.smokePrimary.a * s).clamp(0.0, 0.45),
                        ),
                        t.smokePrimary.withValues(alpha: 0),
                      ],
                    ),
                  ),
                ),
              ),
            ),

          // Soft muted tomato/warm smoke wash in opposite bottom corner
          if (s > 0.01)
            Positioned(
              bottom: -120,
              left: smokeTopRight ? -115 : null,
              right: smokeTopRight ? null : -115,
              child: IgnorePointer(
                child: Container(
                  width: 360,
                  height: 360,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        t.smokeAccent.withValues(
                          alpha: (t.smokeAccent.a * s).clamp(0.0, 0.38),
                        ),
                        t.smokeAccent.withValues(alpha: 0),
                      ],
                    ),
                  ),
                ),
              ),
            ),

          // Optional whisper halo behind bare standalone Key / Leaf icon
          if (smokeCenter && s > 0.01)
            Positioned(
              top: 120,
              left: 0,
              right: 0,
              child: IgnorePointer(
                child: Center(
                  child: Container(
                    width: 280,
                    height: 280,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          t.smokePrimary.withValues(
                            alpha: (t.smokePrimary.a * 0.85 * s).clamp(0.0, 0.34),
                          ),
                          t.smokePrimary.withValues(alpha: 0),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),

          // Corner-emerging thin abstract botanical arcs (ONLY from screen corners!)
          if (t.showCornerAbstracts)
            IgnorePointer(
              child: CustomPaint(
                painter: _CornerArcsPainter(strokeColor: t.cornerStroke),
              ),
            ),

          // Actual screen content
          child,
        ],
      ),
    );
  }
}

class _CornerArcsPainter extends CustomPainter {
  _CornerArcsPainter({required this.strokeColor});
  final Color strokeColor;

  @override
  void paint(Canvas canvas, Size size) {
    final p1 = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0
      ..color = strokeColor;
    final p2 = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.85
      ..color = strokeColor.withValues(alpha: strokeColor.a * 0.78);
    final p3 = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.7
      ..color = strokeColor.withValues(alpha: strokeColor.a * 0.62);

    // Top-left corner emerging arcs
    canvas.drawCircle(const Offset(0, 0), 86, p1);
    canvas.drawCircle(const Offset(0, 0), 58, p2);
    canvas.drawOval(Rect.fromCenter(center: const Offset(-6, -4), width: 220, height: 196), p3);

    // Bottom-right corner emerging arcs
    final br = Offset(size.width, size.height);
    canvas.drawCircle(br, 88, p1);
    canvas.drawCircle(br, 60, p2);
    canvas.drawOval(
      Rect.fromCenter(center: Offset(size.width - 10, size.height + 6), width: 224, height: 186),
      p3,
    );
  }

  @override
  bool shouldRepaint(covariant _CornerArcsPainter oldDelegate) =>
      oldDelegate.strokeColor != strokeColor;
}
