import Std

namespace Franel3adic144

-- Exact rational numerators in the geometric expansion of the p=3 block difference.
theorem blockCoeff0 : 10 + 10 + 5 + 2 = 27 := by omega
theorem blockCoeff1 : 200 + 100 + 25 + 8 = 333 := by omega
theorem blockCoeff2 : 4000 + 1000 + 125 + 32 = 5157 := by omega
theorem blockCoeff3 : 80000 + 10000 + 625 + 128 = 90753 := by omega

theorem blockCoeff1_factor : 333 = 9 * 37 := by omega
theorem blockCoeff2_factor : 5157 = 27 * 191 := by omega
theorem blockCoeff3_factor : 90753 = 3 * 30251 := by omega

theorem linearResidue_num : (-37 : Int) % 3 = 200 % 3 := by omega
theorem linearResidue_den : (200 : Int) % 3 = 2 := by omega
theorem quadraticCoeff_divisible : (9 * 191 : Int) % 3 = 0 := by omega
theorem cubicCoeff_divisible : (3 * 30251 : Int) % 3 = 0 := by omega

theorem primitiveHarmonicSquare : (0 + 1 + 0 : Int) % 3 = 1 := by omega
theorem primitiveHarmonicKSum : (0 + 1 + 2 : Int) % 3 = 0 := by omega

theorem cancel_three_power (u x n : Nat) (hu : (3 : Nat).Coprime u)
    (hdiv : 3^n ∣ u*x) : 3^n ∣ x := by
  exact Nat.Coprime.dvd_of_dvd_mul_left (Nat.Coprime.pow_left n hu) hdiv

#print axioms Franel3adic144.blockCoeff0
#print axioms Franel3adic144.blockCoeff1
#print axioms Franel3adic144.blockCoeff2
#print axioms Franel3adic144.blockCoeff3
#print axioms Franel3adic144.blockCoeff1_factor
#print axioms Franel3adic144.blockCoeff2_factor
#print axioms Franel3adic144.blockCoeff3_factor
#print axioms Franel3adic144.linearResidue_num
#print axioms Franel3adic144.linearResidue_den
#print axioms Franel3adic144.quadraticCoeff_divisible
#print axioms Franel3adic144.cubicCoeff_divisible
#print axioms Franel3adic144.primitiveHarmonicSquare
#print axioms Franel3adic144.primitiveHarmonicKSum
#print axioms Franel3adic144.cancel_three_power

end Franel3adic144
