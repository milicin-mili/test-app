import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_images.dart';
import '../../../subscription/presentation/controllers/subscription_controller.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final subscriptionState =
        ref.watch(subscriptionControllerProvider).valueOrNull;
    final activePlanTitle = subscriptionState?.activePlan?.title ?? 'Unknown';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Main Screen'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: AspectRatio(
              aspectRatio: 1.25,
              child: Image.network(
                AppImages.paywallHero,
                fit: BoxFit.cover,
                errorBuilder: (context, _, __) => Container(
                  color: const Color(0xFFE4E7EC),
                  alignment: Alignment.center,
                  child: const Icon(Icons.photo, size: 40),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                const Icon(Icons.verified_rounded),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Subscription active: $activePlanTitle plan',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          ...const [
            _ContentTile(
              title: 'Weekly briefing',
              subtitle: 'A concise overview of your premium content feed.',
            ),
            _ContentTile(
              title: 'Insights',
              subtitle: 'Personalized summaries based on your preferences.',
            ),
            _ContentTile(
              title: 'Offline notes',
              subtitle: 'Save and revisit key points without internet.',
            ),
          ],
        ],
      ),
    );
  }
}

class _ContentTile extends StatelessWidget {
  const _ContentTile({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: colorScheme.outlineVariant.withValues(alpha: 0.4),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 13,
                color: colorScheme.onSurface.withValues(alpha: 0.68),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
