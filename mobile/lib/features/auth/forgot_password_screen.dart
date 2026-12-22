import 'package:flutter/material.dart';
import '../../shared/widgets/app_icons.dart';
import 'package:provider/provider.dart';

import '../../core/l10n/app_strings.dart';
import '../../core/services/auth_service.dart';
import '../../core/theme/app_tokens.dart';
import '../../shared/widgets/ambient_backdrop.dart';
import '../../shared/widgets/apple_inputs.dart';

/// 05 · Forgot Password Screen
/// - Standalone bare floating Phosphor Light Key icon (ZERO double frame/diamond/box!)
/// - Transparent form directly on muted canvas
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({
    super.key,
    required this.onBackToLogin,
  });

  final VoidCallback onBackToLogin;

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  bool _sent = false;

  @override
  void dispose() {
    _emailCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final auth = context.read<AuthService>();
    final err = await auth.sendPasswordReset(_emailCtrl.text);
    if (!mounted) return;
    if (err != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(err)));
    } else {
      setState(() => _sent = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.watch<ThemeSettingsController>().tokens;
    final s = context.watch<LocaleController>().s;
    final auth = context.watch<AuthService>();

    return Scaffold(
      body: AmbientBackdrop(
        smokeTopRight: true,
        smokeCenter: true,
        child: SafeArea(
          child: Column(
            children: [
              TopAuthBar(onBack: widget.onBackToLogin),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(24, 34, 24, 24),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Bare standalone floating Key icon — ZERO frame or box!
                        PhosphorIcon(
                          _sent ? PhosphorIconsLight.checkCircle : PhosphorIconsLight.key,
                          size: 56,
                          color: t.primary,
                        ),
                        const SizedBox(height: 26),
                        Text(
                          _sent ? s.resetSentTitle : s.forgotTitle,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: t.headingFont,
                            fontSize: 26,
                            fontWeight: FontWeight.w700,
                            color: t.inkPrimary,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Text(
                            _sent ? s.resetSentMsg : s.forgotSub,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: t.editorialFont,
                              fontSize: 16.5,
                              height: 1.55,
                              color: t.inkSecondary,
                            ),
                          ),
                        ),
                        const SizedBox(height: 36),

                        // Transparent form directly on muted canvas!
                        if (!_sent) ...[
                          FlatRecessedField(
                            label: s.email,
                            hint: s.emailHint,
                            prefixIcon: PhosphorIconsLight.envelopeSimple,
                            controller: _emailCtrl,
                            keyboardType: TextInputType.emailAddress,
                            textDirection: TextDirection.ltr,
                            validator: (v) {
                              final val = (v ?? '').trim();
                              if (val.isEmpty || !val.contains('@')) return s.errEmail;
                              return null;
                            },
                          ),
                          const SizedBox(height: 22),
                          FlatPrimaryButton(
                            label: s.sendReset,
                            icon: PhosphorIconsLight.paperPlaneTilt,
                            isLoading: auth.isLoading,
                            onPressed: _submit,
                          ),
                        ] else
                          FlatPrimaryButton(
                            label: s.backLogin,
                            onPressed: widget.onBackToLogin,
                          ),

                        const SizedBox(height: 28),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 2),
                              child: PhosphorIcon(
                                PhosphorIconsLight.envelopeSimple,
                                size: 16,
                                color: t.accentAmber,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Flexible(
                              child: Text(
                                s.forgotHint,
                                style: TextStyle(
                                  fontFamily: t.uiFont,
                                  fontSize: 11.5,
                                  color: t.inkMuted,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 36),
                        if (!_sent)
                          TextButton(
                            onPressed: widget.onBackToLogin,
                            child: Text(
                              s.backLogin,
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
            ],
          ),
        ),
      ),
    );
  }
}
