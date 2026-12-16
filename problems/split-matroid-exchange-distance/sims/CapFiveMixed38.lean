-- The finite matching-and-switch logic used in the bidirectional C repair.
-- The matroid geometry establishing these Boolean hypotheses is analytic.
import Std

theorem matching2 (p q r s : Bool)
    (h1 : p || q = true) (h2 : r || s = true)
    (h3 : p || r = true) (h4 : q || s = true) :
    (p && s = true) ∨ (q && r = true) := by
  cases p <;> cases q <;> cases r <;> cases s <;> simp_all

theorem alternateRepair (p q r s x y z w : Bool)
    (h1 : p || q = true) (h2 : r || s = true)
    (h3 : p || r = true) (h4 : q || s = true)
    (straightFail : p && s = true → x || y = false → q && r = true)
    (crossFail : q && r = true → z || w = false → p && s = true)
    (atLeastFirst : x || y || z || w = true) :
    ((p && s) = true ∧ (x || y) = true) ∨ ((q && r) = true ∧ (z || w) = true) := by
  cases p <;> cases q <;> cases r <;> cases s <;>
    cases x <;> cases y <;> cases z <;> cases w <;> simp_all

theorem spliceBudget (k f b : Nat) (hk : k ≥ 2) (h : f+b ≤ 3) :
    f+b+3*(k-2) ≤ 3*(k-1) := by omega
#print axioms matching2
#print axioms alternateRepair
#print axioms spliceBudget
