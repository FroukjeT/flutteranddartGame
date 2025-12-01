

import 'package:flame/components.dart';
import 'package:flutter/material.dart';

//its a positioncomponent
//this component draws the full path of the laser beam + handles the reflection calculation
//list of verticles (points where beam bends + draws lines between them)

class LaserBeam extends PositionComponent {
  List<Vector2> points = [];

  // neon-style teal laser to match the app them, done with colors.tealAccent
  final Paint laserPaint = Paint()
    ..color = Colors.tealAccent
    ..strokeWidth = 4
    ..style = PaintingStyle.stroke
    ..strokeCap = StrokeCap.round;

  LaserBeam() : super(priority: 100); // Priority 100 ensures it draws ON TOP of mirrors

  @override
  void render(Canvas canvas) {
    if (points.isEmpty) return;

    // Draw lines connecting all points in the path
    for (int i = 0; i < points.length - 1; i++) {
      canvas.drawLine(points[i].toOffset(), points[i + 1].toOffset(), laserPaint); //this draws the line
    }
  }
}