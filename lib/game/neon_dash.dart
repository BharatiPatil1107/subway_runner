import 'package:flame/game.dart';
import 'package:flame/events.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'dart:math';

import 'components/player.dart';
import 'components/obstacle.dart';

class NeonDashGame extends FlameGame with PanDetector, HasCollisionDetection {
  late Player player;
  late TimerComponent spawner;
  final Random random = Random();
  double gameSpeed = 500.0;
  int score = 0;
  
  VoidCallback? onGameOver;
  Function(int)? onScoreUpdate;

  double _scoreTimer = 0.0;

  // 3 Lanes logic
  // -1: Left, 0: Center, 1: Right
  final double laneWidth = 100.0;

  @override
  Color backgroundColor() => const Color(0xFF0A0A1A);

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // Adding infinite background simulation (simple colored rectangle for MVP)
    add(RectangleComponent(
      position: Vector2(size.x / 2, size.y / 2),
      size: Vector2(laneWidth * 3, size.y),
      anchor: Anchor.center,
      paint: Paint()..color = const Color(0xFF111122),
    ));

    // Adding Lane Dividers
    add(RectangleComponent(
      position: Vector2(size.x / 2 - laneWidth / 2, size.y / 2),
      size: Vector2(2, size.y),
      anchor: Anchor.center,
      paint: Paint()..color = const Color(0xFF00E5FF).withOpacity(0.3),
    ));
    add(RectangleComponent(
      position: Vector2(size.x / 2 + laneWidth / 2, size.y / 2),
      size: Vector2(2, size.y),
      anchor: Anchor.center,
      paint: Paint()..color = const Color(0xFF00E5FF).withOpacity(0.3),
    ));

    // Spawner
    spawner = TimerComponent(
      period: 1.2, // Spawn every 1.2 seconds
      repeat: true,
      onTick: _spawnObstacle,
    );
    add(spawner);

    // Player
    player = Player(
      laneWidth: laneWidth,
      screenCenter: size.x / 2,
    );
    player.position = Vector2(size.x / 2, size.y - 150);
    add(player);
  }

  @override
  void update(double dt) {
    super.update(dt);
    _scoreTimer += dt;
    if (_scoreTimer > 0.1) {
      score += 1; // 10 points per second
      _scoreTimer = 0;
      onScoreUpdate?.call(score);
    }
  }

  void triggerGameOver() {
    pauseEngine();
    onGameOver?.call();
  }

  void _spawnObstacle() {
    final lane = random.nextInt(3) - 1; // -1, 0, or 1
    final obstacle = Obstacle(speed: gameSpeed);
    obstacle.position = Vector2(size.x / 2 + (lane * laneWidth), -100);
    add(obstacle);
    
    gameSpeed += 5; // Gradually increase difficulty
  }

  Vector2 _dragDelta = Vector2.zero();
  bool _hasSwiped = false;

  @override
  void onPanStart(DragStartInfo info) {
    _dragDelta = Vector2.zero();
    _hasSwiped = false;
    super.onPanStart(info);
  }

  @override
  void onPanUpdate(DragUpdateInfo info) {
    if (_hasSwiped) return;
    
    _dragDelta.add(info.delta.global);
    
    // Swipe threshold
    if (_dragDelta.length > 30) {
      _hasSwiped = true;
      if (_dragDelta.x.abs() > _dragDelta.y.abs()) {
        if (_dragDelta.x > 0) {
          player.moveRight();
        } else {
          player.moveLeft();
        }
      } else {
        if (_dragDelta.y < 0) {
          player.jump();
        } else {
          player.slide();
        }
      }
    }
    super.onPanUpdate(info);
  }

  @override
  void onPanEnd(DragEndInfo info) {
    _dragDelta = Vector2.zero();
    _hasSwiped = false;
    super.onPanEnd(info);
  }
}
