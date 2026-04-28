import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tic_tac_toe/providers/box_widget_provider.dart';
import 'package:tic_tac_toe/providers/game_screen_provider.dart';

class BoxWidget extends StatelessWidget {
  final int index;
  const BoxWidget({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return Consumer<BoxWidgetProvider>(
      builder: (context, provider, child) => GestureDetector(
        onTap: () async {
          int status = await context.read<BoxWidgetProvider>().assign(
            index: index,
          );
          if (!context.mounted) return;

          if (status == 1 || status == 2) {
            showDialog(
              context: context,
              builder: (dialogContext) {
                return AlertDialog(
                  title: Text("Player $status Won!"),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircleAvatar(
                        radius: 100,
                        foregroundImage: AssetImage("assets/images/modi.jpg"),
                      ),
                      Text(
                        "Bhaiyon Beheno!!!",
                        style: TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                          fontSize: 25,
                        ),
                      ),
                    ],
                  ),
                  actions: [
                    Flexible(
                      fit: FlexFit.tight,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(dialogContext);
                          context.read<BoxWidgetProvider>().reset();
                        },
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          backgroundColor: Colors.green,
                        ),
                        child: Text(
                          "Restart",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                );
              },
            );
          } else if (status == 3) {
            showDialog(
              context: context,
              builder: (dialogContext) {
                return AlertDialog(
                  title: Text("Match Draw"),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircleAvatar(
                        radius: 100,
                        foregroundImage: AssetImage(
                          "assets/images/maulana_modi.jpg",
                        ),
                      ),
                      Text(
                        "Lawden Bhojyam!!!",
                        style: TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                          fontSize: 25,
                        ),
                      ),
                    ],
                  ),
                  actions: [
                    Flexible(
                      fit: FlexFit.tight,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(dialogContext);
                          context.read<BoxWidgetProvider>().reset();
                        },
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          backgroundColor: Colors.red,
                        ),
                        child: Text(
                          "Restart",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                );
              },
            );
          } else if (status != 0) {
            context.read<GameScreenProvider>().updatePlayer(
              context.read<BoxWidgetProvider>().player,
            );
          }
        },
        child: SizedBox(
          height: 20,
          width: 20,
          child: Container(
            decoration: BoxDecoration(
              border: Border(
                // Show right border for columns 0 and 1 (not the last column)
                right: (index % 3 != 2)
                    ? BorderSide(color: Colors.cyan, width: 2)
                    : BorderSide.none,
                // Show bottom border for rows 0 and 1 (not the last row)
                bottom: (index < 6)
                    ? BorderSide(color: Colors.cyan, width: 2)
                    : BorderSide.none,
              ),
            ),
            child: Icon(
              provider.icon[index] == 1
                  ? Icons.close
                  : provider.icon[index] == 2
                  ? Icons.circle_outlined
                  : null,
              size: 80,
              color: provider.icon[index] == 1
                  ? Colors.cyan
                  : provider.icon[index] == 2
                  ? Colors.redAccent
                  : null,
            ),
          ),
        ),
      ),
    );
  }
}
