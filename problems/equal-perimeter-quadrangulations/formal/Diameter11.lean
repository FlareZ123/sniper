import Std

/-! Rational coordinate and distance certificates for the three-quadrilateral
construction. The open-neighborhood argument, circle geometry and similarity
amplification are proved over the reals in the accompanying manuscript. -/
namespace Diameter11

def sqdist (x y u v : Rat) : Rat := (x-u)^2+(y-v)^2

theorem sq_nonneg (x : Rat) : 0 ≤ x^2 := by
  by_cases h : 0 ≤ x
  · exact Rat.pow_nonneg h
  · have hh : 0 ≤ -x := by grind
    have hp : 0 ≤ (-x)^2 := Rat.pow_nonneg hh
    grind

theorem bisector_distances (a H : Rat) :
    sqdist 0 H (-a/2) 0 = a^2/4+H^2 ∧
    sqdist 0 H (a/2) 0 = a^2/4+H^2 := by
  unfold sqdist
  constructor <;> grind

theorem apex_distance_difference (a u h H : Rat) :
    sqdist 0 H u h - (a^2/4+H^2) = u^2+h^2-a^2/4-2*h*H := by
  unfold sqdist
  grind

theorem larger_bisector_disk (a u h H H0 : Rat)
    (hh : 0 < h) (hH : H0 < H)
    (hbase : sqdist 0 H0 u h ≤ a^2/4+H0^2) :
    sqdist 0 H u h < a^2/4+H^2 := by
  have h1 := apex_distance_difference a u h H
  have h0 := apex_distance_difference a u h H0
  have hm := Rat.mul_pos hh (show 0 < H-H0 by grind)
  grind

/-- Squared norm of a convex combination is bounded by the maximum of the
squared norms. This is the disk-convexity step, applied to all vertex pairs. -/
theorem convex_norm (x y u v t D : Rat)
    (ht : 0 ≤ t) (ht1 : t ≤ 1) (hx : x^2+y^2 ≤ D)
    (hu : u^2+v^2 ≤ D) :
    ((1-t)*x+t*u)^2+((1-t)*y+t*v)^2 ≤ D := by
  have h1 := Rat.mul_nonneg (show 0 ≤ 1-t by grind) (show 0 ≤ D-(x^2+y^2) by grind)
  have h2 := Rat.mul_nonneg ht (show 0 ≤ D-(u^2+v^2) by grind)
  have h3 := Rat.mul_nonneg ht (show 0 ≤ 1-t by grind)
  have h4 := Rat.mul_nonneg h3 (show 0 ≤ (x-u)^2+(y-v)^2 by
    have h5 := sq_nonneg (x-u)
    have h6 := sq_nonneg (y-v)
    grind)
  grind

/-- The nonacute endpoint case uses homothetic side points on AB and AC. -/
theorem homothetic_chord (ax ay bx bY cx cy t : Rat) :
    sqdist ((1-t)*ax+t*bx) ((1-t)*ay+t*bY)
      ((1-t)*ax+t*cx) ((1-t)*ay+t*cy) =
        t^2*sqdist bx bY cx cy := by
  unfold sqdist
  grind

/-- In the acute case both side points have distance d from A, and the
smallest angle is at most 60 degrees, giving dot product at least d^2/2. -/
theorem acute_chord_bound (x y u v d : Rat)
    (hx : x^2+y^2 = d^2) (hu : u^2+v^2 = d^2)
    (hangle : d^2/2 ≤ x*u+y*v) :
    sqdist x y u v ≤ d^2 := by
  unfold sqdist
  grind

/-- The midpoint corner triangle is a half-scale copy of the input triangle. -/
theorem midpoint_distance (x y u v a b : Rat) :
    sqdist ((x+a)/2) ((y+b)/2) ((u+a)/2) ((v+b)/2) =
      sqdist x y u v/4 := by
  unfold sqdist
  grind

end Diameter11
#print axioms Diameter11.bisector_distances
#print axioms Diameter11.apex_distance_difference
#print axioms Diameter11.larger_bisector_disk
#print axioms Diameter11.convex_norm
#print axioms Diameter11.homothetic_chord
#print axioms Diameter11.acute_chord_bound
#print axioms Diameter11.midpoint_distance
