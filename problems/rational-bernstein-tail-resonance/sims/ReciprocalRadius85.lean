import Std

/-! Supporting scalar geometry of the reciprocal-radius beta transfer.
Analytic norm estimates are not formalized here. -/
namespace ReciprocalRadius85

/-- The transformed point satisfies the exact squared radial relation after
clearing the positive denominator L=1+t. -/
theorem contracted_square (U Y t : Rat) :
    U + (Y + t*(U+Y)) = (1+t)*(U+Y) := by
  rw [Rat.add_mul, Rat.mul_add, Rat.one_mul]
  simp only [Rat.add_assoc]

theorem shifted_quadratic (A R B t : Rat) :
    (1+t)*A + R - 2*B = (A+R-2*B)+t*A := by grind

/-- The explicit substitution preserves the cone constraint: the tangential
norm decreases faster than the total norm. Squared cone inequality is
U <= 3 Y, where U=|u|^2, Y=|y|^2. -/
theorem cone_preserved (U Y t : Rat) (hU : 0 ≤ U) (hY : 0 ≤ Y)
    (ht : 0 ≤ t) (h : U ≤ 3*Y) : U ≤ 3*(Y+t*(U+Y)) := by
  have h0 : 0 ≤ U+Y := by grind
  have h1 := Rat.mul_nonneg ht h0
  grind

/-- Exact low-mode margin: beta-alpha-l is positive for all l<=K when
beta-alpha-K>0. -/
theorem low_mode_margin (beta alpha K l : Rat)
    (h : 0 < beta-alpha-K) (hl : l ≤ K) : 0 < beta-alpha-l := by grind

/-- Reciprocal sum separation is implied by the previous max/min bound,
expressed in cleared product form. -/
theorem sum_gap_from_max (S T B C A : Rat)
    (hS : 0 ≤ S) (hT : 0 ≤ T) (hB : 0 ≤ B)
    (hSB : S ≤ B) (hTC : T ≤ C) (hBC : B*C ≤ A) : S*T ≤ A := by
  exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hSB hT)
    (Rat.le_trans (Rat.mul_le_mul_of_nonneg_left hTC hB) hBC)

/-- A fixed positive margin between the decay exponent and beta at the outer
edge survives compensation. -/
theorem outer_margin (beta alpha K : Rat) (h : beta < alpha+K+1) :
    0 < alpha+K+1-beta := by grind

#print axioms contracted_square
#print axioms shifted_quadratic
#print axioms cone_preserved
#print axioms low_mode_margin
#print axioms sum_gap_from_max
#print axioms outer_margin
end ReciprocalRadius85
