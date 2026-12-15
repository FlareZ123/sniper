import Std
namespace MutualJ2OneZ

-- Four forbidden residues cannot exhaust the smallest complementary prime.
theorem fourExclusions : ∀ a b c d : Fin 5,
    ∃ y : Fin 5, y ≠ a ∧ y ≠ b ∧ y ≠ c ∧ y ≠ d := by decide

-- Rational square ratios on a mixed gap-105 block.
theorem gap105 : ∀ a b : Fin 11,
    a.val > 0 → b.val > 0 → Nat.gcd a.val b.val = 1 →
    105 % (a.val*a.val + b.val*b.val) = 0 →
    (a.val = 1 ∧ b.val = 2) ∨ (a.val = 2 ∧ b.val = 1) := by decide

-- Two nonzero residues of F_3 can sum to every residue.
theorem twoUnitsThree : ∀ t : Fin 3,
    ∃ a : Fin 3, a.val ≠ 0 ∧ (t.val+3-a.val)%3 ≠ 0 := by decide

-- Doubling an integral valuation cannot yield either valuation of 2 or 1/2.
theorem evenNotUnit (a : Int) : 2*a ≠ 1 ∧ 2*a ≠ -1 := by omega

-- Stable diagonal bound after a 5^2 lift.
theorem stableDiagonal (a : Nat) (h : 25 ∣ a) (bound : a ≤ 21) : a = 0 := by
  obtain ⟨k,hk⟩ := h
  omega

#print axioms fourExclusions
#print axioms gap105
#print axioms twoUnitsThree
#print axioms evenNotUnit
#print axioms stableDiagonal
end MutualJ2OneZ
