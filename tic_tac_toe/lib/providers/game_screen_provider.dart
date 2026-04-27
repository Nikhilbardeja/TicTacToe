import 'package:flutter/material.dart';

class GameScreenProvider with ChangeNotifier {
  int player = 1;

  void updatePlayer(int currentPlayer) {
    player = currentPlayer;
    print("Player $player");
    notifyListeners();
  }
}
