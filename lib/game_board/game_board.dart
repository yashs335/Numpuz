import 'package:flutter/material.dart';
import 'package:numpuz/game_board/bloc/game_board_bloc.dart';

class GameBoard extends StatefulWidget {
  final int numberOfRows;
  const GameBoard({super.key, required this.numberOfRows});

  @override
  State<GameBoard> createState() => _GameBoardState();
}

class _GameBoardState extends State<GameBoard> {
  final GameBoardBloc _bloc = GameBoardBloc();
  @override
  void initState() {
    super.initState();
    _bloc.initGameData(widget.numberOfRows);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Game Board of ${widget.numberOfRows} Rows')),
      body: Column(
        children: [
          StreamBuilder<List<int>>(
            stream: _bloc.gameData,
            builder: (BuildContext context, AsyncSnapshot<List<int>> snapshot) {
              final List<int> gameData = snapshot.data ?? [];
              return GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: widget.numberOfRows,
                ),
                itemCount: widget.numberOfRows * widget.numberOfRows,
                itemBuilder: (context, index) => InkWell(
                  onTap: () => _bloc.moveTile(index),
                  child: Container(
                    color: gameData[index] == 0
                        ? Colors.white
                        : Colors.blueGrey,
                    child: Center(
                      child: Text(
                        gameData[index] == 0 ? "" : '${gameData[index]}',
                        style: const TextStyle(fontSize: 30),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
