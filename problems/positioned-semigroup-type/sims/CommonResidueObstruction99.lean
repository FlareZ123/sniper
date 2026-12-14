import Std

namespace PositionedSemigroupType.CommonResidue

/-- Membership in the symmetric-H semigroup `<d*u, d*v, c>`. -/
def InH (d u v c n : Nat) : Prop :=
  ∃ z r s : Nat, n = z*c + d*(r*u + s*v)

/-- The Apéry exclusion property for a candidate `W` and multiplicity `m`. -/
def IsAperyCandidate (H : Nat → Prop) (m W : Nat) : Prop :=
  ∀ q h : Nat, 0 < q → H h → W ≠ q*m + h

/--
A nonnegative H-decomposition of `W - q*m` rules out the Apéry property.
This is the kernel-checked endpoint used by the common-residue reduction.
-/
theorem h_decomposition_excludes_apery
    (d u v c m W q z r s : Nat)
    (hq : 0 < q)
    (hdec : W = q*m + (z*c + d*(r*u + s*v))) :
    ¬ IsAperyCandidate (InH d u v c) m W := by
  intro hA
  have hh : InH d u v c (z*c + d*(r*u + s*v)) := by
    exact ⟨z, r, s, rfl⟩
  exact hA q (z*c + d*(r*u + s*v)) hq hh hdec

end PositionedSemigroupType.CommonResidue
