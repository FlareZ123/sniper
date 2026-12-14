import Std

namespace ConductorStrip78

-- The maximal-rank conductor prime costs one extra factor of two;
-- every other unramified conductor prime costs at least one as well.
theorem valuationLower (r k a rest j nu : Nat)
    (ha : k + 1 <= a) (hr : j <= rest)
    (hn : nu + k = r + a + rest) : r + (j + 1) <= nu := by
  omega

theorem minLayer (r j nu : Nat) (hj : 1 <= j)
    (h : r + j <= nu) (hn : nu = 1) : r = 0 /\ j = 1 := by
  omega

theorem twoSupportVanish (r j nu : Nat)
    (hj : 2 <= j) (h : r + j <= nu) : 2 <= nu := by
  omega

-- Normalize each prime factor to 1 modulo the high power of two.
-- Products add the next-bit defects because the cross term vanishes.
theorem normalizedProduct (M a b : Int) (hm : M % 2 = 0) (hz : M ≠ 0) :
    ((1 + M*a)*(1 + M*b) - 1) / M % 2 = (a+b)%2 := by
  have he : (1 + M*a)*(1 + M*b) - 1 = M*(a+b+M*a*b) := by
    grind
  rw [he, Int.mul_ediv_cancel_left _ hz]
  have heven : M*a*b % 2 = 0 := by
    calc
      M*a*b % 2 = ((M*a)%2 * (b%2))%2 := Int.mul_emod ..
      _ = 0 := by
        rw [Int.mul_emod M a, hm]
        simp
  omega

-- At the minimal quotient valuation the normalized weight is 2 mod 4.
theorem normalizedWeight (a : Nat) (ha : a % 2 = 1) : 2*a % 4 = 2 := by
  omega

theorem splitParity (R P N W : Nat) (h : R+2*P+2*N=4*W) :
    R%2=0 /\ (R/2+P+N)%2=0 := by
  omega

-- Exact-order Möbius inversion of a local valuation increment.
theorem oddPrimePowerDifference (e a : Nat) (ha : 1 <= a) :
    ((e+1+a)-(e+1+(a-1))) = 1 := by
  omega

#print axioms valuationLower
#print axioms minLayer
#print axioms twoSupportVanish
#print axioms normalizedProduct
#print axioms normalizedWeight
#print axioms splitParity
#print axioms oddPrimePowerDifference
end ConductorStrip78
