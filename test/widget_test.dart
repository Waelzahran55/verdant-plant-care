import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:verdant/app.dart';
import 'package:verdant/data/services/session_service.dart';

void main() {
  testWidgets('first launch shows onboarding and reaches the sign-in form',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final session = await SessionService.load();

    await tester.pumpWidget(VerdantApp(session: session));
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.text('Your whole garden in one place'), findsOneWidget);

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
  });

  testWidgets('empty sign-in form shows validation messages',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final session = await SessionService.load();

    await tester.pumpWidget(VerdantApp(session: session));
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Sign in'));
    await tester.pumpAndSettle();

    expect(find.text('Please enter your email'), findsOneWidget);
    expect(find.text('Please choose a password'), findsOneWidget);
  });

  testWidgets('signing in opens the garden', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final session = await SessionService.load();

    await tester.pumpWidget(VerdantApp(session: session));
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    await tester.enterText(
        find.byType(TextFormField).at(0), 'waelzahran.dev@gmail.com');
    await tester.enterText(find.byType(TextFormField).at(1), 'verdant123');
    await tester.tap(find.text('Sign in'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 700));
    await tester.pumpAndSettle();

    expect(find.text('Your plants'), findsOneWidget);
    expect(find.text('Monstera'), findsOneWidget);
  });
}
