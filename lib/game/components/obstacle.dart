import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'package:flutter/material.dart';

class Obstacle extends PositionComponent with CollisionCallbacks {
  final double speed;
  
  Obstacle({required this.speed}) : super(size: Vector2(80, 80), anchor: Anchor.center);

  @override
  Future<void> onLoad() async {
    add(RectangleComponent(
      size: size,
      paint: Paint()
        ..color = const Color(0xFFFF3D00)
        ..maskFilter = const MaskFilter.blur(BlurStyle.solid, 10), // Glowing neon red
    ));
    
    // Add hitbox for collision detection
    add(RectangleHitbox(
      size: size * 0.8, // Slightly smaller hitbox for forgiving gameplay
      position: size * 0.1,
    ));
  }

  @override
  void update(double dt) {
    super.update(dt);
    // Move the obstacle downwards to simulate player running forward
    position.y += speed * dt;

    // Remove if it goes off screen (arbitrary large number for now)
    if (position.y > 2000) { 
      removeFromParent();
    }
  }
}
