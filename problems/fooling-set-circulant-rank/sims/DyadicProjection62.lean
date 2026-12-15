import Std

namespace DyadicProjection62

-- All quantities are integer cardinalities. These are arithmetic kernels,
-- not a formalization of the Fourier or group-theoretic lemmas.
theorem mixed_projection (H B M : Int) (h : B ≤ H) (m : 2 ≤ M) :
    2 * B + (H-B)*M ≥ 2*H := by
  have t := Int.mul_nonneg (show 0 ≤ H-B by omega) (show 0 ≤ M-2 by omega)
  grind

theorem axis_large_support (H Q s m : Int) (h : Q ≤ H) (hs : m ≤ s-1)
    (hc : m*(H-Q) ≥ H-1) : H+(H-Q)*(s-1) ≥ 2*H-1 := by
  have t := Int.mul_nonneg (show 0 ≤ H-Q by omega) (show 0 ≤ s-1-m by omega)
  grind

theorem axis_primitive_orbit (H Q d v : Int) (h : Q ≤ H) (q : 0 ≤ Q)
    (hv : 2*v ≥ d+1) (hd : 0 ≤ d-v) :
    (v-1)*H-(d-v)*Q ≥ 0 := by
  have t := Int.mul_nonneg (show 0 ≤ H-Q by omega) hd
  have u := Int.mul_nonneg (show 0 ≤ 2*v-d-1 by omega) (show 0 ≤ H by omega)
  grind

theorem axis_contains_zero (H Q d : Int) (h : Q ≤ H) (hd : 1 ≤ d) :
    (d-1)*(H-Q) ≥ 0 := Int.mul_nonneg (by omega) (by omega)

theorem cross_projection (H P Q p q u v : Int) (hp : P ≤ H) (hq : Q ≤ H)
    (hu : p-1 ≤ u) (hv : q-1 ≤ v)
    (hc : (p+q-4)*H ≥ (p-1)*Q+(q-1)*P-1) :
    (H-Q)*u+(H-P)*v ≥ 2*H-1 := by
  have t := Int.mul_nonneg (show 0 ≤ H-Q by omega) (show 0 ≤ u-(p-1) by omega)
  have w := Int.mul_nonneg (show 0 ≤ H-P by omega) (show 0 ≤ v-(q-1) by omega)
  grind

theorem general_ratio_axis (H B Q m : Int) (hq : Q ≤ B) (hb : 1 ≤ B)
    (hh : 2*H ≥ 3*B-1) (hm : 3 ≤ m) : m*(H-Q) ≥ H-1 := by
  have t := Int.mul_nonneg (show 0 ≤ H-B by omega) (show 0 ≤ m-3 by omega)
  have w := Int.mul_nonneg (show 0 ≤ m by omega) (show 0 ≤ B-Q by omega)
  grind

theorem one_simple_ratio_axis (H B Q m : Int) (hq : Q ≤ B) (hb : 1 ≤ B)
    (hh : 5*H ≥ 6*B-1) (hm : 6 ≤ m) : m*(H-Q) ≥ H-1 := by
  have t := Int.mul_nonneg (show 0 ≤ H-B by omega) (show 0 ≤ m-6 by omega)
  have w := Int.mul_nonneg (show 0 ≤ m by omega) (show 0 ≤ B-Q by omega)
  grind

theorem equal_weight_large_cut (P d X D q : Int) (_hd : 5 ≤ d) (hp : 3*d ≤ P)
    (hq : q = P-d+1) (hD : 2*(P-d) ≤ D) (hx : X ≤ P) : D-d-X+2 ≥ 0 := by omega

theorem equal_weight_above (P d X D q : Int) (hq : 2 ≤ q) (hx : P ≤ X)
    (hD : D-d-P+2 ≥ 0) : D-d-P+2+(X-P)*(q-2) ≥ 0 := by
  have t := Int.mul_nonneg (show 0 ≤ X-P by omega) (show 0 ≤ q-2 by omega)
  omega

#print axioms mixed_projection
#print axioms axis_large_support
#print axioms axis_primitive_orbit
#print axioms axis_contains_zero
#print axioms cross_projection
#print axioms general_ratio_axis
#print axioms one_simple_ratio_axis
#print axioms equal_weight_large_cut
#print axioms equal_weight_above
end DyadicProjection62
