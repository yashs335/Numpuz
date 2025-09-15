import 'package:rxdart/subjects.dart';

class GameBoardBloc {
  int _numberOfGrids = 0;

  final BehaviorSubject<List<int>> _gameData = BehaviorSubject.seeded([]);
  BehaviorSubject<List<int>> get gameData => _gameData;

  final BehaviorSubject<List<int>> _movableTiles = BehaviorSubject.seeded([]);
  BehaviorSubject<List<int>> get movableTiles => _movableTiles;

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
    List<int> movableNumbers = [
      fint0Pos - _numberOfGrids,
      if ((fint0Pos + 1) % _numberOfGrids != 0) fint0Pos + 1,
      if ((fint0Pos) % _numberOfGrids != 0 || fint0Pos != 0) fint0Pos - 1,
      fint0Pos + _numberOfGrids,
    ];
    movableNumbers.removeWhere(
      (element) => element < 0 || element > gameData.value.length,
    );
    _movableTiles.add(movableNumbers);
  }
}
