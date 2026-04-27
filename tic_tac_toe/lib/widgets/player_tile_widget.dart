import 'package:flutter/material.dart';

class PlayerTileWidget extends StatelessWidget {
  final int player;
  const PlayerTileWidget({super.key, required this.player});

  @override
  Widget build(BuildContext context) {
    Color playerColor = player == 1 ? Colors.cyan : Colors.redAccent;
    return Flexible(
      fit: FlexFit.tight,
      child: Container(
        height: 60,

        padding: const EdgeInsets.symmetric(horizontal: 0),
        margin: const EdgeInsets.symmetric(horizontal: 5),
        decoration: BoxDecoration(
          color: const Color(0xFF2C3E50),
          borderRadius: BorderRadius.circular(5),
          border: Border.all(color: playerColor, width: 2),
        ),
        child: Row(
          children: [
            // 1. The Leading Icon Box
            Expanded(
              child: Container(
                height: 50, // Slightly smaller than the parent height
                width: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Center(
                  child: Expanded(
                    child: Icon(
                      player == 1 ? Icons.close : Icons.circle_outlined,
                      size: 50, // Fits perfectly inside 70x70
                      color: playerColor,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(width: 0), // Spacing between icon and text
            // 2. The Player Name
            Expanded(
              child: Text(
                "Player $player",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
