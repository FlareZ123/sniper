import Std

namespace Agent62

/-- The two-type inverse bound B <= 2^(2s-1) at the endpoint s=4. -/
theorem twoTypePaddingFour :
    129 * 28 * 10^4 < (4096:Nat) * 3 * (10^4-9^4) := by decide

/-- Two types, s=3 and maximum multiplicity five: K >= 38. -/
theorem twoTypePaddingThreeFive :
    (94:Nat)^38 + 94^3 * 100^35 < 100^38 ∧
    33 * 3^3 * 28 * 100^3 < (40:Nat)^3 * 3 * (100^3-94^3) := by decide

/-- Three types, s >= 5: at s=5, 1/32^5+1/128 < 1/84. -/
theorem threeTypeLargePadding :
    84 * ((128:Nat) + 32^5) < 128 * 32^5 := by decide

/-- Four types, s >= 11: (1/4)(8/11)^11 < 3/(28*11). -/
theorem fourTypeLargePadding :
    308 * (8:Nat)^11 < 12 * 11^11 := by decide

/-- For the general fixed-type threshold, (5/32)^3 < 1/84. -/
theorem fixedTypeLargePadding :
    84 * (5:Nat)^3 < 32^3 := by decide

/-- Fourier regularization at rho=7/8. -/
theorem smoothingTail :
    2 * (7:Nat)^8 < 8^8 ∧ 8 * 64 < 16 * 33 ∧ 31 * 6 < 240 := by decide

/-- An even total order with a nonempty odd-order class gives at least
 two copies in that class. This is the numerical core of g0=2. -/
theorem positiveEvenAtLeastTwo (M E : Nat) (hM : 0 < M)
    (hE : E % 2 = 0) (h : M % 2 = E % 2) : 2 ≤ M := by omega

/-- The exponent T/4-(s-1) is strictly negative for s >= 2. -/
theorem inverseExponent (s T : Nat) (hs : 2 ≤ s)
    (hT : T ≤ 2*s-1) : T < 4*(s-1) := by omega

#print axioms twoTypePaddingFour
#print axioms twoTypePaddingThreeFive
#print axioms threeTypeLargePadding
#print axioms fourTypeLargePadding
#print axioms fixedTypeLargePadding
#print axioms smoothingTail
#print axioms positiveEvenAtLeastTwo
#print axioms inverseExponent
end Agent62
