import Lean
import Std
open Lean.Grind

-- At least one of the first three designated triples avoids both endpoints.
-- Since each triple is consecutive, it is then in exactly one of the three
-- regions separated by i and j.  The hypothesis N>=9 is much weaker than
-- the N>=18 used in the actual six-module-block construction.
theorem tripleAwayTwo (N i j : Nat) (hn : N >= 9) (hij : i < j) (hj : j < N) :
  ∃ b : Nat, 3*b+2 < N ∧
  (3*b+2 < i ∨ (i < 3*b ∧ 3*b+2 < j) ∨ j < 3*b) := by
  by_cases h0 : 2 < i ∨ (i < 0 ∧ 2 < j) ∨ j < 0
  · exact ⟨0, by omega, by omega⟩
  by_cases h1 : 5 < i ∨ (i < 3 ∧ 5 < j) ∨ j < 3
  · exact ⟨1, by omega, by omega⟩
  exact ⟨2, by omega, by omega⟩

theorem tripleAwayOne (N i : Nat) (hn : N >= 6) (hi : i < N) :
  ∃ b : Nat, 3*b+2 < N ∧ (3*b+2 < i ∨ i < 3*b) := by
  by_cases h : 2 < i
  · exact ⟨0, by omega, by omega⟩
  exact ⟨1, by omega, by omega⟩

-- The disjoint compensating regions in the exact endpoint argument.
theorem adjacentCompensator (N i j : Nat) (hn : N >= 9) (hij : j = i+1) (hj : j < N) :
  ∃ b : Nat, 3*b+2 < N ∧ (3*b+2 < i ∨ j < 3*b) := by
  obtain ⟨b,hb,h⟩ := tripleAwayTwo N i j hn (by omega) hj
  exact ⟨b,hb,by omega⟩

theorem endpointCompensator (N : Nat) (hn : N >= 9) :
  ∃ b : Nat, 0 < 3*b ∧ 3*b+2 < N-1 := by
  exact ⟨1, by omega, by omega⟩

-- The two normalized circular parameters give a nonconstant translation.
section Algebra
variable {R : Type} [CommRing R]
theorem shiftIdentity (x y z tx ty tz : R) :
  (x+tx)^2+(y+ty)^2+(z+tz)^2 =
  x^2+y^2+z^2 + (tx^2+ty^2+tz^2) + 2*(x*tx+y*ty+z*tz) := by grind

-- Cancellation in the relative-position formula is exact in any additive ring.
theorem endpointDifference (w pre post middle ti tj pi pj : R)
    (h : w=pre+ti+middle+tj+post) :
    ti-pi+middle+pj = w-pre-post-pi+(pj-tj) := by grind
end Algebra

#print axioms tripleAwayTwo
#print axioms tripleAwayOne
#print axioms adjacentCompensator
#print axioms endpointCompensator
#print axioms shiftIdentity
#print axioms endpointDifference
