import 'package:flame/components.dart';
import 'package:flame/events.dart';
import '../laser_game.dart';
import 'dart:math';

//this is a rectanglecomponent that rotates around it centres, and triggers the re-calculation when its tapped

class RotatingMirror extends RectangleComponent with HasGameRef<LaserGame>, TapCallbacks {
  // Constants for Mirror visuals/size
  static final Vector2 mirrorSize = Vector2(100, 20);

  RotatingMirror({required Vector2 position, double initialAngle = 0})
      : super(
        //so this just gives the position, size, angle and rotation point
          position: position,
          size: mirrorSize,
          angle: initialAngle,
          anchor: Anchor.center, 
        );

  @override
  void onTapDown(TapDownEvent event) { //this is where the interaction happens!
    // Rotate the mirror by 45 degrees (pi/4 radians) on tap
    angle += pi / 4; 
    
    // Notify the game to retrace the entire laser beam path
    gameRef.retraceLaserPath();
  }
}