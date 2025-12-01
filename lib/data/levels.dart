//this file contains the data for the different levels

import 'package:flame/components.dart';
import 'dart:math';

// Data class for a single mirror
class MirrorData {
  final Vector2 pos;
  final double angle;
  MirrorData(this.pos, this.angle);
}

// Data class for a Level
class LevelData {
  final Vector2 sourcePos;
  final Vector2 targetPos;
  final List<MirrorData> mirrors;

  LevelData({
    required this.sourcePos,
    required this.targetPos,
    required this.mirrors,
  });
}

// --- THE LEVELS :
final List<LevelData> gameLevels = [
  
  // LEVEL 1: The Warmup (Simple Corner)
  // Solution: 1 Bounce
  LevelData(
    sourcePos: Vector2(100, 300),
    targetPos: Vector2(400, 550),
    mirrors: [
      MirrorData(Vector2(400, 300), 0), // Needs rotation
    ],
  ),

  // LEVEL 2: The Double Back (Zig Zag)
  // Solution: 2 Bounces (Right -> Down -> Right)
  LevelData(
    sourcePos: Vector2(100, 200),
    targetPos: Vector2(700, 500),
    mirrors: [
      MirrorData(Vector2(400, 200), 0), 
      MirrorData(Vector2(400, 500), 0), 
    ],
  ),

    // LEVEL 3: The Snake (Winding Path)
  // Solution: 4 Bounces. Requires precision.
  LevelData(
    sourcePos: Vector2(50, 100),
    targetPos: Vector2(750, 500),
    mirrors: [
      MirrorData(Vector2(250, 100), 0), // Down
      MirrorData(Vector2(250, 300), 0), // Right
      MirrorData(Vector2(550, 300), 0), // Down
      MirrorData(Vector2(550, 500), 0), // Right
    ],
  ),

// LEVEL 4: The Perimeter (Long Distance)
  // You have to bounce around the extreme edges of the screen.
  LevelData(
    sourcePos: Vector2(100, 300),
    targetPos: Vector2(100, 400), // Very close to start, but blocked directly
    mirrors: [
      // The Path: Up -> Right -> Down -> Left -> Up -> Hit
      MirrorData(Vector2(200, 300), 0), // Up
      MirrorData(Vector2(200, 50), 0),  // Right (Top Edge)
      MirrorData(Vector2(750, 50), 0),  // Down (Right Edge)
      MirrorData(Vector2(750, 550), 0), // Left (Bottom Edge)
      MirrorData(Vector2(100, 550), 0), // Up   (Left Edge)
      
      // The "Trap" (Trying to go short cuts)
      MirrorData(Vector2(200, 400), 0),
      MirrorData(Vector2(150, 350), 0),
    ],
  ),


  // LEVEL 5: The Grandmaster (Everything)
  // Requires utilizing nearly every mirror on screen.
  LevelData(
    sourcePos: Vector2(50, 50),
    targetPos: Vector2(50, 550),
    mirrors: [
      MirrorData(Vector2(200, 50), 0),  // 1
      MirrorData(Vector2(200, 200), 0), // 2
      MirrorData(Vector2(100, 200), 0), // 3
      MirrorData(Vector2(100, 400), 0), // 4
      MirrorData(Vector2(300, 400), 0), // 5
      MirrorData(Vector2(300, 100), 0), // 6
      MirrorData(Vector2(500, 100), 0), // 7
      MirrorData(Vector2(500, 500), 0), // 8
      MirrorData(Vector2(700, 500), 0), // 9
      MirrorData(Vector2(700, 50), 0),  // 10
      MirrorData(Vector2(400, 50), 0),  // 11
      MirrorData(Vector2(400, 300), 0), // 12
      MirrorData(Vector2(600, 300), 0), // 13
      MirrorData(Vector2(600, 550), 0), // 14
    ]
  ),

  
  // LEVEL 6: The Galaxy Spiral (Inside-Out)
  // The source is trapped in the center. You must spiral OUTWARDS to escape.
  // Path: Center -> Right -> Up -> Left -> Down -> Right (wider) -> Up (wider)...
  LevelData(
    sourcePos: Vector2(400, 300), // STARTS IN THE CENTER!
    targetPos: Vector2(750, 50),  // Escapes to Top Right
    mirrors: [
      // INNER RING
      MirrorData(Vector2(500, 300), 0), // 1. Deflect Up
      MirrorData(Vector2(500, 200), 0), // 2. Deflect Left
      MirrorData(Vector2(300, 200), 0), // 3. Deflect Down
      MirrorData(Vector2(300, 400), 0), // 4. Deflect Right
      
      // OUTER RING
      MirrorData(Vector2(600, 400), 0), // 5. Deflect Up
      MirrorData(Vector2(600, 100), 0), // 6. Deflect Left
      MirrorData(Vector2(200, 100), 0), // 7. Deflect Down
      MirrorData(Vector2(200, 500), 0), // 8. Deflect Right
      MirrorData(Vector2(700, 500), 0), // 9. Deflect Up
      
      // THE ESCAPE
      MirrorData(Vector2(700, 50), 0),  // 10. Deflect Right -> TARGET

      // DECOYS (To punish wrong turns)
      MirrorData(Vector2(500, 100), 0),
      MirrorData(Vector2(300, 100), 0),
      MirrorData(Vector2(600, 200), 0),
      MirrorData(Vector2(200, 400), 0),
    ],
  ),

];