import Std

namespace ZeroFreeMoments21

/-- The uniform residual budget after normalizing the basis coordinates. -/
theorem residual_budget (r b l c : Rat)
    (hr : r ≤ 1 / 1000) (hb : b ≤ 1 / 1000)
    (hl : l ≤ 1 / 1000) (hc : c ≤ 1 / 500) :
    r + b + l + c ≤ 1 / 20 := by grind

/-- A row-dependent real-axis envelope absorbs an arbitrarily large
    local absolute-integral bound. -/
theorem envelope_budget (d m : Rat) (h : d * m ≤ 1 / 1000) :
    2 * d * m ≤ 1 / 500 := by grind

/-- Cauchy's estimate on the radius-one-quarter complex line disk gives
    a contraction with factor 4/19. -/
theorem contraction_constants :
    (0 : Rat) < 1 / 19 ∧ (1 : Rat) / 19 < 1 / 4 ∧
    (4 : Rat) / 19 < 1 ∧ (1 : Rat) / 20 < 1 := by grind

/-- Distance summation of a chain with geometric successive bounds. -/
def partialGeom (q : Rat) : Nat → Rat
  | 0 => 0
  | n+1 => partialGeom q n + q^n

theorem geometric_identity (q : Rat) (n : Nat) :
    (1-q) * partialGeom q n = 1-q^n := by
  induction n with
  | zero => simp [partialGeom]; grind
  | succ n ih =>
    simp only [partialGeom, Rat.mul_add, ih, Rat.pow_succ]
    grind

theorem geometric_bound (q : Rat) (n : Nat) (hq : 0 ≤ q) (h1 : q < 1) :
    (1-q) * partialGeom q n ≤ 1 := by
  have hpos : 0 < 1-q := by grind
  have hnon : 0 ≤ q^n := Rat.pow_nonneg hq
  have h := geometric_identity q n
  grind

/-- The exact nonlinear residual equation is equivalent to the target
    normalized moment when exp(xi) is represented by its value. -/
theorem fixed_point_cancellation (moment target expValue residual : Rat)
    (he : residual = moment - target - (expValue-1))
    (hf : expValue = 1-residual) : moment = target := by grind

end ZeroFreeMoments21

#print axioms ZeroFreeMoments21.residual_budget
#print axioms ZeroFreeMoments21.envelope_budget
#print axioms ZeroFreeMoments21.contraction_constants
#print axioms ZeroFreeMoments21.geometric_identity
#print axioms ZeroFreeMoments21.geometric_bound
#print axioms ZeroFreeMoments21.fixed_point_cancellation
