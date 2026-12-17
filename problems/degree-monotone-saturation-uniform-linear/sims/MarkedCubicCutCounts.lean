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


/-- In a simple cubic graph, a shore of a 2-edge cut has even size
    and cannot have size two, hence has at least four vertices. -/
theorem two_cut_shore_size
    (n e : Nat)
    (h : 3 * n = 2 * e + 2)
    (hsimple : 2 * e ≤ n * (n - 1)) :
    4 ≤ n := by
  omega

theorem two_cut_shore_even
    (n e : Nat)
    (h : 3 * n = 2 * e + 2) :
    n % 2 = 0 := by
  omega

/-- A nontrivial shore of a 3-edge cut in a triangle-free simple cubic
    graph has odd size; if it is not a triangle, it has at least five
    vertices. -/
theorem nontrivial_trianglefree_three_cut_shore_size
    (n e : Nat)
    (h : 3 * n = 2 * e + 3)
    (hn : 1 < n)
    (hnot3 : n ≠ 3) :
    5 ≤ n := by
  omega

theorem three_cut_shore_odd
    (n e : Nat)
    (h : 3 * n = 2 * e + 3) :
    n % 2 = 1 := by
  omega


/-- Once the size-one, triangle, five-, seven-, and nine-vertex cases
    are excluded, cubic degree counting forces a 3-cut shore to have
    at least eleven vertices. -/
theorem three_cut_shore_size_ge_eleven
    (n e : Nat)
    (h : 3 * n = 2 * e + 3)
    (hn : 1 < n)
    (hnot3 : n ≠ 3)
    (hnot5 : n ≠ 5)
    (hnot7 : n ≠ 7)
    (hnot9 : n ≠ 9) :
    11 ≤ n := by
  omega

end MarkedCubicCutCounts
