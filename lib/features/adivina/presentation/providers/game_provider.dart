import 'package:flutter/foundation.dart';

enum GameResult { playing, won, lost }

class GameProvider extends ChangeNotifier {
  static const int maxAttempts = 7;

  int _low = 1;
  int _high = 100;
  int _currentGuess = 50;
  int _attempts = 0;
  GameResult _result = GameResult.playing;
  String _message = 'Piensa en un número entre 1 y 100';
  final List<int> _history = [];

  int get low => _low;
  int get high => _high;
  int get currentGuess => _currentGuess;
  int get attempts => _attempts;
  int get remainingAttempts => maxAttempts - _attempts;
  GameResult get result => _result;
  String get message => _message;
  List<int> get history => List.unmodifiable(_history);
  bool get isPlaying => _result == GameResult.playing;

  void startNewGame() {
    _low = 1;
    _high = 100;
    _currentGuess = 50;
    _attempts = 0;
    _result = GameResult.playing;
    _message = 'Piensa en un número entre 1 y 100';
    _history.clear();
    notifyListeners();
  }

  void higher() {
    if (_result != GameResult.playing) return;
    if (_currentGuess >= 100) {
      _message = 'No puede ser mayor. ¿Estás seguro?';
      notifyListeners();
      return;
    }
    _low = _currentGuess + 1;
    _makeGuess();
  }

  void lower() {
    if (_result != GameResult.playing) return;
    if (_currentGuess <= 1) {
      _message = 'No puede ser menor. ¿Estás seguro?';
      notifyListeners();
      return;
    }
    _high = _currentGuess - 1;
    _makeGuess();
  }

  void correct() {
    if (_result != GameResult.playing) return;
    _history.add(_currentGuess);
    _attempts++;
    _result = GameResult.won;
    _message = '¡Adiviné tu número en $_attempts intentos!';
    notifyListeners();
  }

  void _makeGuess() {
    _history.add(_currentGuess);
    _attempts++;

    if (_attempts >= maxAttempts || _low > _high) {
      _result = GameResult.lost;
      _message = _low > _high
          ? 'No hay número válido en ese rango. ¡Tramposo!'
          : 'No pude adivinar en $maxAttempts intentos. ¡Ganaste!';
      notifyListeners();
      return;
    }

    _currentGuess = (_low + _high) ~/ 2;
    _message = '¿Tu número es $_currentGuess?';
    notifyListeners();
  }
}
