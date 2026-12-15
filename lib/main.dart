import 'package:flutter/material.dart';

import 'app.dart';
import 'data/services/session_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final session = await SessionService.load();
  runApp(VerdantApp(session: session));
}
