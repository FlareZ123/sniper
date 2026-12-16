import Lean

/-- Sharp upper bound on the scalar hyperplane threshold. -/
theorem hyperplane_threshold_bound (a0 a1 a2 A : Rat)
    (h1 : a1 <= a0) (h2 : a2 <= a0) (hA : a1+a2 <= A) :
    3*(a1+a2-a0) <= a0+2*A-a1-a2 := by grind

/-- Equality in the scalar threshold forces the three largest entries equal
    and no remaining pivot mass. -/
theorem hyperplane_threshold_equality (a0 a1 a2 A : Rat)
    (h1 : a1 <= a0) (h2 : a2 <= a0) (hA : a1+a2 <= A)
    (he : 3*(a1+a2-a0) = a0+2*A-a1-a2) :
    a1 = a0 ∧ a2 = a0 ∧ A = a1+a2 := by grind

/-- Untruncated pair bound suffices when each single residual is at most one. -/
theorem truncated_pair_bound (b1 b2 c : Rat)
    (h1 : b1 <= 1) (h2 : b2 <= 1) (hc : 1 <= c)
    (h : b1+b2 <= c) : max 0 b1 + max 0 b2 <= c := by
  rcases (Rat.le_total : (0 : Rat) <= b1 ∨ b1 <= 0) with hb1 | hb1 <;>
  rcases (Rat.le_total : (0 : Rat) <= b2 ∨ b2 <= 0) with hb2 | hb2 <;> grind

/-- Numerator and denominator of the exact threshold yield the pair inequality. -/
theorem threshold_pair_identity (a0 B A q : Rat) :
    (1+q)*(B-a0) - 2*q*A = (B-a0)-q*(a0+2*A-B) := by grind

/-- A sharp rank-two residual has at most six coordinates when each
    sensitivity exceeds 1-1/sqrt(2), which in particular exceeds 2/7.
    Integer count bound after summing sensitivities. -/
theorem rank_two_bad_count (e : Nat) (he : 2*e < 14) : e <= 6 := by omega

theorem rank_two_bad_dimension (e : Nat) (he : e <= 6) : e-2 <= 4 := by omega

#print axioms hyperplane_threshold_bound
#print axioms hyperplane_threshold_equality
#print axioms truncated_pair_bound
#print axioms threshold_pair_identity
#print axioms rank_two_bad_count
#print axioms rank_two_bad_dimension
