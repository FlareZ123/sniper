import Std

/- Integer checks supporting the scalar estimates in the degree-seven theorem.
   The analytic implications are proved in the accompanying manuscript. -/
theorem lower_q : (3 : Nat)^5 < 4^4 := by decide
theorem upper_q : (4 : Nat)^19 < 3^24 := by decide
theorem q_lt_quarter : 5 * 4 < (24 : Nat) := by decide
theorem upper_xq : (200 : Nat)^5 < 3 * 161^5 := by decide
theorem derivative_bound : 25 * (161 : Nat)^2 * 200 < 9 * 16^2 * 39^3 := by decide
theorem endpoint_bound : (6 : Nat)^4 < 12^3 := by decide
#print axioms lower_q
#print axioms upper_q
#print axioms q_lt_quarter
#print axioms upper_xq
#print axioms derivative_bound
#print axioms endpoint_bound
