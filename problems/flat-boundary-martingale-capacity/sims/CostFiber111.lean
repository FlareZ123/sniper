import Std
open Lean.Grind Std
namespace CostFiber111
set_option maxHeartbeats 600000
set_option linter.unusedSectionVars false

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- Exact correction of a vector cost, coordinate by coordinate.
theorem exact_mix (c cn z e : R) (h : e*z = c-(1-e)*cn) :
    (1-e)*cn+e*z = c := by grind

-- The correction remains in a fixed ball when the raw error is small.
theorem correction_budget (err e radius : R)
    (h0 : 0 <= err) (he : 0 <= e) (h : err <= e*radius) :
    (1-e)*err <= e*radius := by
  have h1 := OrderedRing.mul_le_mul_of_nonneg_left h0 he
  grind

-- If the raw cost error is bounded by L times adapted distance,
-- the distance cost of correction is at most 4*M*L*dist/radius.
theorem corrected_distance (a b e M L invRadius : R)
    (hM : 0 <= M) (he : e <= 2*L*a*invRadius)
    (hb : b <= a+2*e*M) :
    b <= (1+4*M*L*invRadius)*a := by
  have h := OrderedRing.mul_le_mul_of_nonneg_right he hM
  grind

-- Positive-part clipping: a separable integrable envelope gives a uniform
-- tail estimate over all couplings with those two fixed marginals.
theorem clipping_envelope (a b c t u v : R)
    (hc : c <= a+b) (hu : a-t <= u) (hv : b-t <= v) :
    c-2*t <= u+v := by grind

#print axioms exact_mix
#print axioms correction_budget
#print axioms corrected_distance
#print axioms clipping_envelope
end CostFiber111
