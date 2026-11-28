# smart_game_hud_kit

Casual Flutter game HUD kit — persistent high-score & coin wallet, run lifecycle, and rewarded-ad revive, in English + বাংলা:

- **`GameHudController`** — one `ChangeNotifier` for the whole run: score, lives, coins, pause/resume, game-over, with high score / coins / sound / haptics persisted via `shared_preferences`
- **Rewarded revive built in** — `canRevive` + `reviveFromReward()` with a per-run cap (`maxRevivesPerRun`), wired to any ad SDK through a single callback
- **`GameTopHudBar`** — Material 3 top bar showing live score, best, coins, lives
- **`GameOverOverlayCard`** — game-over overlay with *New Best* celebration, optional **Revive (watch ad)** button, Play Again, and Share Score
- **EN / বাংলা strings** — pass `GameHudStrings.bn()` and every label switches
- **Engine-agnostic** — plain `ChangeNotifier`; works with Flame, CustomPainter loops, or plain widgets

## Install

```yaml
dependencies:
  smart_game_hud_kit:
    git:
      url: https://github.com/Keshab1997/smart_game_hud_kit.git
      ref: main
```

## Quick Start

```dart
import 'package:smart_game_hud_kit/smart_game_hud_kit.dart';

final hud = await GameHudController.create(maxRevivesPerRun: 1);

// Run lifecycle:
hud.startRun(initialLives: 3);
await hud.addScore(10);
await hud.addCoins(5);
hud.loseLife();                 // at 0 lives -> phase == GameRunPhase.gameOver

// HUD on top of your game:
GameTopHudBar(controller: hud, strings: const GameHudStrings.bn());

// Game-over overlay with rewarded revive:
if (hud.phase == GameRunPhase.gameOver)
  GameOverOverlayCard(
    controller: hud,
    strings: const GameHudStrings.bn(),
    onRequestRewardedRevive: () async {
      final ok = await myAds.showRewarded();   // any ad SDK
      return ok;                               // true -> hud.reviveFromReward()
    },
    onPlayAgain: () => hud.startRun(initialLives: 3),
    onShareScore: () => share('My score: ${hud.score}!'),
  );
```

## API

| Symbol | What it does |
|---|---|
| `GameHudController.create({prefs, maxRevivesPerRun})` | async factory, restores saved high score / coins / toggles |
| `startRun` / `addScore` / `addCoins` / `spendCoins` / `loseLife` / `pause` / `resume` | run + wallet operations (high score & coins auto-persist) |
| `canRevive` / `reviveFromReward({restoredLives})` | rewarded-ad revive gate, capped per run |
| `phase` (`GameRunPhase.idle/playing/paused/gameOver`), `achievedNewBestThisRun` | state for your game loop & UI |
| `setSoundEnabled` / `setHapticsEnabled` | persisted user toggles |
| `GameTopHudBar` / `GameOverOverlayCard` | drop-in Material 3 HUD widgets |
| `GameHudStrings` / `GameHudStrings.bn()` | all labels, English / বাংলা |
