import 'package:flame/components.dart';
import 'package:flutter/material.dart';

//this is a positioncomponent = smt that exissts in game world with position, size and rotation
class LaserSource extends PositionComponent {
  LaserSource({required Vector2 position})
      : super(
          position: position,
          size: Vector2(40, 40),
          anchor: Anchor.center,
        );

  @override
  void render(Canvas canvas) {
    final rect = size.toRect();

    // Fill
    final fillPaint = Paint()..color = Colors.blueGrey[700]!;
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(8)),
      fillPaint,
    );

    // Border
    final borderPaint = Paint()
      ..color = Colors.tealAccent
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(8)),
      borderPaint,
    );
  }
}