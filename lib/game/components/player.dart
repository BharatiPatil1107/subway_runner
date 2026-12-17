import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import 'package:flame/collisions.dart';
import 'package:flutter/material.dart';

import 'obstacle.dart';
import '../neon_dash.dart';

class Player extends PositionComponent with CollisionCallbacks, HasGameRef<NeonDashGame> {
  final double laneWidth;
  final double screenCenter;
  
  int currentLane = 0; // -1 = Left, 0 = Center, 1 = Right
  
  // States
  bool isJumping = false;
  bool isSliding = false;

  late RectangleComponent visual;

  Player({required this.laneWidth, required this.screenCenter}) : super(size: Vector2(60, 100), anchor: Anchor.center);

  @override
  Future<void> onLoad() async {
    visual = RectangleComponent(
      size: size,
      paint: Paint()
        ..color = const Color(0xFF00E5FF)
        ..maskFilter = const MaskFilter.blur(BlurStyle.solid, 10), // Glow effect
    );
    add(visual);

    // Add hitbox for collisions
    add(RectangleHitbox(
      size: Vector2(size.x * 0.8, size.y * 0.8),
      position: Vector2(size.x * 0.1, size.y * 0.1),
    ));
  }

  void moveLeft() {
    if (currentLane > -1) {
      currentLane--;
      _updatePosition();
    }
  }

  void moveRight() {
    if (currentLane < 1) {
      currentLane++;
      _updatePosition();
    }
  }

  void _updatePosition() {
    final targetX = screenCenter + (currentLane * laneWidth);
    
    removeAll(children.whereType<MoveToEffect>());
    add(
      MoveToEffect(
        Vector2(targetX, position.y),
        EffectController(duration: 0.15, curve: Curves.easeOut),
      ),
    );
  }

  void jump() {
    if (isJumping || isSliding) return;
    isJumping = true;
    
    // Jump animation effect
    add(
      ScaleEffect.by(
        Vector2(1.2, 1.2),
        EffectController(
          duration: 0.3,
          alternate: true,
          curve: Curves.easeOutBack,
        ),
        onComplete: () => isJumping = false,
      ),
    );
  }

  void slide() {
    if (isJumping || isSliding) return;
    isSliding = true;

    // Slide animation effect (squish down)
    add(
      ScaleEffect.to(
        Vector2(1.0, 0.5),
        EffectController(
          duration: 0.2,
          alternate: true,
          reverseDuration: 0.2,
          curve: Curves.easeOut,
        ),
        onComplete: () => isSliding = false,
      ),
    );
  }

  @override
  void onCollisionStart(
    Set<Vector2> intersectionPoints,
    PositionComponent other,
  ) {
    if (other is Obstacle) {
      visual.paint.color = Colors.red;
      gameRef.triggerGameOver();
    }
    super.onCollisionStart(intersectionPoints, other);
  }
}
