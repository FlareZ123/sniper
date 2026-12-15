import Lean

namespace W5EqualityProfiles64

/-- The tetrahedral local defect has a sharp scalar floor. -/
theorem defect_floor (A B C : Nat)
    (hTotal : A + B + C = 8)
    (hCA : A ≤ C) :
    24 ≤ 2 * A + 3 * B + 4 * C := by
  omega

/-- Equality in the scalar defect floor forces the pair and four-support
excesses to agree. -/
theorem equality_saturates_pair_and_four_support (A B C : Nat)
    (hTotal : A + B + C = 8)
    (hDefect : 2 * A + 3 * B + 4 * C = 24) :
    A = C := by
  omega

/-- Exact defect identity, useful away from equality. -/
theorem defect_identity (A B C : Nat)
    (hTotal : A + B + C = 8) (hCA : A ≤ C) :
    2 * A + 3 * B + 4 * C = 24 + (C - A) := by
  omega

end W5EqualityProfiles64
