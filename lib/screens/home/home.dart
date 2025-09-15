import 'package:flutter/material.dart';
import 'package:numpuz/resources/res_colors.dart';
import 'package:numpuz/screens/game_board/game_board.dart';
import 'package:numpuz/screens/home/bloc/home_bloc.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() {
    return _HomeState();
  }
}

class _HomeState extends State<Home> {
  final HomeBloc _bloc = HomeBloc();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ResColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: ResColors.primaryDarkColor,
        title: const Text('NumPuz'),
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontSize: 35,
          color: ResColors.backgroundColor,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            6,
            (index) => InkWell(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => GameBoard(numberOfGrids: index + 3),
                ),
              ),
              child: Container(
                margin: EdgeInsets.symmetric(vertical: 10),
                height: 60,
                width: MediaQuery.of(context).size.width - 100,
                decoration: BoxDecoration(
                  color: ResColors.primaryColor.withValues(alpha: 0.7),
                  border: Border.all(
                    color: ResColors.primaryDarkColor,
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: ResColors.textColor,
                      spreadRadius: 5,
                      blurRadius: 5,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    "${index + 3} X ${index + 3}",
                    style: TextStyle(
                      fontSize: 30,
                      color: ResColors.textColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _bloc.dispose();
    super.dispose();
  }
}
