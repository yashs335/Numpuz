import 'package:flutter/material.dart';
import 'package:numpuz/resources/res_colors.dart';
import 'package:numpuz/screens/game_board/bloc/game_board_bloc.dart';
import 'package:numpuz/screens/home/home.dart';
import 'package:numpuz/utils/utils.dart';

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
    listen();
    super.initState();
  }

  void listen() {
    _bloc.gameData.listen((event) {
      print(
        "isListSorted(event) ${isListSorted(event) && event.last == 0} && ${event.last == 0}",
      );
      if (isListSorted(event) && event.last == 0) {
        showWinMessage();
      }
    });
  }

  void showWinMessage() async {
    await Future.delayed(const Duration(milliseconds: 500));
    if (mounted) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Congratulations!'),
          content: const Text('You have won the game!'),
          actions: [
            TextButton(
              onPressed: () => navigateTo(false),
              child: const Text('Play again'),
            ),
            TextButton(
              onPressed: () => navigateTo(true),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  void navigateTo(bool isHome) {
    Navigator.pop(context);
    isHome
        ? Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (_) => const Home()),
            (route) => false,
          )
        : Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => GameBoard(numberOfGrids: widget.numberOfGrids),
            ),
          );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ResColors.backgroundColor,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: ResColors.primaryDarkColor,
        title: const Text('NumPuz'),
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
        actions: [
          IconButton(
            onPressed: () => _bloc.solve(),
            icon: const Icon(Icons.slow_motion_video_outlined),
          ),
        ],
      ),
      body: Center(
        child: Container(
          margin: const EdgeInsets.all(12),
          padding: const EdgeInsets.all(5),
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
          child: AspectRatio(
            aspectRatio: 1,
            child: StreamBuilder<List<int>>(
              stream: _bloc.gameData,
              builder: (_, snapshot) {
                final List<int> gameData = snapshot.data ?? [];
                if (gameData.isEmpty) {
                  return const Center(child: Text("Loading..."));
                }

                return LayoutBuilder(
                  builder: (context, constraints) {
                    final tileSize =
                        constraints.maxWidth / widget.numberOfGrids;

                    return Stack(
                      children: [
                        for (int i = 0; i < gameData.length; i++)
                          if (gameData[i] != 0)
                            AnimatedPositioned(
                              key: ValueKey(gameData[i]),
                              duration: const Duration(milliseconds: 200),
                              curve: Curves.easeInOut,
                              left: (i % widget.numberOfGrids) * tileSize,
                              top: (i ~/ widget.numberOfGrids) * tileSize,
                              child: GestureDetector(
                                onTap: () => _bloc.moveTile(i),
                                onHorizontalDragStart: (_) => _bloc.moveTile(i),
                                onVerticalDragStart: (_) => _bloc.moveTile(i),
                                child: Container(
                                  height: tileSize - 5,
                                  width: tileSize - 5,
                                  margin: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    color: ResColors.primaryLightColor,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Center(
                                    child: Text(
                                      '${gameData[i]}',
                                      style: TextStyle(
                                        fontSize:
                                            (35 -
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
                    );
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
