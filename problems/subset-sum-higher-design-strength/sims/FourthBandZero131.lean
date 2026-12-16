import Std

namespace FourthBandZero131

-- Polynomial identities with the binomial denominators cleared.
theorem fourth_coefficient (m : Int) :
  -96+36*(m-1)-8*(m-1)*(m-2)+(m-1)*(m-2)*(m-3)
    = (m-7)*(m*m-7*m+22) := by grind

theorem row_constant_coefficient (m : Int) :
  36-9*(m-1)+(m-1)*(m-2) = m*m-12*m+47 := by grind

theorem elementary_five_scalar (p : Int) :
  8*9*(5*p-1)*(5*p-2)-(p-1)*4*((p+18)*(5*p)-36-8*p)
    = -4*p*(5*p*p-373*p+152) := by grind

theorem rank_two_five_residual : (5: Int)*19*19-373*19+152 ≠ 0 := by decide

theorem mass_resonance (p M : Int) :
  2*(M*(5*p))-5*M*(M+1) = M*(10*p-5*(M+1)) := by grind

theorem cofactor_three_margin (N : Int) (hN : 131 ≤ N) :
  216*N+40*N*N < 9*((3*N-2)*(3*N-3)) := by
  have h : N*N ≥ 131*N := Int.mul_le_mul_of_nonneg_right hN (by omega)
  have h' : (3*N-2)*(3*N-3) = 9*N*N-15*N+6 := by grind
  rw [h']
  grind

theorem large_finite_mass_margin (k : Int) (hk : 525 ≤ k) :
  2*k*k+120*k+80 < 4*k*k-22*k-51 := by
  have h : k*k ≥ 525*k := Int.mul_le_mul_of_nonneg_right hk (by omega)
  grind

theorem large_small_coset_margin (k : Int) (hk : 525 ≤ k) :
  3*k*k < 2*(4*k*k-22*k-51) := by
  have h : k*k ≥ 525*k := Int.mul_le_mul_of_nonneg_right hk (by omega)
  grind

#print axioms fourth_coefficient
#print axioms row_constant_coefficient
#print axioms elementary_five_scalar
#print axioms rank_two_five_residual
#print axioms mass_resonance
#print axioms cofactor_three_margin
#print axioms large_finite_mass_margin
#print axioms large_small_coset_margin
end FourthBandZero131
