import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tic_tac_toe/providers/game_screen_provider.dart';

class BoxWidgetProvider with ChangeNotifier {
  List<int> icon = [for (int i = 0; i < 9; i++) i - i];
  int player = 1;

  Future<int> assign({required int index}) async {
    if (icon[index] == 0) {
      icon[index] = player;
      int winner = checkWinner(player);
      player = player == 1
          ? 2
          : player == 2
          ? 1
          : 0;

      notifyListeners();
      await Future.delayed(Duration(seconds: 1));
      return winner;
    }
    return 0;
  }

  static const List<List<int>> winningLines = [
    [0, 1, 2], [3, 4, 5], [6, 7, 8], // Rows
    [0, 3, 6], [1, 4, 7], [2, 5, 8], // Columns
    [0, 4, 8], [2, 4, 6], // Diagonals
  ];
  int checkWinner(int player) {
    for (var line in winningLines) {
      int a = line[0];
      int b = line[1];
      int c = line[2];

      if (icon[a] != 0 && icon[a] == icon[b] && icon[a] == icon[c]) {
        icon = [for (int i = 0; i < 9; i++) i - i];
        icon[a] = player;
        icon[b] = player;
        icon[c] = player;
        return player; // return player number integer
      }
    }

    // Check for a draw if no one won and there are no zeros left
    if (!icon.contains(0)) {
      return 3; // return 3 for draw
    }
    return 4; // to continuing the game
  }

  int reset({BuildContext? context}) {
    icon = [for (int i = 0; i < 9; i++) i - i];
    player = 1;

    notifyListeners();
    return player;
  }
}
