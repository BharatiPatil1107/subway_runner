import 'package:flutter/material.dart';
import 'package:flame/game.dart';
import '../../game/neon_dash.dart';
import 'package:get/get.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late NeonDashGame _game;
  final ValueNotifier<int> _score = ValueNotifier<int>(0);

  @override
  void initState() {
    super.initState();
    _game = NeonDashGame();
    _game.onScoreUpdate = (newScore) {
      _score.value = newScore;
    };
    _game.onGameOver = () {
      _showGameOverMenu();
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          GameWidget(game: _game),
          
          // Pause Button Overlay
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.pause_circle_outline, size: 40, color: Colors.white70),
                    onPressed: () {
                      _game.pauseEngine();
                      _showPauseMenu();
                    },
                  ),
                  ValueListenableBuilder<int>(
                    valueListenable: _score,
                    builder: (context, score, child) {
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'SCORE: $score',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF00E5FF),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showPauseMenu() {
    Get.dialog(
      Center(
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E2C).withOpacity(0.95),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFF00E5FF), width: 2),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF00E5FF).withOpacity(0.3),
                  blurRadius: 30,
                  spreadRadius: 5,
                )
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'PAUSED',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 3,
                  ),
                ),
                const SizedBox(height: 40),
                _buildMenuBtn('RESUME', const Color(0xFF00E5FF), () {
                  Get.back();
                  _game.resumeEngine();
                }),
                const SizedBox(height: 20),
                _buildMenuBtn('QUIT', const Color(0xFFFF3D00), () {
                  Get.back();
                  Get.back(); // Return to main menu
                }),
              ],
            ),
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }

  void _showGameOverMenu() {
    Get.dialog(
      Center(
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E2C).withOpacity(0.95),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFFF3D00), width: 2),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFFF3D00).withOpacity(0.3),
                  blurRadius: 30,
                  spreadRadius: 5,
                )
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'GAME OVER',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFFF3D00),
                    letterSpacing: 3,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'FINAL SCORE: ${_game.score}',
                  style: const TextStyle(
                    fontSize: 24,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 40),
                _buildMenuBtn('PLAY AGAIN', const Color(0xFF00E5FF), () {
                  Get.back(); // close dialog
                  Get.off(() => const GameScreen(), preventDuplicates: false); // Restart game
                }),
                const SizedBox(height: 20),
                _buildMenuBtn('MAIN MENU', const Color(0xFFD500F9), () {
                  Get.back();
                  Get.back();
                }),
              ],
            ),
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }

  Widget _buildMenuBtn(String text, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 200,
        height: 50,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: color, width: 2),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
              letterSpacing: 2,
            ),
          ),
        ),
      ),
    );
  }
}
