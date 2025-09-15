import 'package:rxdart/subjects.dart';

class GameBoardBloc {
  int _numberOfGrids = 0;
  List<int> _movableTiles = [];

  final BehaviorSubject<List<int>> _gameData = BehaviorSubject.seeded([]);
  BehaviorSubject<List<int>> get gameData => _gameData;

  void initGameData(int numberOfGrids) {
    _numberOfGrids = numberOfGrids;
    List<int> gameData = List.generate(
      numberOfGrids * numberOfGrids,
      (index) => index,
    );
    gameData.shuffle();
    _gameData.add(gameData);
    moveableTiles();
  }

  void moveableTiles() {
    int fint0Pos = _gameData.value.indexOf(0);
    _movableTiles.addAll([]);
    _movableTiles = [
      fint0Pos - _numberOfGrids,
      if ((fint0Pos + 1) % _numberOfGrids != 0) fint0Pos + 1,
      if ((fint0Pos) % _numberOfGrids != 0 || fint0Pos != 0) fint0Pos - 1,
      fint0Pos + _numberOfGrids,
    ];
    _movableTiles.removeWhere(
      (element) => element < 0 || element > gameData.value.length,
    );
  }

  void solve() {
    List<int> gameData = _gameData.value;
    gameData.remove(0);
    gameData.sort();
    gameData.add(0);
    _gameData.add(gameData);
  }

  void moveTile(int tilePostion) {
    if (_movableTiles.contains(tilePostion)) {
      List<int> gameData = _gameData.value;
      final int tileValue = gameData[tilePostion];
      final int zeroPosition = _gameData.value.indexOf(0);
      gameData[tilePostion] = 0;
      gameData[zeroPosition] = tileValue;
      _gameData.add(gameData);
    }
    moveableTiles();
  }
}
