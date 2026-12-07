import Std
import Init.Grind.Ring.Field
open Lean.Grind

/-! Coordinate identities for the two-deficient-triples cut obstruction.
The tensor/subspace and compatibility argument is given in the prose proof. -/
namespace TripleDefectCut25
variable {F : Type} [Field F]

-- Coordinates of u tensor T - v tensor R vanish after the common contraction.
theorem common_contraction_cancel (u v : F) : u*v - v*u = 0 := by grind

-- Applying the annihilator of u to the first-mode coordinates shows
-- that a vanishing difference would force a forbidden zero slice of R.
theorem annihilator_identity (u0 u1 v t r0 r1 : F) :
    u1*(u0*t-v*r0) - u0*(u1*t-v*r1) = -(v*(u1*r0-u0*r1)) := by grind

theorem nonzero_difference (u0 u1 v t r0 r1 : F)
    (hv : v ≠ 0) (hr : u1*r0-u0*r1 ≠ 0) :
    (u0*t-v*r0 ≠ 0) ∨ (u1*t-v*r1 ≠ 0) := by
  by_cases h0 : u0*t-v*r0 = 0
  · right
    intro h1
    have hi := annihilator_identity u0 u1 v t r0 r1
    rw [h0,h1] at hi
    grind
  · exact Or.inl h0

-- Pair incidence bound for a linear triple system on t indices.
theorem pair_budget (t k : Nat) (h : 6*k ≤ t*(t-1)) :
    k ≤ (t*(t-1))/6 := by omega
end TripleDefectCut25
#print axioms TripleDefectCut25.common_contraction_cancel
#print axioms TripleDefectCut25.annihilator_identity
#print axioms TripleDefectCut25.nonzero_difference
#print axioms TripleDefectCut25.pair_budget
