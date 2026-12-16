import Std

/- Exact integer cross-products for the six probabilistic slack thresholds
   and the shared-marker reservoir. No real-analysis/SMT formalization is claimed. -/
theorem oldSlack : 32768 * 324 < (14348907 : Nat) := by decide
theorem gap3_m8 : (8034187 : Nat) * 19683 > 512 * 239148450 := by decide
theorem gap4_m8 : (3061953313 : Nat) * 19683 > 512 * 116226146700 := by decide
theorem gap4_min2_m15 : (1307446991820631 : Nat) * 2187 > 128 * 22236242266222092 := by decide
theorem noFirst3_m15 : (1988064113 : Nat) * 2187 > 128 * 20920706406 := by decide
theorem noFirst4_m15 : (669004905662113111 : Nat) * 2187 > 128 * 9005678117819947260 := by decide
theorem reserve16 : (65536 : Nat) * 648 < 43046721 := by decide
theorem reserve63 : 3 * 63 * 2^29 <= (101766230790 : Nat) := by decide
#print axioms oldSlack
#print axioms gap3_m8
#print axioms gap4_m8
#print axioms gap4_min2_m15
#print axioms noFirst3_m15
#print axioms noFirst4_m15
#print axioms reserve16
#print axioms reserve63
