import Lean

namespace PairTraceAdditivity21

/-- The trace of a Hermitian two-eigenvalue Fourier block is the sum
of its two (integer) adjacency eigenvalues. -/
def pairTrace (a b : Int) : Int := a + b

/-- The three complementary pairings of four eigenvalues satisfy the
usual parallelogram identities. -/
theorem pairTrace_parallelogram (a b c d : Int) :
    pairTrace a b + pairTrace c d = pairTrace a c + pairTrace b d ∧
    pairTrace a b + pairTrace c d = pairTrace a d + pairTrace b c := by
  constructor <;> simp [pairTrace] <;> omega

/-- Two crossing pair-sum equalities force equality of two eigenvalues. -/
theorem cross_pairing_one (a b c d : Int)
    (h₁ : pairTrace a b = pairTrace c d)
    (h₂ : pairTrace a c = pairTrace b d) : b = c := by
  simp [pairTrace] at h₁ h₂
  omega

theorem cross_pairing_two (a b c d : Int)
    (h₁ : pairTrace a b = pairTrace c d)
    (h₂ : pairTrace a d = pairTrace b c) : b = d := by
  simp [pairTrace] at h₁ h₂
  omega

theorem cross_pairing_three (a b c d : Int)
    (h₁ : pairTrace a c = pairTrace b d)
    (h₂ : pairTrace a d = pairTrace b c) : c = d := by
  simp [pairTrace] at h₁ h₂
  omega

/-- For four pairwise-distinct eigenvalues, at most one of the three
perfect pairings can have equal traces on its two edges. -/
theorem at_most_one_disjoint_pairing (a b c d : Int)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d) :
    ¬ ((pairTrace a b = pairTrace c d) ∧ (pairTrace a c = pairTrace b d)) ∧
    ¬ ((pairTrace a b = pairTrace c d) ∧ (pairTrace a d = pairTrace b c)) ∧
    ¬ ((pairTrace a c = pairTrace b d) ∧ (pairTrace a d = pairTrace b c)) := by
  constructor
  · intro h
    exact hbc (cross_pairing_one a b c d h.1 h.2)
  constructor
  · intro h
    exact hbd (cross_pairing_two a b c d h.1 h.2)
  · intro h
    exact hcd (cross_pairing_three a b c d h.1 h.2)

end PairTraceAdditivity21
