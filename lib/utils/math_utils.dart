//this file is the calculation of the laser beam

import 'package:flame/components.dart';

// Calculates where two lines intersect (Ray vs Mirror)
Vector2? getLineIntersection(Vector2 p1, Vector2 dir, Vector2 p3, Vector2 p4) {
  Vector2 p2 = p1 + dir * 2000; // Extend the ray far out

  double x1 = p1.x, y1 = p1.y;
  double x2 = p2.x, y2 = p2.y;
  double x3 = p3.x, y3 = p3.y;
  double x4 = p4.x, y4 = p4.y;

  double denom = (y4 - y3) * (x2 - x1) - (x4 - x3) * (y2 - y1);
  if (denom == 0) return null; // Lines are parallel

  double ua = ((x4 - x3) * (y1 - y3) - (y4 - y3) * (x1 - x3)) / denom;
  double ub = ((x2 - x1) * (y1 - y3) - (y2 - y1) * (x1 - x3)) / denom;

  // ua is distance along ray, ub is distance along mirror segment (0..1)
  if (ua >= 0 && ub >= 0 && ub <= 1) {
    return Vector2(x1 + ua * (x2 - x1), y1 + ua * (y2 - y1));
  }
  return null;
}