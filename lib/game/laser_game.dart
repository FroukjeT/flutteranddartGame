import 'package:get/get.dart';
import 'package:flame/game.dart';
import '../screens/ResultScreen.dart';
import '../services/levelservice.dart';
import 'package:flame/components.dart'; // Import this for CameraComponent & Anchor

import '../data/levels.dart';       //  level data
import '../utils/math_utils.dart';  //  math formulas
import 'dart:math';

//import all components
import 'components/LaserBeam.dart';
import 'components/LaserSource.dart';
import 'components/LaserTarget.dart';
import 'components/RotatingMirror.dart';

class LaserGame extends FlameGame {
  final LevelService levelService = Get.find<LevelService>();

// References to the active components
  late LaserBeam beam;
  late LaserTarget target;
  late LaserSource source;

  LaserGame()
      : super(
          camera: CameraComponent.withFixedResolution( //this helps scaling everything according to this
            width: 800,
            height: 600,
          ),
        );

  @override //have onload isntead of constructor, to make the game ready before you start adding things
    Future<void> onLoad() async { 
      camera.viewfinder.anchor = Anchor.topLeft; //camera centers now at top-left corner, isntead of middle of the screen
      beam = LaserBeam();  // Initialize the beam (red line))
      int levelIndex = levelService.currentLevel.value;  //check which level we are in
      if (levelIndex >= gameLevels.length) levelIndex = 0; //safety check, if level too high, go to 0
      loadLevel(gameLevels[levelIndex]); //load the data from the level
    }

  void loadLevel(LevelData level) {
    // removeAll(children);  //clear screen of old stuff
    world.removeAll(world.children);

    //create visiual compontens from the data:
    source = LaserSource(position: level.sourcePos);
    target = LaserTarget(position: level.targetPos);

    //add it to the game engine (order is important, so what comes on top is the beam)
    world.add(source);
    world.add(target);
    world.add(beam);
    for (var m in level.mirrors) { //add the mirrors
      world.add(RotatingMirror(position: m.pos, initialAngle: m.angle));
    }

    retraceLaserPath(); //calculate the beam immediately so it appears

          // add(TapBox());
      // add(TapCircle());
      // add(TapPolygon());   
  }

  // This will be called by the LaserTarget component when the beam hits it.
  void levelComplete() {
    // Save the completed level number to Hive (convert 0-based index to 1-based level number)
    // If currentLevel = 0 (level 1), save 1. If currentLevel = 1 (level 2), save 2, etc.
    levelService.saveCompletedLevel(levelService.currentLevel.value + 1);
    
    target.isHit = true; // Visual feedback, see code in target (it now turns green)
    
    // Wait 1 second to show the green to the user, then pass the next level index to the result screen
    Future.delayed(Duration(seconds: 1), () {
        Get.offAll(() => ResultScreen(score: levelService.currentLevel.value));
    });
  }








  // this has the core logic, uses the logic in the utils
  // it says: move forward: did i hit a mirror? if yes --> bounce and repeat
  void retraceLaserPath() {
    target.isHit = false; // Reset target
    beam.points.clear();  // Clear old beam lines
    
    // when drawing the line: start at the source.position
    Vector2 currentPos = source.position.clone();
    Vector2 direction = Vector2(1, 0); // Start moving to the right
    beam.points.add(currentPos); //you start a list of points

    //now: code enters a 'bouncing loop' = while loop --> keep looping untill laser hits the target (hits the wall, or bounces 20 times)
    int bounces = 0;  //reset
    while (bounces < 20) { // Max 20 bounces to prevent infinite loops
    //so inside the loop: if i keep moving in this direction, what is the first thing I hit
      var hitResult = _findClosestHit(currentPos, direction);

      //then reacting to the hit: 3 things that can happen (hit nothing, hit target, hit mirror)
      if (hitResult == null) {
        // Hit nothing? Draw line far off screen and stop.
        beam.points.add(currentPos + (direction * 1000));
        break;
      }

      // 2. hit something = Add that point to the beam list.
      beam.points.add(hitResult.point);
      currentPos = hitResult.point;

      // 3. if you hit something: check if target or mirror
      if (hitResult.type == 'target') { //if target, stop
        levelComplete();
        break; 
      } else if (hitResult.type == 'mirror') { //if moirror, do some refelction math
        // REFLECTION MATH: 
        // We use the 'normal' (the angle the mirror is facing) to bounce the laser.
        // Formula: NewDir = OldDir - 2 * (OldDir dot Normal) * Normal
        double dot = direction.dot(hitResult.normal!);
        direction = direction - (hitResult.normal! * (2 * dot));
        bounces++;
      }
    }
  }

  //this function finds the closet thing to hit
  // This looks at all mirrors and finds the closest one in our path
  HitInfo? _findClosestHit(Vector2 start, Vector2 dir) {
    HitInfo? closestHit;
    double minDistance = double.infinity;

    // A. Check all Mirrors
    for (var component in world.children.whereType<RotatingMirror>()) {
      // Calculate the start (p1) and end (p2) of the mirror line
      double dx = cos(component.angle) * 50; 
      double dy = sin(component.angle) * 50;
      Vector2 p1 = component.position + Vector2(dx, dy);
      Vector2 p2 = component.position - Vector2(dx, dy);

      // USE YOUR UTILS FILE HERE:
      Vector2? hit = getLineIntersection(start, dir, p1, p2);

      if (hit != null) {
        double dist = start.distanceTo(hit);
        // "dist > 1.0" makes sure we don't hit the same mirror twice instantly
        if (dist < minDistance && dist > 1.0) { 
          minDistance = dist;
          Vector2 normal = Vector2(-dy, dx).normalized(); // Calculate normal vector
          closestHit = HitInfo(hit, 'mirror', normal: normal);
        }
      }
    }

    // B. Check the Target
    // Simple math: is the beam pointing at the circle?
    Vector2 toTarget = target.position - start;
    double projection = toTarget.dot(dir);
    if (projection > 0) {
       Vector2 closestPointOnRay = start + (dir * projection);
       if (closestPointOnRay.distanceTo(target.position) < target.radius) {
          double dist = start.distanceTo(closestPointOnRay);
          if (dist < minDistance) {
            closestHit = HitInfo(closestPointOnRay, 'target');
          }
       }
    }

    return closestHit;
  }
  
}

// Simple class to hold hit data
class HitInfo {
  final Vector2 point;
  final String type; // 'mirror' or 'target'
  final Vector2? normal;
  HitInfo(this.point, this.type, {this.normal});
}