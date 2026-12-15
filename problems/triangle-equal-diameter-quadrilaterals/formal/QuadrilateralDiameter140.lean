import Std

namespace QuadrilateralDiameter140

-- Strict excess of the half-parallelogram diagonal over half the longest side.
theorem midpoint_parallelogram_margin (a b c : Rat) (ha : 0 < a)
    (hab : a ≤ b) (_hbc : b ≤ c) (htri : c < a+b) (_hc : 0 < c) :
    0 < 6*b*b-2*a*a-c*c := by
  have h1 := Rat.mul_nonneg (show 0 ≤ b-a by grind) (show 0 ≤ b+a by grind)
  have h2 := Rat.mul_pos (show 0 < 2*b-c by grind) (show 0 < 2*b+c by grind)
  grind

-- A nonacute vertex lies in the disk on the opposite side as diameter;
-- moving the center a positive distance toward the vertex gives strict slack.
theorem nonacute_disk_margin (x h m e : Rat) (hh : 0 < h) (he : 0 < e)
    (hC : (x-m)^2+h^2 ≤ m^2) :
    (x-m)^2+(h-e)^2 < m^2+e^2 := by
  have hp := Rat.mul_pos hh he
  grind

theorem raised_radius (m e : Rat) (he : 0 < e) : m^2 < m^2+e^2 := by
  have hp := Rat.mul_pos he he
  grind

-- Squared-distance difference to two fixed vertices is affine on a segment.
theorem squared_difference_affine (ax ay bx byy x y z w t : Rat) :
    ((1-t)*x+t*z-ax)^2+((1-t)*y+t*w-ay)^2-
    (((1-t)*x+t*z-bx)^2+((1-t)*y+t*w-byy)^2) =
    (1-t)*((x-ax)^2+(y-ay)^2-((x-bx)^2+(y-byy)^2))+
      t*((z-ax)^2+(w-ay)^2-((z-bx)^2+(w-byy)^2)) := by grind

theorem affine_margin (d t : Rat) (hd : 0 < d) (ht : t < 1) :
    0 < (1-t)*d := Rat.mul_pos (by grind) hd

theorem height_distance_decreases (H y z : Rat) (hy : y < z) (hz : z < H) :
    (H-z)^2 < (H-y)^2 := by
  have hp := Rat.mul_pos (show 0 < z-y by grind) (show 0 < 2*H-y-z by grind)
  grind

-- Endpoint cross-diagonal is strictly longer than the target radial edge.
theorem right_endpoint_cross (l d r2 a2 ip : Rat) (hl : 0 < l)
    (hd : 0 < d) (hip : 0 < ip) (ha : 0 ≤ a2) :
    l*l*r2 < l*l*r2+2*l*d*ip+d*d*a2 := by
  have h1 := Rat.mul_pos (Rat.mul_pos hl hd) hip
  have h2 := Rat.mul_nonneg (Rat.mul_nonneg (show 0 ≤ d by grind) (show 0 ≤ d by grind)) ha
  grind

theorem left_endpoint_cross (l d r2 a2 ip : Rat) (hl : 0 < l)
    (hd : 0 < d) (hip : ip < 0) (ha : 0 ≤ a2) :
    l*l*r2 < l*l*r2-2*l*d*ip+d*d*a2 := by
  have h1 := Rat.mul_pos (Rat.mul_pos hl hd) (show 0 < -ip by grind)
  have h2 := Rat.mul_nonneg (Rat.mul_nonneg (show 0 ≤ d by grind) (show 0 ≤ d by grind)) ha
  grind

-- A convex scalar diameter function, starting below target, cannot remain
-- equal to target at a later point once it first attains the target.
theorem convex_crossing_unique (u v z fu D fz : Rat)
    (huv : u < v) (hvz : v < z) (hfu : fu < D)
    (hconv : (z-u)*D ≤ (z-v)*fu+(v-u)*fz) : D < fz := by
  by_cases hn : D < fz
  · exact hn
  · exfalso
    have h1 := Rat.mul_pos (show 0 < z-v by grind) (show 0 < D-fu by grind)
    have h2 := Rat.mul_nonneg (show 0 ≤ v-u by grind) (show 0 ≤ D-fz by grind)
    grind

-- The endpoint dot-product signs used in the limiting radial strip argument.
theorem right_dot_positive (b2 c2 a2 : Rat) (hbc : b2 ≤ c2) (ha : 0 < a2) :
    0 < (c2-b2+a2)/2 := by grind

theorem left_dot_negative (b2 c2 a2 : Rat) (hbc : c2 ≤ b2) (ha : 0 < a2) :
    (c2-b2-a2)/2 < 0 := by grind

end QuadrilateralDiameter140
#print axioms QuadrilateralDiameter140.midpoint_parallelogram_margin
#print axioms QuadrilateralDiameter140.nonacute_disk_margin
#print axioms QuadrilateralDiameter140.raised_radius
#print axioms QuadrilateralDiameter140.squared_difference_affine
#print axioms QuadrilateralDiameter140.affine_margin
#print axioms QuadrilateralDiameter140.height_distance_decreases
#print axioms QuadrilateralDiameter140.right_endpoint_cross
#print axioms QuadrilateralDiameter140.left_endpoint_cross
#print axioms QuadrilateralDiameter140.convex_crossing_unique
#print axioms QuadrilateralDiameter140.right_dot_positive
#print axioms QuadrilateralDiameter140.left_dot_negative
