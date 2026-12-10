import Std
-- Finite rational arithmetic only, not the analytic Fourier argument.
theorem m6_bound : 2 * 720 * 2^6 * 53 < (6:Nat)^7 * 48 := by decide
theorem tail_bound : (25:Nat) < 48 := by decide
theorem m4_ratio : 5*6*7*8*43 > (4:Nat)^4*53 := by decide
theorem m5_ratio : 6*7*8*9*48 > (7:Nat)^4*53 := by decide
theorem m10_ratio : 11*12*13*14*43 > (7:Nat)^4*53 := by decide
-- At x=3/5 the factor x^2+x-1 in S10 is -1/25.
theorem m10_negative :
  3*(3:Nat)^6 + 9*3^5*5 + 2*3^4*5^2 + 3*3^2*5^4 + 10*3*5^5 >
      11*3^3*5^3 + 5*5^6 := by decide
#print axioms m6_bound
#print axioms tail_bound
#print axioms m4_ratio
#print axioms m5_ratio
#print axioms m10_ratio
#print axioms m10_negative
