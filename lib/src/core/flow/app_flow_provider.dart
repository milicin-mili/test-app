import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/onboarding/presentation/controllers/onboarding_status_controller.dart';
import '../../features/subscription/presentation/controllers/subscription_controller.dart';
import 'app_entry_point.dart';

final appEntryPointProvider = Provider<AsyncValue<AppEntryPoint>>((ref) {
  final onboardingStatus = ref.watch(onboardingStatusControllerProvider);
  final subscriptionStatus = ref.watch(subscriptionControllerProvider);

  if (onboardingStatus.hasError) {
    return AsyncValue.error(
      onboardingStatus.error!,
      onboardingStatus.stackTrace ?? StackTrace.current,
    );
  }

  if (subscriptionStatus.hasError) {
    return AsyncValue.error(
      subscriptionStatus.error!,
      subscriptionStatus.stackTrace ?? StackTrace.current,
    );
  }

  if (onboardingStatus.isLoading || subscriptionStatus.isLoading) {
    return const AsyncValue.loading();
  }

  final isOnboardingCompleted = onboardingStatus.requireValue;
  if (!isOnboardingCompleted) {
    return const AsyncValue.data(AppEntryPoint.onboarding);
  }

  final hasSubscription = subscriptionStatus.requireValue.hasActiveSubscription;

  return AsyncValue.data(
    hasSubscription ? AppEntryPoint.home : AppEntryPoint.paywall,
  );
});
