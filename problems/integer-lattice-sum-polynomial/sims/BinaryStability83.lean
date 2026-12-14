import Std
namespace BinaryStability83

/-- The quantized symmetric-difference mass must vanish below the gap. -/
theorem closure_mass (N A i t s : Int) (hN : 0 < N) (_hA : 0 ≤ A)
    (hgap : 8*A < N) (hi : -A ≤ i ∧ i ≤ A) (ht : t = -2*i)
    (hs : s = -1 ∨ s=0 ∨ s=1) (hq : 4*t = N*(1-s)) : s=1 ∧ t=0 := by
  rcases hs with h|h|h <;> subst s <;> simp at hq <;> omega

/-- The strict negative-mass gap yields a scale threshold x>=5. -/
theorem support_line_threshold (x : Rat) (hx : 5 ≤ x) :
    1-(1-1/x)/2+(x-2+1/x)/8 ≥ 1 := by
  have hp : 0 < x := by grind
  have hn : x ≠ 0 := by grind
  have hmul : 0 ≤ (x-1)*(x-5) := by
    apply Rat.mul_nonneg <;> grind
  have heq : 8*x*(1-(1-1/x)/2+(x-2+1/x)/8-1) = (x-1)*(x-5) := by
    grind
  have hpos : 0 < 8*x := by grind
  by_cases h : 1-(1-1/x)/2+(x-2+1/x)/8 ≥ 1
  · exact h
  · have hn' : 1-(1-1/x)/2+(x-2+1/x)/8-1 < 0 := by grind
    have hm : 8*x*(1-(1-1/x)/2+(x-2+1/x)/8-1) < 0 := (Rat.mul_neg_iff_of_pos_left hpos).2 hn'
    grind

#print axioms closure_mass
#print axioms support_line_threshold
end BinaryStability83
