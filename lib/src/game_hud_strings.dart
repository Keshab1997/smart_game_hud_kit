class GameHudStrings {
  final String scoreLabel;
  final String bestLabel;
  final String pausedTitle;
  final String resumeButton;
  final String restartButton;
  final String gameOverTitle;
  final String newBestBadge;
  final String reviveAdButton;
  final String playAgainButton;
  final String shareScoreButton;
  final String soundLabel;
  final String hapticsLabel;

  const GameHudStrings({
    this.scoreLabel = 'Score',
    this.bestLabel = 'Best',
    this.pausedTitle = 'Game Paused',
    this.resumeButton = 'Resume',
    this.restartButton = 'Restart',
    this.gameOverTitle = 'Game Over',
    this.newBestBadge = 'NEW BEST!',
    this.reviveAdButton = 'Watch Ad to Revive',
    this.playAgainButton = 'Play Again',
    this.shareScoreButton = 'Share Score',
    this.soundLabel = 'Sound FX',
    this.hapticsLabel = 'Vibration',
  });

  const GameHudStrings.bn({
    this.scoreLabel = 'স্কোর',
    this.bestLabel = 'সেরা',
    this.pausedTitle = 'গেম থামানো আছে',
    this.resumeButton = 'আবার খেলুন',
    this.restartButton = 'নতুন করে শুরু',
    this.gameOverTitle = 'গেম ওভার',
    this.newBestBadge = 'নতুন রেকর্ড!',
    this.reviveAdButton = 'বিজ্ঞাপন দেখে লাইফ নিন',
    this.playAgainButton = 'আবার খেলুন',
    this.shareScoreButton = 'স্কোর শেয়ার করুন',
    this.soundLabel = 'সাউন্ড',
    this.hapticsLabel = 'ভাইব্রেশন',
  });
}
