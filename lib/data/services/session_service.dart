import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SessionService {
  SessionService._(
    this._prefs, {
    required bool signedIn,
    required String name,
    required String email,
    required bool onboardingSeen,
  })  : _signedIn = signedIn,
        _name = name,
        _email = email,
        _onboardingSeen = onboardingSeen;

  static const _kSignedIn = 'verdant.signed_in';
  static const _kName = 'verdant.user_name';
  static const _kEmail = 'verdant.user_email';
  static const _kOnboarding = 'verdant.onboarding_seen';

  final SharedPreferences? _prefs;

  bool _signedIn;
  String _name;
  String _email;
  bool _onboardingSeen;

  bool get isSignedIn => _signedIn;
  bool get onboardingSeen => _onboardingSeen;
  String get userEmail => _email;
  String get displayName {
    if (_name.trim().isNotEmpty) return _name.trim();
    if (_email.isEmpty) return 'Plant lover';
    final local = _email.split('@').first.replaceAll(RegExp(r'[._-]+'), ' ');
    return local
        .split(' ')
        .where((word) => word.isNotEmpty)
        .map((word) => word[0].toUpperCase() + word.substring(1))
        .join(' ');
  }

  static Future<SessionService> load() async {
    SharedPreferences? prefs;
    try {
      prefs = await SharedPreferences.getInstance();
    } catch (error) {
      debugPrint(
          'Verdant: local storage unavailable, session stays in memory ($error)');
    }
    return SessionService._(
      prefs,
      signedIn: prefs?.getBool(_kSignedIn) ?? false,
      name: prefs?.getString(_kName) ?? '',
      email: prefs?.getString(_kEmail) ?? '',
      onboardingSeen: prefs?.getBool(_kOnboarding) ?? false,
    );
  }

  Future<void> signIn({required String email}) async {
    _signedIn = true;
    _email = email;
    await _persist();
  }

  Future<void> signUp({required String name, required String email}) async {
    _signedIn = true;
    _name = name;
    _email = email;
    await _persist();
  }

  Future<void> signOut() async {
    _signedIn = false;
    await _persist();
  }

  Future<void> markOnboardingSeen() async {
    _onboardingSeen = true;
    await _persist();
  }

  Future<void> _persist() async {
    final prefs = _prefs;
    if (prefs == null) return;
    try {
      await prefs.setBool(_kSignedIn, _signedIn);
      await prefs.setString(_kName, _name);
      await prefs.setString(_kEmail, _email);
      await prefs.setBool(_kOnboarding, _onboardingSeen);
    } catch (error) {
      debugPrint('Verdant: could not persist the session ($error)');
    }
  }
}
