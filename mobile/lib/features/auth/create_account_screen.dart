import 'package:flutter/material.dart';
import '../../shared/widgets/app_icons.dart';
import 'package:provider/provider.dart';

import '../../core/data/wilayas_dz.dart';
import '../../core/l10n/app_strings.dart';
import '../../core/services/auth_service.dart';
import '../../core/theme/app_tokens.dart';
import '../../shared/widgets/ambient_backdrop.dart';
import '../../shared/widgets/apple_inputs.dart';

/// 04 · Create Account Screen
/// - TRANSPARENT form directly on muted canvas (NO white card container!)
/// - NO cultivation type selector (removed per user directive!)
/// - Searchable 58 Algerian Wilayas picker
/// - Muted Google Red CTA button
class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({
    super.key,
    required this.onBack,
    required this.onSignIn,
    required this.onAuthenticated,
  });

  final VoidCallback onBack;
  final VoidCallback onSignIn;
  final VoidCallback onAuthenticated;

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  WilayaDz _selectedWilaya = WilayaDz.defaultWilaya; // 12 · تبسة
  bool _obscure = true;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickWilaya() async {
    final t = context.read<ThemeSettingsController>().tokens;
    final s = context.read<LocaleController>().s;
    final picked = await showModalBottomSheet<WilayaDz>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _WilayaPickerSheet(
        selected: _selectedWilaya,
        searchHint: s.wilayaSearchHint,
        title: s.wilayaLabel,
        tokens: t,
      ),
    );
    if (picked != null && mounted) {
      setState(() => _selectedWilaya = picked);
    }
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final auth = context.read<AuthService>();
    final err = await auth.registerWithEmail(
      fullName: _nameCtrl.text,
      email: _emailCtrl.text,
      password: _passCtrl.text,
      wilayaCode: _selectedWilaya.code,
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
    final err = await auth.signInWithGoogle(defaultWilayaCode: _selectedWilaya.code);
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
        smokeTopRight: false,
        child: SafeArea(
          child: Column(
            children: [
              TopAuthBar(onBack: widget.onBack),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(24, 10, 24, 24),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.signUpTitle,
                          style: TextStyle(
                            fontFamily: t.headingFont,
                            fontSize: 27,
                            fontWeight: FontWeight.w700,
                            color: t.inkPrimary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          s.signUpSub,
                          style: TextStyle(
                            fontFamily: t.editorialFont,
                            fontSize: 16,
                            color: t.inkSecondary,
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Transparent inputs directly on canvas!
                        FlatRecessedField(
                          label: s.fullName,
                          hint: s.fullNameHint,
                          prefixIcon: PhosphorIconsLight.user,
                          controller: _nameCtrl,
                          validator: (v) =>
                              (v ?? '').trim().length < 2 ? s.errName : null,
                        ),
                        const SizedBox(height: 14),
                        FlatRecessedField(
                          label: s.email,
                          hint: 'mohamed@farm.dz',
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
                        const SizedBox(height: 14),

                        // Searchable 58 Wilayas selector (matches FlatRecessedField)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 7),
                          child: Text(
                            s.wilayaLabel,
                            style: TextStyle(
                              fontFamily: t.uiFont,
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: t.inkSecondary,
                            ),
                          ),
                        ),
                        Material(
                          color: t.bgSubtle,
                          borderRadius: BorderRadius.circular(t.radiusInput),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(t.radiusInput),
                            onTap: _pickWilaya,
                            child: Container(
                              height: 50,
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(t.radiusInput),
                                border: Border.all(color: t.borderHairline, width: 1),
                              ),
                              child: Row(
                                children: [
                                  PhosphorIcon(
                                    PhosphorIconsLight.mapPin,
                                    size: 19,
                                    color: t.inkSecondary,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      _selectedWilaya.displayLabel,
                                      style: TextStyle(
                                        fontFamily: t.uiFont,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: t.inkPrimary,
                                      ),
                                    ),
                                  ),
                                  PhosphorIcon(
                                    PhosphorIconsLight.caretDown,
                                    size: 16,
                                    color: t.inkMuted,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),

                        FlatRecessedField(
                          label: s.password,
                          hint: s.passwordRule,
                          prefixIcon: PhosphorIconsLight.lockSimple,
                          controller: _passCtrl,
                          obscureText: _obscure,
                          validator: (v) =>
                              (v ?? '').length < 8 ? s.errPassword : null,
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
                        const SizedBox(height: 24),

                        FlatPrimaryButton(
                          label: s.signUpBtn,
                          isLoading: auth.isLoading,
                          onPressed: _submit,
                        ),
                        const SizedBox(height: 16),
                        HairlineOrDivider(text: s.orWord),
                        const SizedBox(height: 16),
                        FlatGoogleButton(
                          label: s.googleSignUp,
                          isLoading: auth.isLoading,
                          onPressed: _google,
                        ),
                        const SizedBox(height: 20),
                        Center(
                          child: TextButton(
                            onPressed: widget.onSignIn,
                            child: RichText(
                              text: TextSpan(
                                style: TextStyle(
                                  fontFamily: t.uiFont,
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w600,
                                ),
                                children: [
                                  TextSpan(
                                    text: '${s.haveAccount}  ',
                                    style: TextStyle(color: t.inkSecondary),
                                  ),
                                  TextSpan(
                                    text: s.signIn,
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

class _WilayaPickerSheet extends StatefulWidget {
  const _WilayaPickerSheet({
    required this.selected,
    required this.title,
    required this.searchHint,
    required this.tokens,
  });

  final WilayaDz selected;
  final String title;
  final String searchHint;
  final AppTokens tokens;

  @override
  State<_WilayaPickerSheet> createState() => _WilayaPickerSheetState();
}

class _WilayaPickerSheetState extends State<_WilayaPickerSheet> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    final list = WilayaDz.all.where((w) {
      if (_query.trim().isEmpty) return true;
      return w.nameAr.contains(_query.trim()) || w.code.contains(_query.trim());
    }).toList();

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        height: MediaQuery.of(context).size.height * 0.72,
        decoration: BoxDecoration(
          color: t.bgSurface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: Column(
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: t.borderHairline,
                borderRadius: BorderRadius.circular(99),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 10),
              child: Text(
                widget.title,
                style: TextStyle(
                  fontFamily: t.headingFont,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: t.inkPrimary,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              child: TextField(
                onChanged: (v) => setState(() => _query = v),
                style: TextStyle(fontFamily: t.uiFont, color: t.inkPrimary),
                decoration: InputDecoration(
                  hintText: widget.searchHint,
                  hintStyle: TextStyle(fontFamily: t.uiFont, color: t.inkMuted),
                  filled: true,
                  fillColor: t.bgSubtle,
                  prefixIcon: PhosphorIcon(
                    PhosphorIconsLight.magnifyingGlass,
                    size: 18,
                    color: t.inkSecondary,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: t.borderHairline),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: t.borderHairline),
                  ),
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: list.length,
                itemBuilder: (_, idx) {
                  final w = list[idx];
                  final isSel = w.code == widget.selected.code;
                  return ListTile(
                    onTap: () => Navigator.of(context).pop(w),
                    leading: Text(
                      w.code,
                      style: TextStyle(
                        fontFamily: t.uiFont,
                        fontWeight: FontWeight.w700,
                        color: isSel ? t.primary : t.inkMuted,
                      ),
                    ),
                    title: Text(
                      w.nameAr,
                      style: TextStyle(
                        fontFamily: t.uiFont,
                        fontWeight: isSel ? FontWeight.w700 : FontWeight.w500,
                        color: t.inkPrimary,
                      ),
                    ),
                    trailing: isSel
                        ? PhosphorIcon(PhosphorIconsLight.check, size: 19, color: t.primary)
                        : null,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
