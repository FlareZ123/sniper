import Lean

namespace MarkedCubicCutCounts

/-- Among three marked edges, at least one shore contains at most one
    edge wholly internal to it. -/
theorem one_shore_has_at_most_one
    (qA qB r : Nat)
    (h : qA + qB + r = 3) :
    qA ≤ 1 ∨ qB ≤ 1 := by
  omega

/-- If a nontrivial auxiliary 3-cut has at least one marked edge internal
    to each shore, these are the only possible distributions. -/
theorem nontrivial_cut_distributions
    (qA qB r : Nat)
    (h : qA + qB + r = 3)
    (ha : 1 ≤ qA)
    (hb : 1 ≤ qB) :
    (qA = 1 ∧ qB = 1 ∧ r = 1) ∨
    (qA = 2 ∧ qB = 1 ∧ r = 0) ∨
    (qA = 1 ∧ qB = 2 ∧ r = 0) := by
  omega

/-- The lifted cut has the auxiliary cut size plus the marked edges
    wholly internal to the shore placed opposite the deleted vertex. -/
def liftedCutSize (cutSize internalMarked : Nat) : Nat :=
  cutSize + internalMarked

theorem small_cut_lifts_to_at_most_three
    (cutSize internalMarked : Nat)
    (hcut : cutSize ≤ 2)
    (hmarked : internalMarked ≤ 1) :
    liftedCutSize cutSize internalMarked ≤ 3 := by
  simp [liftedCutSize]
  omega

end MarkedCubicCutCounts
