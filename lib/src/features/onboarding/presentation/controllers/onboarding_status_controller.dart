import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/onboarding_providers.dart';

final onboardingStatusControllerProvider =
    AsyncNotifierProvider<OnboardingStatusController, bool>(
  OnboardingStatusController.new,
);

class OnboardingStatusController extends AsyncNotifier<bool> {
  @override
  Future<bool> build() {
    return ref.read(onboardingRepositoryProvider).isOnboardingCompleted();
  }

  Future<void> completeOnboarding() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await ref.read(onboardingRepositoryProvider).markOnboardingCompleted();
      return true;
    });
  }
}
