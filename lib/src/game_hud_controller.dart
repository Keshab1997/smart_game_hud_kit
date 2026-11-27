import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum GameRunPhase {
  idle,
  playing,
  paused,
  gameOver,
}

class GameHudController extends ChangeNotifier {
  static const String _kHighScoreKey = 'game_hud.high_score';
  static const String _kCoinsKey = 'game_hud.coins';
  static const String _kSoundKey = 'game_hud.sound_enabled';
  static const String _kHapticsKey = 'game_hud.haptics_enabled';

  final SharedPreferences _prefs;
  final int maxRevivesPerRun;

  GameRunPhase _phase = GameRunPhase.idle;
  int _score = 0;
  int _highScore = 0;
  int _coins = 0;
  int _lives = 1;
  int _revivesUsed = 0;
  bool _achievedNewBestThisRun = false;
  bool _soundEnabled = true;
  bool _hapticsEnabled = true;

  GameHudController._({
    required SharedPreferences prefs,
    required this.maxRevivesPerRun,
  }) : _prefs = prefs {
    _highScore = _prefs.getInt(_kHighScoreKey) ?? 0;
    _coins = _prefs.getInt(_kCoinsKey) ?? 0;
    _soundEnabled = _prefs.getBool(_kSoundKey) ?? true;
    _hapticsEnabled = _prefs.getBool(_kHapticsKey) ?? true;
  }

  static Future<GameHudController> create({
    SharedPreferences? prefs,
    int maxRevivesPerRun = 1,
  }) async {
    final p = prefs ?? await SharedPreferences.getInstance();
    return GameHudController._(
      prefs: p,
      maxRevivesPerRun: maxRevivesPerRun < 0 ? 0 : maxRevivesPerRun,
    );
  }

  GameRunPhase get phase => _phase;
  int get score => _score;
  int get highScore => _highScore;
  int get coins => _coins;
  int get lives => _lives;
  bool get achievedNewBestThisRun => _achievedNewBestThisRun;
  bool get soundEnabled => _soundEnabled;
  bool get hapticsEnabled => _hapticsEnabled;
  bool get canRevive =>
      _phase == GameRunPhase.gameOver && _revivesUsed < maxRevivesPerRun;

  void startRun({int initialLives = 1}) {
    _score = 0;
    _lives = initialLives < 1 ? 1 : initialLives;
    _revivesUsed = 0;
    _achievedNewBestThisRun = false;
    _phase = GameRunPhase.playing;
    notifyListeners();
  }

  Future<void> addScore(int delta) async {
    if (_phase != GameRunPhase.playing || delta <= 0) return;
    _score += delta;
    if (_score > _highScore) {
      _highScore = _score;
      _achievedNewBestThisRun = true;
      await _prefs.setInt(_kHighScoreKey, _highScore);
    }
    notifyListeners();
  }

  Future<void> addCoins(int amount) async {
    if (amount <= 0) return;
    _coins += amount;
    await _prefs.setInt(_kCoinsKey, _coins);
    notifyListeners();
  }

  Future<bool> spendCoins(int cost) async {
    if (cost <= 0) return true;
    if (_coins < cost) return false;
    _coins -= cost;
    await _prefs.setInt(_kCoinsKey, _coins);
    notifyListeners();
    return true;
  }

  void loseLife() {
    if (_phase != GameRunPhase.playing) return;
    _lives -= 1;
    if (_lives <= 0) {
      _lives = 0;
      _phase = GameRunPhase.gameOver;
    }
    notifyListeners();
  }

  void pause() {
    if (_phase == GameRunPhase.playing) {
      _phase = GameRunPhase.paused;
      notifyListeners();
    }
  }

  void resume() {
    if (_phase == GameRunPhase.paused) {
      _phase = GameRunPhase.playing;
      notifyListeners();
    }
  }

  bool reviveFromReward({int restoredLives = 1}) {
    if (!canRevive) return false;
    _revivesUsed += 1;
    _lives = restoredLives < 1 ? 1 : restoredLives;
    _phase = GameRunPhase.playing;
    notifyListeners();
    return true;
  }

  Future<void> setSoundEnabled(bool enabled) async {
    _soundEnabled = enabled;
    await _prefs.setBool(_kSoundKey, enabled);
    notifyListeners();
  }

  Future<void> setHapticsEnabled(bool enabled) async {
    _hapticsEnabled = enabled;
    await _prefs.setBool(_kHapticsKey, enabled);
    notifyListeners();
  }
}
