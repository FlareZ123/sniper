import Std

namespace Curvature99

theorem sq_nonneg (x : Rat) : 0 <= x*x := by
  by_cases h : 0 <= x
  · exact Rat.mul_nonneg h h
  · have hh : 0 <= -x := by grind
    have := Rat.mul_nonneg hh hh
    grind

-- The endpoint mixture estimate uses no transcendental functions.
theorem deficit_mix (b m d x y theta w : Rat)
    (hd : d <= m) (hw0 : 0 <= w) (hwt : w <= theta) (ht : theta <= 1)
    (hx : m <= b-x*x) (hy : d <= b-y*y) :
    m-theta*(m-d) <= b-((1-w)*x+w*y)*((1-w)*x+w*y) := by
  have hw1 : 0 <= 1-w := by grind
  have hx' := Rat.mul_nonneg hw1 (show 0 <= b-x*x-m by grind)
  have hy' := Rat.mul_nonneg hw0 (show 0 <= b-y*y-d by grind)
  have hs := Rat.mul_nonneg (Rat.mul_nonneg hw0 hw1) (sq_nonneg (x-y))
  have hm := Rat.mul_nonneg (show 0 <= theta-w by grind) (show 0 <= m-d by grind)
  have he : b-((1-w)*x+w*y)*((1-w)*x+w*y) - (m-theta*(m-d)) =
      (1-w)*(b-x*x-m) + w*(b-y*y-d) + w*(1-w)*((x-y)*(x-y)) + (theta-w)*(m-d) := by grind
  grind

-- Endpoint measure J1 is no heavier than J0, so its mixture fraction is <= theta.
theorem effective_weight (j0 j1 theta j w : Rat)
    (hj0 : 0 < j0) (hj1 : 0 <= j1) (hle : j1 <= j0)
    (ht0 : 0 <= theta) (ht1 : theta < 1)
    (hj : j = (1-theta)*j0+theta*j1) (hw : w*j = theta*j1) :
    0 < j /\ 0 <= w /\ w <= theta := by
  have ha : 0 < 1-theta := by grind
  have hp := Rat.mul_pos ha hj0
  have hq := Rat.mul_nonneg ht0 hj1
  have hjp : 0 < j := by grind
  have hjge : j1 <= j := by
    have := Rat.mul_nonneg (show 0 <= 1-theta by grind) (show 0 <= j0-j1 by grind)
    grind
  have hmul := Rat.mul_nonneg ht0 (show 0 <= j-j1 by grind)
  refine ⟨hjp, ?_, ?_⟩
  · apply Rat.le_of_mul_le_mul_right (c := j) _ hjp
    grind
  · apply Rat.le_of_mul_le_mul_right (c := j) _ hjp
    grind

-- Interpolation between d and m: theta=(c-d)/(m-d), loss <= c-d.
theorem interpolated_loss (m d c theta : Rat)
    (h : theta*(m-d) = c-d) : m-theta*(m-d) = m+d-c := by grind

def budget (k : Nat) (m c : Rat) : Rat := 3*c + (4/3 : Rat)^k*(m-3*c)

def denominator (k : Nat) : Rat := 3-2*(3/4 : Rat)^k

theorem budget_zero (m c : Rat) : budget 0 m c = m := by
  unfold budget
  grind

theorem budget_succ (k : Nat) (m c : Rat) :
    budget (k+1) m c = (4/3 : Rat)*budget k m c-c := by
  unfold budget
  rw [Rat.pow_succ]
  grind

theorem inverse_powers (k : Nat) : (4/3 : Rat)^k*(3/4 : Rat)^k = 1 := by
  induction k with
  | zero => grind
  | succ k ih =>
    rw [Rat.pow_succ, Rat.pow_succ]
    grind

theorem budget_identity (k : Nat) (m c : Rat) :
    budget k m c-c = (4/3 : Rat)^k*(m-denominator k*c) := by
  unfold budget denominator
  have := inverse_powers k
  grind

#print axioms deficit_mix
#print axioms effective_weight
#print axioms interpolated_loss
#print axioms budget_zero
#print axioms budget_succ
#print axioms inverse_powers
#print axioms budget_identity
end Curvature99
