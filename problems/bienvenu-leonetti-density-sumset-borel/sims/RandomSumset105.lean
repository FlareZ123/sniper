import Std
-- Exact finite arithmetic checks; the infinite encoding proof is prose.
set_option maxRecDepth 8192
set_option exponentiation.threshold 1024
set_option maxHeartbeats 0
theorem infinite_entropy_gap : 1161^60 < (2:Nat)^611 := by decide
theorem four_bound : (7501:Nat) < 7680 := by decide
theorem five_bound : (4607:Nat) < 5120 := by decide
theorem six_bound : (5401:Nat) < 6144 := by decide
theorem seven_bound : (54941:Nat) < 61440 := by decide
theorem large_bound : (6085:Nat) < 6144 := by decide
theorem triple_three : (15:Nat)*2911 > 40960 := by decide
theorem triple_four : (15:Nat)*11409 > 163840 := by decide
theorem triple_generic : (15:Nat)*18497 > 262144 := by decide
theorem quartile_ratio (r m : Nat) (hm : 2 ≤ m) (h1 : 4*m ≤ r) (h2 : r < 4*m+4) : r ≤ 6*m := by omega
theorem tail_recurrence_coeff (m : Nat) (hm : 1 ≤ m) : 3*m+1 ≤ 11*m := by omega
theorem holder_double_gap : (319:Nat) < 320 := by decide
theorem holder_single_gap : (79:Nat) < 80 := by decide
theorem theta_double : (64:Nat)^1001 < 65^1000 := by
  set_option exponentiation.threshold 2048 in decide
theorem theta_single : (16:Nat)^1001 < 17^1000 := by
  set_option exponentiation.threshold 2048 in decide
theorem theta_large : (192:Nat)^3 < 32*65^3 := by decide
theorem tail_large : (22:Nat)*11698223 < 2^28 := by decide
theorem large_three_tail (m : Nat) (hm : 1 ≤ m) : 2*m-1 ≤ 4*m := by omega
theorem holder_large_gap : (24099:Nat) < 24640 := by decide
#print axioms infinite_entropy_gap
#print axioms four_bound
#print axioms five_bound
#print axioms six_bound
#print axioms seven_bound
#print axioms large_bound
#print axioms triple_three
#print axioms triple_four
#print axioms triple_generic
#print axioms quartile_ratio
#print axioms tail_recurrence_coeff
#print axioms holder_double_gap
#print axioms holder_single_gap
#print axioms theta_double
#print axioms theta_single
#print axioms theta_large
#print axioms tail_large
#print axioms large_three_tail
#print axioms holder_large_gap
