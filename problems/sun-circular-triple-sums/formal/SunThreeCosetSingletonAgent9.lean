import Std
namespace SunThreeCosetSingletonAgent9

/-- In a cyclic subgroup of order at least six, the two forbidden
    residue sets for inserting the singleton into the two blocks are disjoint.
    This checks the coefficient arithmetic only, not the ambient group proof. -/
theorem residue_bad_sets_disjoint (n t : Nat) (hn : 6 ≤ n) :
    ¬ ((t = 2 ∨ t = 3) ∧ (t + 2 = n ∨ t + 1 = n)) := by
  omega

#print axioms residue_bad_sets_disjoint
end SunThreeCosetSingletonAgent9
