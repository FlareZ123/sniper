import Std

set_option warningAsError true
set_option linter.unusedVariables false

namespace LeafJoinedReview74

-- Convexity proof's rational Jensen argument: the average is strictly > d-1.
theorem jensen_abscissa (d : Rat) (hd : 2 <= d) :
    d*d+1 > (d+1)*(d-1) := by grind

-- Independent ray selection certificate: on the real unit interval the
-- normalized cubic is strictly decreasing whenever r>1.
def cubic (r v : Rat) : Rat := v*v*v-3*r*v+2

theorem ray_diff (r a b : Rat) :
    cubic r b - cubic r a = (b-a)*(b*b+a*b+a*a-3*r) := by
  unfold cubic; grind

theorem ray_decreasing (r a b : Rat) (hr : 1 < r)
    (ha : 0 <= a) (hab : a < b) (hb : b <= 1) :
    cubic r b < cubic r a := by
  have ha1 : a <= 1 := by grind
  have hb0 : 0 <= b := by grind
  have hbb : b*b <= 1 := by
    have h : 0 <= (1-b)*(1+b) := Rat.mul_nonneg (by grind) (by grind)
    grind
  have haa : a*a <= 1 := by
    have h : 0 <= (1-a)*(1+a) := Rat.mul_nonneg (by grind) (by grind)
    grind
  have hab1 : a*b <= 1 := by
    have h : 0 <= a*(1-b) := Rat.mul_nonneg ha (by grind)
    grind
  have hneg : b*b+a*b+a*a-3*r < 0 := by grind
  have hp : (b-a)*(b*b+a*b+a*a-3*r) < 0 := by
    have hp0 : 0 < (b-a)*(-(b*b+a*b+a*a-3*r)) := Rat.mul_pos (by grind) (by grind)
    grind
  rw [← ray_diff] at hp
  grind

theorem ray_zero_bound (r v : Rat) (hr : 1 < r) (hv0 : 0 < v)
    (hv1 : v < 1) (hz : cubic r v = 0) : r*v < 1 := by
  have h : 0 < (1-v)*v*v := Rat.mul_pos (Rat.mul_pos (by grind) hv0) hv0
  have h2 : v*v <= 1 := by
    have hh : 0 <= (1-v)*(1+v) := Rat.mul_nonneg (by grind) (by grind)
    grind
  have h3 : v*v*v < 1 := by
    have hh : 0 <= v*(1-v*v) := Rat.mul_nonneg (by grind) (by grind)
    grind
  unfold cubic at hz
  grind

theorem ray_at_one (r : Rat) (hr : 1 < r) : cubic r 1 < 0 := by
  unfold cubic; grind

theorem ray_at_zero (r : Rat) : cubic r 0 = 2 := by
  unfold cubic; grind

theorem ray_limit_unique (v : Rat) (hv : 0 <= v) (hv1 : v <= 1)
    (hz : cubic 1 v = 0) : v=1 := by
  have h : cubic 1 v = (v-1)*(v-1)*(v+2) := by unfold cubic; grind
  have hh : 0 < v+2 := by grind
  grind

#print axioms jensen_abscissa
#print axioms ray_diff
#print axioms ray_decreasing
#print axioms ray_zero_bound
#print axioms ray_at_one
#print axioms ray_at_zero
#print axioms ray_limit_unique

end LeafJoinedReview74
