import 'package:flutter/material.dart';

import '../data/models/plant.dart';
import '../data/repositories/plant_repository.dart';
import '../data/services/session_service.dart';

class AppState extends ChangeNotifier {
  AppState({required this.session, PlantRepository? plants})
      : plants = plants ?? PlantRepository.sample();

  final SessionService session;
  final PlantRepository plants;

  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  bool get isSignedIn => session.isSignedIn;
  String get userName => session.displayName;
  String get userEmail => session.userEmail;
  bool get onboardingSeen => session.onboardingSeen;

  void setThemeMode(ThemeMode mode) {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
  }

  Future<void> completeOnboarding() async {
    await session.markOnboardingSeen();
    notifyListeners();
  }

  Future<void> signIn({required String email}) async {
    await session.signIn(email: email);
    notifyListeners();
  }

  Future<void> signUp({required String name, required String email}) async {
    await session.signUp(name: name, email: email);
    notifyListeners();
  }

  Future<void> signOut() async {
    await session.signOut();
    notifyListeners();
  }

  void water(Plant plant) {
    plants.water(plant.id);
    notifyListeners();
  }

  void resetGarden() {
    plants.reset();
    notifyListeners();
  }
}
