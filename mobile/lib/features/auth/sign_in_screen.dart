import 'package:flutter/material.dart';
import '../../shared/widgets/app_icons.dart';
import 'package:provider/provider.dart';

import '../../core/l10n/app_strings.dart';
import '../../core/services/auth_service.dart';
import '../../core/theme/app_tokens.dart';
import '../../shared/widgets/ambient_backdrop.dart';
import '../../shared/widgets/apple_inputs.dart';

/// 03 · Sign In Screen
/// - TRANSPARENT form layout directly on the muted canvas (zero white card box!)
/// - Standalone unboxed Phosphor Light leaf logo
/// - Muted Google Red CTA button
class SignInScreen extends StatefulWidget {
  const SignInScreen({
    super.key,
    required this.onBack,
    required this.onForgotPassword,
    required this.onCreateAccount,
    required this.onAuthenticated,
  });

  final VoidCallback onBack;
  final VoidCallback onForgotPassword;
  final VoidCallback onCreateAccount;
  final VoidCallback onAuthenticated;

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final auth = context.read<AuthService>();
    final err = await auth.signInWithEmail(
      email: _emailCtrl.text,
      password: _passCtrl.text,
    );
    if (!mounted) return;
    if (err != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(err)));
    } else {
      widget.onAuthenticated();
    }
  }

  Future<void> _google() async {
    final auth = context.read<AuthService>();
    final err = await auth.signInWithGoogle();
    if (!mounted) return;
    if (err != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(err)));
    } else {
      widget.onAuthenticated();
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
        child: SafeArea(
          child: Column(
            children: [
              TopAuthBar(onBack: widget.onBack),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(24, 18, 24, 24),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Unboxed floating leaf logo
                        PhosphorIcon(
                          PhosphorIconsLight.leaf,
                          size: 30,
                          color: t.primary,
                        ),
                        const SizedBox(height: 18),
                        Text(
                          s.signInTitle,
                          style: TextStyle(
                            fontFamily: t.headingFont,
                            fontSize: 28,
                            fontWeight: FontWeight.w700,
                            color: t.inkPrimary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          s.signInSub,
                          style: TextStyle(
                            fontFamily: t.editorialFont,
                            fontSize: 17,
                            color: t.inkSecondary,
                          ),
                        ),
                        const SizedBox(height: 30),

                        // Transparent form directly on canvas (NO card container!)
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
                        const SizedBox(height: 18),
                        FlatRecessedField(
                          label: s.password,
                          hint: s.passwordHint,
                          prefixIcon: PhosphorIconsLight.lockSimple,
                          controller: _passCtrl,
                          obscureText: _obscure,
                          validator: (v) {
                            if ((v ?? '').length < 6) return s.errPassword;
                            return null;
                          },
                          suffix: IconButton(
                            onPressed: () => setState(() => _obscure = !_obscure),
                            style: IconButton.styleFrom(backgroundColor: Colors.transparent),
                            icon: PhosphorIcon(
                              _obscure
                                  ? PhosphorIconsLight.eye
                                  : PhosphorIconsLight.eyeSlash,
                              size: 19,
                              color: t.inkMuted,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: TextButton(
                            onPressed: widget.onForgotPassword,
                            style: TextButton.styleFrom(
                              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                            ),
                            child: Text(
                              s.forgotLink,
                              style: TextStyle(
                                fontFamily: t.uiFont,
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                                color: t.primary,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        FlatPrimaryButton(
                          label: s.loginBtn,
                          isLoading: auth.isLoading,
                          onPressed: _submit,
                        ),
                        const SizedBox(height: 20),
                        HairlineOrDivider(text: s.orWord),
                        const SizedBox(height: 20),
                        FlatGoogleButton(
                          label: s.googleContinue,
                          isLoading: auth.isLoading,
                          onPressed: _google,
                        ),
                        const SizedBox(height: 28),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            PhosphorIcon(
                              PhosphorIconsLight.shieldCheck,
                              size: 16,
                              color: t.primary,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              s.trustLine,
                              style: TextStyle(
                                fontFamily: t.uiFont,
                                fontSize: 11.5,
                                color: t.inkMuted,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        Center(
                          child: TextButton(
                            onPressed: widget.onCreateAccount,
                            child: RichText(
                              text: TextSpan(
                                style: TextStyle(
                                  fontFamily: t.uiFont,
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w600,
                                ),
                                children: [
                                  TextSpan(
                                    text: '${s.newFarmer}  ',
                                    style: TextStyle(color: t.inkSecondary),
                                  ),
                                  TextSpan(
                                    text: s.createFree,
                                    style: TextStyle(color: t.primary),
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}
