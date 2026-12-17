import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'game_screen.dart';

class MainMenuScreen extends StatelessWidget {
  const MainMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0A0A1A), Color(0xFF1E1E2C)],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Top Bar (Coins and Settings)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.black45,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: const Color(0xFF00E5FF).withOpacity(0.5)),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.monetization_on, color: const Color(0xFFFFD700), size: 24),
                          const SizedBox(width: 8),
                          const Text(
                            '1,250',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.settings, color: Colors.white, size: 30),
                      onPressed: () {
                        // Open settings
                      },
                    ),
                  ],
                ),
              ),

              // Game Title
              Column(
                children: [
                  Text(
                    'NEON DASH',
                    style: TextStyle(
                      fontSize: 56,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 2,
                      foreground: Paint()
                        ..shader = const LinearGradient(
                          colors: [Color(0xFF00E5FF), Color(0xFFD500F9)],
                        ).createShader(const Rect.fromLTWH(0.0, 0.0, 300.0, 100.0)),
                      shadows: [
                        Shadow(
                          color: const Color(0xFFD500F9).withOpacity(0.8),
                          blurRadius: 20,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'HIGH SCORE: 45,300',
                    style: TextStyle(
                      fontSize: 18,
                      color: Color(0xFF00E5FF),
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),
                ],
              ),

              // Action Buttons
              Padding(
                padding: const EdgeInsets.only(bottom: 50.0),
                child: Column(
                  children: [
                    _buildGlowButton(
                      text: 'PLAY NOW',
                      colors: [const Color(0xFF00E5FF), const Color(0xFF00B0FF)],
                      onTap: () => Get.to(() => const GameScreen()),
                      width: 250,
                      height: 70,
                      fontSize: 24,
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildGlowButton(
                          text: 'SHOP',
                          colors: [const Color(0xFFD500F9), const Color(0xFFAA00FF)],
                          onTap: () {},
                          width: 140,
                          height: 50,
                          fontSize: 18,
                        ),
                        const SizedBox(width: 20),
                        _buildGlowButton(
                          text: 'MISSIONS',
                          colors: [const Color(0xFFFF3D00), const Color(0xFFFF9100)],
                          onTap: () {},
                          width: 140,
                          height: 50,
                          fontSize: 18,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGlowButton({
    required String text,
    required List<Color> colors,
    required VoidCallback onTap,
    required double width,
    required double height,
    required double fontSize,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(35),
          gradient: LinearGradient(colors: colors),
          boxShadow: [
            BoxShadow(
              color: colors.first.withOpacity(0.6),
              blurRadius: 20,
              spreadRadius: 2,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 1.5,
            ),
          ),
        ),
      ),
    );
  }
}
