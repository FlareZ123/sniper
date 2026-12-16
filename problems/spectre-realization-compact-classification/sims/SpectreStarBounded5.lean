import Std

namespace SpectreStarBounded5

/-- Asymmetric two-flank gadget with a zero coefficient, common extrema. -/
def H (D q x : Int) : Prop :=
  (-3*D <= x ∧ x <= -q) ∨ (0 <= x ∧ x <= 3*D)

/-- Every small step remains central. -/
theorem central (D q s x : Int) (hD : 0 <= D) (hq : 0 <= q) (hqD : q <= D)
    (hs : 0 <= s) (hsD : s <= D) (hx : H D q x) : H D q (x+s) ∨ H D q (x-s) := by
  unfold H at *
  omega

/-- Zero and both extremes survive every permitted gap. -/
theorem common_extrema (D q : Int) (hD : 0 <= D) (hq : 0 <= q) (hqD : q <= D) :
    H D q 0 ∧ H D q (-3*D) ∧ H D q (3*D) := by
  unfold H
  omega

/-- Shrinking the negative gap enlarges the gadget. -/
theorem nesting (D q q' x : Int) (h : q' <= q) (hx : H D q x) : H D q' x := by
  unfold H at *
  omega

/-- At gap zero the full interval is recovered. -/
theorem full_at_zero (D x : Int) : H D 0 x ↔ -3*D <= x ∧ x <= 3*D := by
  unfold H
  omega

/-- All overlong integer-scaled steps are excluded, using doubled coordinates
    to encode the half-unit witness in the second branch. -/
theorem overlong (D s : Int) (hD : 0 < D) (hs : D < s) :
    ∃ x : Int, H (2*D) (2*D) x ∧ ¬ H (2*D) (2*D) (x+2*s) ∧
      ¬ H (2*D) (2*D) (x-2*s) := by
  by_cases h1 : s < 2*D
  · refine ⟨-4*D, ?_⟩
    unfold H
    omega
  · by_cases h2 : s <= 3*D
    · refine ⟨2*s-D, ?_⟩
      unfold H
      omega
    · refine ⟨0, ?_⟩
      unfold H
      omega

#print axioms central
#print axioms common_extrema
#print axioms nesting
#print axioms full_at_zero
#print axioms overlong

end SpectreStarBounded5
