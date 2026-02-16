import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/subscription_plan.dart';
import '../../domain/entities/subscription_state.dart';
import '../providers/subscription_providers.dart';

final subscriptionControllerProvider =
    AsyncNotifierProvider<SubscriptionController, SubscriptionState>(
  SubscriptionController.new,
);

class SubscriptionController extends AsyncNotifier<SubscriptionState> {
  @override
  Future<SubscriptionState> build() async {
    final activePlan =
        await ref.read(subscriptionRepositoryProvider).getActivePlan();

    return SubscriptionState(
      hasActiveSubscription: activePlan != null,
      selectedPlan: SubscriptionPlan.yearly,
      activePlan: activePlan,
      isProcessingPurchase: false,
    );
  }

  void selectPlan(SubscriptionPlan plan) {
    final current = state.valueOrNull;
    if (current == null || current.isProcessingPurchase) {
      return;
    }

    state = AsyncValue.data(current.copyWith(selectedPlan: plan));
  }

  Future<void> purchaseSelectedPlan() async {
    final current = state.valueOrNull;
    if (current == null || current.isProcessingPurchase) {
      return;
    }

    state = AsyncValue.data(current.copyWith(isProcessingPurchase: true));

    state = await AsyncValue.guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 900));
      await ref
          .read(subscriptionRepositoryProvider)
          .saveActivePlan(current.selectedPlan);

      return current.copyWith(
        hasActiveSubscription: true,
        activePlan: current.selectedPlan,
        isProcessingPurchase: false,
      );
    });
  }
}
