import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:onboarding/src/app.dart';
import 'package:onboarding/src/core/providers/core_providers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Onboarding is shown for a new user',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final sharedPreferences = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(sharedPreferences),
        ],
        child: const OnboardingApp(),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Welcome'), findsOneWidget);
    expect(find.text('Choose your plan'), findsNothing);
    expect(find.text('Main Screen'), findsNothing);
  });

  testWidgets('Purchased user opens main screen directly', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'onboarding_completed': true,
      'active_subscription_plan': 'yearly',
    });
    final sharedPreferences = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(sharedPreferences),
        ],
        child: const OnboardingApp(),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Main Screen'), findsOneWidget);
    expect(find.text('Welcome'), findsNothing);
    expect(find.text('Choose your plan'), findsNothing);
  });

  testWidgets('User can finish onboarding and purchase subscription', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final sharedPreferences = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(sharedPreferences),
        ],
        child: const OnboardingApp(),
      ),
    );

    await tester.pumpAndSettle();
    expect(find.text('Welcome'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Unlock Premium'), findsOneWidget);

    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();
    expect(find.text('Choose your plan'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.byType(FilledButton),
      220,
      scrollable: find.byType(Scrollable),
    );
    await tester.tap(find.byType(FilledButton));
    await tester.pump(const Duration(milliseconds: 950));
    await tester.pumpAndSettle();

    expect(find.text('Main Screen'), findsOneWidget);
  });
}
