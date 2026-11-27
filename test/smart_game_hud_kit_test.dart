import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_game_hud_kit/smart_game_hud_kit.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  test('GameHudController tracks high score, coins, and single revive per run',
      () async {
    final hud = await GameHudController.create(maxRevivesPerRun: 1);
    hud.startRun(initialLives: 1);
    await hud.addScore(420);
    await hud.addCoins(15);

    expect(hud.highScore, 420);
    expect(hud.achievedNewBestThisRun, isTrue);
    expect(await hud.spendCoins(10), isTrue);
    expect(hud.coins, 5);

    hud.loseLife();
    expect(hud.phase, GameRunPhase.gameOver);
    expect(hud.canRevive, isTrue);

    expect(hud.reviveFromReward(), isTrue);
    expect(hud.phase, GameRunPhase.playing);

    hud.loseLife();
    expect(hud.canRevive, isFalse);
  });

  testWidgets('Bangla GameTopHudBar and GameOverOverlayCard revive work',
      (tester) async {
    final hud = await GameHudController.create();
    hud.startRun();
    await hud.addScore(88);
    hud.loseLife();

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Column(
            children: [
              GameTopHudBar(
                controller: hud,
                strings: const GameHudStrings.bn(),
              ),
              GameOverOverlayCard(
                controller: hud,
                strings: const GameHudStrings.bn(),
                onRequestRewardedRevive: () async => true,
                onPlayAgain: hud.startRun,
              ),
            ],
          ),
        ),
      ),
    );

    expect(find.text('নতুন রেকর্ড!'), findsOneWidget);
    await tester.tap(find.text('বিজ্ঞাপন দেখে লাইফ নিন'));
    await tester.pumpAndSettle();
    expect(hud.phase, GameRunPhase.playing);
  });
}
