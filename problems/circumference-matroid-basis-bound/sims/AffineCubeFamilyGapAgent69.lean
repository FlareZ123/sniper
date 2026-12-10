import Std

namespace AffineCubeFamilyGapAgent69

-- The strict seed comparison used by the direct-sum family.
theorem seed_gap : 20^4 < 56^3 := by decide

-- For h copies of the 3-block affine-cube direct sum, the basis count
-- 56^(3h) strictly exceeds the conjectured value 20^(4h).
theorem family_gap (h : Nat) (hn : h ≠ 0) :
    20^(4*h) < 56^(3*h) := by
  have hp : (20^4)^h < (56^3)^h := Nat.pow_lt_pow_left seed_gap hn
  simpa [Nat.pow_mul] using hp

#print axioms seed_gap
#print axioms family_gap

end AffineCubeFamilyGapAgent69
