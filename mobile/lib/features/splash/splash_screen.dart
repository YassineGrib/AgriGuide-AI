import 'dart:async';

import 'package:flutter/material.dart';
import '../../shared/widgets/app_icons.dart';
import 'package:provider/provider.dart';

import '../../core/l10n/app_strings.dart';
import '../../core/theme/app_tokens.dart';
import '../../shared/widgets/ambient_backdrop.dart';

/// 01 · Splash Screen
/// - Muted ambient smoke + corner-emerging arcs ONLY (zero center diamond/square)
/// - Standalone unboxed floating Phosphor Light leaf logo (zero box/ring!)
/// - Cairo Bold brand name + Amiri editorial subtitle
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key, required this.onFinished});

  final VoidCallback onFinished;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<double> _lift;
  Timer? _autoTimer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..forward();
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic);
    _lift = Tween<double>(begin: 16, end: 0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );
    _autoTimer = Timer(const Duration(milliseconds: 2600), () {
      if (mounted) widget.onFinished();
    });
  }

  @override
  void dispose() {
    _autoTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.watch<ThemeSettingsController>().tokens;
    final s = context.watch<LocaleController>().s;

    return Scaffold(
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onFinished,
        child: AmbientBackdrop(
          smokeTopRight: true,
          smokeCenter: true,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
              child: Column(
                children: [
                  const Spacer(flex: 3),
                  AnimatedBuilder(
                    animation: _controller,
                    builder: (context, child) {
                      return Opacity(
                        opacity: _fade.value,
                        child: Transform.translate(
                          offset: Offset(0, _lift.value),
                          child: child,
                        ),
                      );
                    },
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Pure floating unboxed leaf logo (zero shape/box behind it!)
                        PhosphorIcon(
                          PhosphorIconsLight.leaf,
                          size: 68,
                          color: t.primary,
                        ),
                        const SizedBox(height: 28),
                        Text(
                          s.brand,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: t.headingFont,
                            fontSize: 33,
                            fontWeight: FontWeight.w700,
                            color: t.inkPrimary,
                            height: 1.25,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          s.subtitle,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: t.editorialFont,
                            fontSize: 22,
                            fontWeight: FontWeight.w400,
                            color: t.primary,
                            height: 1.35,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'AGRIGUIDE AI',
                          textDirection: TextDirection.ltr,
                          style: TextStyle(
                            fontFamily: t.uiFont,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 3.0,
                            color: t.inkMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(flex: 3),
                  // Minimal Apple-style loading hairline
                  SizedBox(
                    width: 136,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(99),
                      child: LinearProgressIndicator(
                        minHeight: 2.5,
                        backgroundColor: t.borderHairline,
                        valueColor: AlwaysStoppedAnimation<Color>(t.primary),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    s.splashFooter,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: t.uiFont,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w500,
                      color: t.inkMuted,
                    ),
                  ),
                  const SizedBox(height: 6),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
