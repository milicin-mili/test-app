import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/flow/app_entry_point.dart';
import 'core/flow/app_flow_provider.dart';
import 'core/ui/app_theme.dart';
import 'features/home/presentation/screens/home_screen.dart';
import 'features/onboarding/presentation/controllers/onboarding_status_controller.dart';
import 'features/onboarding/presentation/screens/onboarding_screen.dart';
import 'features/subscription/presentation/controllers/subscription_controller.dart';
import 'features/subscription/presentation/screens/paywall_screen.dart';

class OnboardingApp extends StatelessWidget {
  const OnboardingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Onboarding Demo',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const AppFlowGate(),
    );
  }
}

class AppFlowGate extends ConsumerWidget {
  const AppFlowGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entryPointAsync = ref.watch(appEntryPointProvider);

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 250),
      child: entryPointAsync.when(
        loading: () => const _LoadingStateView(key: ValueKey('loading')),
        error: (error, _) => _ErrorStateView(
          key: const ValueKey('error'),
          message: error.toString(),
          onRetry: () {
            ref.invalidate(onboardingStatusControllerProvider);
            ref.invalidate(subscriptionControllerProvider);
          },
        ),
        data: (entryPoint) {
          return switch (entryPoint) {
            AppEntryPoint.onboarding =>
              const OnboardingScreen(key: ValueKey('onboarding')),
            AppEntryPoint.paywall =>
              const PaywallScreen(key: ValueKey('paywall')),
            AppEntryPoint.home => const HomeScreen(key: ValueKey('home')),
          };
        },
      ),
    );
  }
}

class _LoadingStateView extends StatelessWidget {
  const _LoadingStateView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}

class _ErrorStateView extends StatelessWidget {
  const _ErrorStateView({
    required this.message,
    required this.onRetry,
    super.key,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Something went wrong',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 13),
              ),
              const SizedBox(height: 20),
              FilledButton(onPressed: onRetry, child: const Text('Retry')),
            ],
          ),
        ),
      ),
    );
  }
}
