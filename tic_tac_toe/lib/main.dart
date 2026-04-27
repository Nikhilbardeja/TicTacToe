import 'package:flutter/material.dart';
import 'package:tic_tac_toe/widgets/box_widget.dart';
import 'package:tic_tac_toe/screens/game_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: GameScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
