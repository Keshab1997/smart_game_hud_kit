import 'package:flutter/material.dart';

import 'game_hud_controller.dart';
import 'game_hud_strings.dart';

class GameTopHudBar extends StatelessWidget {
  final GameHudController controller;
  final GameHudStrings strings;

  const GameTopHudBar({
    super.key,
    required this.controller,
    this.strings = const GameHudStrings(),
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: scheme.surface.withValues(alpha: 0.88),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: scheme.outlineVariant),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '${strings.scoreLabel}: ${controller.score}',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    '${strings.bestLabel}: ${controller.highScore}',
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                ],
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.monetization_on_rounded, size: 18),
                  const SizedBox(width: 4),
                  Text('${controller.coins}'),
                  const SizedBox(width: 10),
                  const Icon(Icons.favorite_rounded, size: 18),
                  const SizedBox(width: 4),
                  Text('${controller.lives}'),
                  const SizedBox(width: 6),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    icon: const Icon(Icons.pause_circle_outline_rounded),
                    onPressed: controller.pause,
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class GameOverOverlayCard extends StatelessWidget {
  final GameHudController controller;
  final GameHudStrings strings;
  final Future<bool> Function()? onRequestRewardedRevive;
  final VoidCallback onPlayAgain;
  final VoidCallback? onShareScore;

  const GameOverOverlayCard({
    super.key,
    required this.controller,
    this.strings = const GameHudStrings(),
    this.onRequestRewardedRevive,
    required this.onPlayAgain,
    this.onShareScore,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        return Card(
          margin: const EdgeInsets.all(20),
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (controller.achievedNewBestThisRun)
                  Center(
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: scheme.tertiaryContainer,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        strings.newBestBadge,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: scheme.onTertiaryContainer,
                              fontWeight: FontWeight.w800,
                            ),
                      ),
                    ),
                  ),
                Text(
                  strings.gameOverTitle,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w900,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${strings.scoreLabel}: ${controller.score}  •  ${strings.bestLabel}: ${controller.highScore}',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 16),
                if (controller.canRevive &&
                    onRequestRewardedRevive != null) ...[
                  FilledButton.icon(
                    icon: const Icon(Icons.play_circle_fill_rounded),
                    label: Text(strings.reviveAdButton),
                    onPressed: () async {
                      final rewarded = await onRequestRewardedRevive!();
                      if (rewarded) {
                        controller.reviveFromReward();
                      }
                    },
                  ),
                  const SizedBox(height: 8),
                ],
                FilledButton.tonalIcon(
                  icon: const Icon(Icons.replay_rounded),
                  label: Text(strings.playAgainButton),
                  onPressed: onPlayAgain,
                ),
                if (onShareScore != null) ...[
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    icon: const Icon(Icons.share_outlined),
                    label: Text(strings.shareScoreButton),
                    onPressed: onShareScore,
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
