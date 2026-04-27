import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tic_tac_toe/widgets/box_widget.dart';
import 'package:tic_tac_toe/providers/box_widget_provider.dart';
import 'package:tic_tac_toe/providers/game_screen_provider.dart';
import 'package:tic_tac_toe/widgets/player_tile_widget.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => BoxWidgetProvider()),
        ChangeNotifierProxyProvider<BoxWidgetProvider, GameScreenProvider>(
          create: (_) => GameScreenProvider(),
          update: (context, boxProvider, gameProvider) {
            return gameProvider!..updatePlayer(boxProvider.player);
          },
        ),
      ],
      child: Builder(
        builder: (context) {
          return Scaffold(
            backgroundColor: Color(0xFF121B2B),
            appBar: AppBar(
              title: Text("Tic Tac Toe", style: TextStyle(color: Colors.white)),
              centerTitle: true,
              backgroundColor: Color(0xFF1A2634),
            ),

            body: Center(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 8, right: 8, top: 20),

                    child: Flex(
                      direction: Axis.horizontal,
                      children: [
                        PlayerTileWidget(player: 1),
                        PlayerTileWidget(player: 2),
                      ],
                    ),
                  ),
                  SizedBox(height: 100),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: SizedBox(
                      width: 350,
                      height: 350,
                      child: GridView.count(
                        crossAxisCount: 3,
                        children: [
                          for (int i = 0; i < 9; i++) BoxWidget(index: i),
                        ],
                      ),
                    ),
                  ),
                  Spacer(),
                  // Current Turn
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Current Turn: ",
                        style: TextStyle(color: Colors.white, fontSize: 25),
                      ),
                      Consumer<GameScreenProvider>(
                        builder: (context, provider, child) => Icon(
                          provider.player == 1
                              ? Icons.close
                              : provider.player == 2
                              ? Icons.circle_outlined
                              : null,
                          size: 80,
                          color: provider.player == 1
                              ? Colors.cyan
                              : provider.player == 2
                              ? Colors.redAccent
                              : null,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    alignment: AlignmentGeometry.center,
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                    decoration: BoxDecoration(color: Color(0xFF1A2634)),
                    child: Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              context.read<BoxWidgetProvider>().reset();
                            },
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              backgroundColor: Color(0xFF0A111E),
                            ),
                            child: Text(
                              "Restart",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                        SizedBox(width: 20),
                        Expanded(
                          flex: 1,
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              backgroundColor: Color(0xFF0A111E),
                            ),
                            child: Text(
                              "Exit",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
