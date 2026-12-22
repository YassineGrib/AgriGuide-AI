import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../firebase_options.dart';

class AppUserSession {
  const AppUserSession({
    required this.uid,
    required this.displayName,
    required this.email,
    required this.wilayaCode,
    required this.provider,
  });

  final String uid;
  final String displayName;
  final String email;
  final String wilayaCode;
  final String provider; // 'password' | 'google' | 'firebase'
}

/// Auth abstraction wrapping Firebase Auth + Google Sign-In v7 when configured,
/// with a clean zero-crash local preview session before Firebase keys are added.
class AuthService extends ChangeNotifier {
  AppUserSession? _currentUser;
  bool _loading = false;
  bool _googleInitialized = false;

  AppUserSession? get currentUser => _currentUser;
  bool get isLoading => _loading;
  bool get isFirebaseLive => DefaultFirebaseOptions.isConfigured;

  Future<String?> signInWithEmail({
    required String email,
    required String password,
  }) async {
    _loading = true;
    notifyListeners();
    try {
      if (DefaultFirebaseOptions.isConfigured) {
        final cred = await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: email.trim(),
          password: password,
        );
        final u = cred.user!;
        _currentUser = AppUserSession(
          uid: u.uid,
          displayName: u.displayName ?? email.split('@').first,
          email: u.email ?? email,
          wilayaCode: '12',
          provider: 'firebase',
        );
      } else {
        await Future<void>.delayed(const Duration(milliseconds: 550));
        _currentUser = AppUserSession(
          uid: 'preview-farmer-01',
          displayName: email.split('@').first,
          email: email.trim(),
          wilayaCode: '12',
          provider: 'password',
        );
      }
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message ?? 'تعذر تسجيل الدخول';
    } catch (_) {
      return 'حدث خطأ غير متوقع';
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<String?> registerWithEmail({
    required String fullName,
    required String email,
    required String password,
    required String wilayaCode,
  }) async {
    _loading = true;
    notifyListeners();
    try {
      if (DefaultFirebaseOptions.isConfigured) {
        final cred = await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: email.trim(),
          password: password,
        );
        await cred.user?.updateDisplayName(fullName.trim());
        final u = cred.user!;
        _currentUser = AppUserSession(
          uid: u.uid,
          displayName: fullName.trim(),
          email: u.email ?? email,
          wilayaCode: wilayaCode,
          provider: 'firebase',
        );
      } else {
        await Future<void>.delayed(const Duration(milliseconds: 600));
        _currentUser = AppUserSession(
          uid: 'preview-new-01',
          displayName: fullName.trim(),
          email: email.trim(),
          wilayaCode: wilayaCode,
          provider: 'password',
        );
      }
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message ?? 'تعذر إنشاء الحساب';
    } catch (_) {
      return 'حدث خطأ غير متوقع';
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<String?> signInWithGoogle({String defaultWilayaCode = '12'}) async {
    _loading = true;
    notifyListeners();
    try {
      if (DefaultFirebaseOptions.isConfigured) {
        if (!_googleInitialized) {
          await GoogleSignIn.instance.initialize();
          _googleInitialized = true;
        }
        final account = await GoogleSignIn.instance.authenticate();
        final idToken = account.authentication.idToken;
        final cred = GoogleAuthProvider.credential(idToken: idToken);
        final res = await FirebaseAuth.instance.signInWithCredential(cred);
        final u = res.user!;
        _currentUser = AppUserSession(
          uid: u.uid,
          displayName: u.displayName ?? account.displayName ?? 'فلاح',
          email: u.email ?? account.email,
          wilayaCode: defaultWilayaCode,
          provider: 'google',
        );
      } else {
        await Future<void>.delayed(const Duration(milliseconds: 500));
        _currentUser = AppUserSession(
          uid: 'preview-google-01',
          displayName: 'فلاح عبر Google',
          email: 'farmer.dz@gmail.com',
          wilayaCode: defaultWilayaCode,
          provider: 'google',
        );
      }
      return null;
    } catch (_) {
      return 'تعذر تسجيل الدخول عبر Google';
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<String?> sendPasswordReset(String email) async {
    _loading = true;
    notifyListeners();
    try {
      if (DefaultFirebaseOptions.isConfigured) {
        await FirebaseAuth.instance.sendPasswordResetEmail(email: email.trim());
      } else {
        await Future<void>.delayed(const Duration(milliseconds: 550));
      }
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message ?? 'تعذر إرسال رابط الاستعادة';
    } catch (_) {
      return 'حدث خطأ غير متوقع';
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> signOut() async {
    if (DefaultFirebaseOptions.isConfigured) {
      await FirebaseAuth.instance.signOut();
      if (_googleInitialized) {
        await GoogleSignIn.instance.signOut();
      }
    }
    _currentUser = null;
    notifyListeners();
  }
}
