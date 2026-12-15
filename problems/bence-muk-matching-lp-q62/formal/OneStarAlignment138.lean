import Std

namespace Agent138

/-- x,y,z count category-1, category-2 and double-star copies respectively.
The two lower deadline tests bound the first two prefix counts. -/
theorem starCopies_bound (x y z : Nat)
    (h₁ : x + z ≤ 1) (h₂ : x + y + 2*z ≤ 2) :
    x + y + z ≤ 2 := by omega

/-- Delete vertex 1, interchange the first two surviving labels, and
append 1 to every set containing lower label 1. The upper first three
prefix counts are feasible. -/
theorem deleteOne_prefixes (x y z : Nat)
    (h₁ : x + z ≤ 1) (h₂ : x + y + 2*z ≤ 2) :
    x + z ≤ 1 ∧ (x + z) + (y + z) ≤ 2 ∧
      (x + y + 2*z) + (x + z) ≤ 3 := by omega

/-- Delete 2,3 and append 3 to the first-star types, 2 to the other
star type. The upper prefix counts through the first survivor 4 fit. -/
theorem deleteTwo_prefixes (x y z : Nat)
    (h₁ : x + z ≤ 1) (h₂ : x + y + 2*z ≤ 2) :
    x + z ≤ 1 ∧ x + y + z ≤ 2 ∧
      (x + y + z) + (x + z) ≤ 3 ∧
      (x + y + 2*z) + (x + y + z) ≤ 4 := by omega

/-- The gap condition is exact, not merely sufficient. -/
theorem gapQuota_iff (p q t d : Nat) (h : p ≤ q) :
    p + t ≤ q + d ↔ t ≤ d + (q-p) := by omega

/-- Ordinary compensated prefixes: appended copies at most deleted
positions preserve every lower deadline bound. -/
theorem compensatedPrefix (p q t d : Nat) (h : p ≤ q) (ht : t ≤ d) :
    p + t ≤ q + d := by omega

/-- For a repeated pair with total multiplicity three, the cap two
excludes exactly the simultaneous early selections. -/
theorem repeatedPairQuota (e s : Nat) (hs : s ≤ 1) :
    2*e + s ≤ 2 ↔ e + s ≤ 1 := by omega

/-- For a matching with one fixed early star, the remaining two early
choices must be disjoint when the total quota is two. -/
theorem fixedStarQuota (e s : Nat) : 1 + e + s ≤ 2 ↔ e + s ≤ 1 := by omega

end Agent138

#print axioms Agent138.starCopies_bound
#print axioms Agent138.deleteOne_prefixes
#print axioms Agent138.deleteTwo_prefixes
#print axioms Agent138.gapQuota_iff
#print axioms Agent138.compensatedPrefix
#print axioms Agent138.repeatedPairQuota
#print axioms Agent138.fixedStarQuota
