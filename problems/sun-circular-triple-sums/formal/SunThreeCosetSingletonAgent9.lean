import Std
namespace SunThreeCosetSingletonAgent9
/-- The two forbidden insertion-residue sets can intersect only in quotient
    orders four and five. t is represented in [0,n). -/
theorem residue_exception_classification (n t : Nat) (hn : 4 ≤ n) (ht : t < n) :
    ((t = 2 ∨ t = 3) ∧ (t + 2 = n ∨ t + 1 = n)) →
      ((n = 4 ∧ (t = 2 ∨ t = 3)) ∨ (n = 5 ∧ t = 3)) := by
  omega
/-- In particular, order at least six has no exceptional third coset. -/
theorem residue_bad_sets_disjoint (n t : Nat) (hn : 6 ≤ n) :
    ¬ ((t = 2 ∨ t = 3) ∧ (t + 2 = n ∨ t + 1 = n)) := by
  omega
#print axioms residue_exception_classification
#print axioms residue_bad_sets_disjoint
end SunThreeCosetSingletonAgent9
