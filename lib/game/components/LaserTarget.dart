import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'dart:math';

//this is a circlecomponent, the target
class LaserTarget extends CircleComponent with HasGameRef {
  bool isHit = false; //starts with not being hit
  double _pulseTime = 0.0; // Time accumulator for animation
  final double _baseRadius = 25.0; // Base radius size

  LaserTarget({required Vector2 position})
      : super(
          position: position,
          radius: 25, // Slightly larger
          anchor: Anchor.center,
        );

  @override
  void update(double dt) {
    super.update(dt);
    // Accumulate time for smooth animation
    _pulseTime += dt;
  }

  @override
  void render(Canvas canvas) {
    final center = Offset(size.x / 2, size.y / 2);
    
    // Calculate pulsing scale using sine wave (oscillates between 0.9 and 1.1)
    final pulseScale = 1.0 + sin(_pulseTime * 4.0) * 0.1; // 2.0 is the speed, 0.1 is the intensity
    final currentRadius = _baseRadius * pulseScale;
    
    if (isHit) {
      // When hit: bright teal
      paint.color = Colors.tealAccent;
      // Draw the main circle with animated radius
      canvas.drawCircle(center, currentRadius, paint);
      
      // Add a glowing ring around it (also animated)
      final glowRing = Paint()
        ..color = Colors.tealAccent.withOpacity(0.5)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3;
      canvas.drawCircle(center, currentRadius + 5, glowRing);
    } else {
      // When not hit: blueGrey with teal ring
      paint.color = Colors.blueGrey[700]!;
      // Draw the main circle with animated radius
      canvas.drawCircle(center, currentRadius, paint);
      
      // Add a teal accent ring (also animated)
      final accentRing = Paint()
        ..color = Colors.tealAccent
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3;
      canvas.drawCircle(center, currentRadius, accentRing);
    }
  }
}