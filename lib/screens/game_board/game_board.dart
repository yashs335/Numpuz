import 'package:flutter/material.dart';
import 'package:numpuz/resources/res_colors.dart';
import 'package:numpuz/screens/game_board/bloc/game_board_bloc.dart';

class GameBoard extends StatefulWidget {
  final int numberOfGrids;
  const GameBoard({super.key, required this.numberOfGrids});

  @override
  State<GameBoard> createState() => _GameBoardState();
}

class _GameBoardState extends State<GameBoard> {
  final GameBoardBloc _bloc = GameBoardBloc();

  @override
  void initState() {
    _bloc.initGameData(widget.numberOfGrids);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ResColors.backgroundColor,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: ResColors.primaryDarkColor,
        title: Text('NumPuz'),
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: ResColors.backgroundColor,
          ),
        ),
        leadingWidth: 50,
        titleTextStyle: TextStyle(
          fontSize: 35,
          color: ResColors.backgroundColor,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: Center(
        child: Container(
          margin: EdgeInsets.all(12),
          padding: EdgeInsets.all(5),
          decoration: BoxDecoration(
            border: Border.all(
              color: ResColors.primaryDarkColor.withValues(alpha: 0.5),
              width: 10,
            ),
            borderRadius: BorderRadius.circular(12),
            color: ResColors.backgroundColor.withValues(alpha: 0.1),
            boxShadow: [
              BoxShadow(
                color: ResColors.textColor,
                spreadRadius: 5,
                blurRadius: 7,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: StreamBuilder<List<int>>(
            stream: _bloc.gameData,
            builder: (BuildContext context, AsyncSnapshot<List<int>> snapshot) {
              final List<int> gameData = snapshot.data ?? [];
              return gameData.isEmpty
                  ? const Center(child: Text('No Game Data'))
                  : GridView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: widget.numberOfGrids,
                      ),
                      itemCount: widget.numberOfGrids * widget.numberOfGrids,
                      itemBuilder: (context, index) => Stack(
                        children: [
                          AnimatedPositioned(
                            curve: Curves.linear,
                            duration: const Duration(microseconds: 300),
                            child: GestureDetector(
                              onVerticalDragStart: (details) =>
                                  _bloc.moveTile(index),
                              onHorizontalDragStart: (details) =>
                                  _bloc.moveTile(index),
                              onTap: () => _bloc.moveTile(index),
                              child: Container(
                                margin: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  color: gameData[index] == 0
                                      ? ResColors.backgroundColor.withValues(
                                          alpha: 0.5,
                                        )
                                      : ResColors.primaryLightColor,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Center(
                                  child: Text(
                                    gameData[index] == 0
                                        ? ""
                                        : '${gameData[index]}',
                                    style: TextStyle(
                                      fontSize:
                                          (30 -
                                          widget.numberOfGrids.toDouble()),
                                      color: ResColors.textColor,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
            },
          ),
        ),
      ),

      // Column(
      //   children: [

      //     StreamBuilder<List<int>>(
      //       stream: _bloc.gameData,
      //       builder: (BuildContext context, AsyncSnapshot<List<int>> snapshot) {
      //         final List<int> gameData = snapshot.data ?? [];
      //         return GridView.builder(
      //           physics: const NeverScrollableScrollPhysics(),
      //           shrinkWrap: true,
      //           gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      //             crossAxisCount: widget.numberOfRows,
      //           ),
      //           itemCount: widget.numberOfRows * widget.numberOfRows,
      // itemBuilder: (context, index) => InkWell(
      //   onTap: () => _bloc.moveTile(index),
      //   child: AnimatedPositioned(
      //     duration: const Duration(milliseconds: 300),
      //     curve: Curves.easeInBack,
      //     child: Container(
      //       margin: const EdgeInsets.all(4),
      //       decoration: BoxDecoration(
      //         color: gameData[index] == 0
      //             ? Colors.white
      //             : Colors.blueGrey,
      //         borderRadius: BorderRadius.circular(12),
      //       ),
      //       child: Center(
      //         child: Text(
      //           gameData[index] == 0 ? "" : '${gameData[index]}',
      //           style: const TextStyle(fontSize: 30),
      //         ),
      //       ),
      //     ),
      //   ),
      // ),
      //         );
      //       },
      //     ),
      //   ],
      // ),
    );
  }
}
