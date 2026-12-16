import Std

namespace MatchingEntropyBarrier19
set_option exponentiation.threshold 512

-- Exact integer comparisons, no floating-point logarithms.
theorem c3_upper_exact : (3 : Nat)^31 * 2^84 < 3^84 := by decide
theorem c3_lower_exact : (3 : Nat)^3 * 2^8 > 3^8 := by decide
theorem c5_upper_exact : (5 : Nat)^61 * 4^440 < 5^440 := by decide

-- d=42/31, t=110/61, ell=61/772, C=282/193.
-- The identities are cross-multiplied over positive denominators.
theorem ordered : 4*31 < 3*42 ∧ 2*42 < 3*31 ∧ 42*61 < 110*31 ∧ 110 < 2*61 := by decide
theorem barrier_weights : 0 < 61 ∧ 3*61 < 772 := by decide
theorem boundary_zero : (772-3*61)*42*61 + 3*61*110*31 = 4*282*31*61 := by decide
theorem trace_zero : 2*4*282 + 5*(2*61-110) = 3*772 := by decide
theorem positive_trace_order8 : 3*282 > 4*193 := by decide
theorem improvement : 282*366 < 541*193 ∧ 2*282 < 3*193 ∧ 3*282 > 4*193 := by decide
theorem matching_curve : 282-193 = 89 := by decide

-- For rank(A)<=6 and five nonroot support degrees >=3,
-- the cross-multiplied covariance trace is nonnegative.
theorem trace_nonnegative (a degreeSum : Nat) (ha : a ≤ 6) (hd : 15 ≤ degreeSum) :
  772 * (3 : Int) - 772 * (a : Int) + 2 * 4 * 282 +
  61 * ((degreeSum : Int) - 5) - 5 * 110 ≥ 0 := by omega

-- Cross-multiplied boundary inequality for arbitrary nonnegative
-- scalar inputs D <= d B, G <= 3t B-3D.
theorem boundary_nonpositive (D B G : Int)
    (hD : 31*D ≤ 42*B) (hG : 61*G ≤ 330*B-183*D) :
    772*D-1128*B+61*G ≤ 0 := by omega

#print axioms c3_upper_exact
#print axioms c3_lower_exact
#print axioms c5_upper_exact
#print axioms ordered
#print axioms barrier_weights
#print axioms boundary_zero
#print axioms trace_zero
#print axioms positive_trace_order8
#print axioms improvement
#print axioms matching_curve
#print axioms trace_nonnegative
#print axioms boundary_nonpositive
end MatchingEntropyBarrier19
