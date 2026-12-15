import 'package:flutter/material.dart';

import 'core/app_scope.dart';
import 'core/app_state.dart';
import 'core/theme/app_theme.dart';
import 'data/repositories/plant_repository.dart';
import 'data/services/session_service.dart';
import 'features/splash/splash_screen.dart';

class VerdantApp extends StatefulWidget {
  const VerdantApp({super.key, required this.session, this.plantRepository});

  final SessionService session;
  final PlantRepository? plantRepository;

  @override
  State<VerdantApp> createState() => _VerdantAppState();
}

class _VerdantAppState extends State<VerdantApp> {
  late final AppState _state = AppState(
    session: widget.session,
    plants: widget.plantRepository,
  );

  @override
  void dispose() {
    _state.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScope(state: _state, child: const _VerdantMaterialApp());
  }
}

class _VerdantMaterialApp extends StatelessWidget {
  const _VerdantMaterialApp();

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    return MaterialApp(
      title: 'Verdant',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: state.themeMode,
      home: const SplashScreen(),
    );
  }
}
