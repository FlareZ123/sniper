import Std

namespace PrimitiveReturnThresholds38

set_option maxRecDepth 100000
set_option maxHeartbeats 0

/-- The first sharp cutoff fits the full grouped construction. -/
theorem construction_fit_row1 (n k : Nat) (hk : 1 <= k)
    (hn : 54236 <= n) (hrange : 14 * (k + 1) <= n) :
    4096 + 111 * (k - 1) <= 8 * n := by
  omega

/-- The second sharp cutoff fits the full grouped construction. -/
theorem construction_fit_row2 (n k : Nat) (hk : 1 <= k)
    (hn : 187233 <= n) (hrange : 139 * (k + 1) <= 10 * n) :
    8192 + 55 * (k - 1) <= 4 * n := by
  omega

theorem fit_endpoint_row1 :
    14 * (3873 + 1) = 54236 /\
    4096 + 111 * (3873 - 1) = 8 * 54236 := by
  decide

theorem fit_endpoint_row2 :
    139 * (13469 + 1) = 10 * 187233 /\
    8192 + 55 * (13469 - 1) = 4 * 187233 := by
  decide

/--
Row 1: 2 lambda + s0 - alpha = 377/125, so
delta = 27/125 - 377/(14*125) = 1/1750.
-/
theorem drift_numerator_row1 : 27 * 14 - 377 = 1 := by decide

/--
Row 2: 2 lambda + s0 - alpha = 2991/1000, so
delta = 27/125 - 2991/13900 = 57/69500.
-/
theorem drift_numerator_row2 : 27 * 556 - 5 * 2991 = 57 := by decide

/-- C = 2 alpha + loss - s0 has numerators 933/125 and 3757/500. -/
theorem constant_numerator_row1 : 219 * 5 + 2 * 125 - 412 = 933 := by decide
theorem constant_numerator_row2 : 881 * 5 + 2 * 500 - 412 * 4 = 3757 := by decide

theorem constants_above_half : 2 * 933 > 125 /\ 2 * 3757 > 500 := by decide

/--
After using log(2) < 347/500, the row-1 endpoint margin is
(27118 - 7*1627)/875 = 2247/125.
-/
theorem endpoint_margin_numerator_row1 : 27118 - 7 * 1627 = 15729 := by decide
theorem endpoint_margin_reduction_row1 : 15729 = 7 * 2247 := by decide
theorem endpoint_margin_positive_row1 : 0 < 2247 := by decide

/--
After using log(2) < 347/500, the row-2 endpoint margin is
(10672281 - 6880*139)/69500 = 69899/500.
-/
theorem endpoint_margin_numerator_row2 :
    10672281 - 6880 * 139 = 9715961 := by decide
theorem endpoint_margin_reduction_row2 : 9715961 = 69899 * 139 := by decide
theorem endpoint_margin_positive_row2 : 0 < 69899 := by decide

theorem endpoints_below_powers : 54236 < 2 ^ 16 /\ 187233 < 2 ^ 18 := by decide

theorem coefficient_difference_growth (F Fnext a : Nat)
    (hgrowth : 2 * F < Fnext) (hprevious : a <= F) : a < Fnext - F := by
  omega

theorem coefficient_growth (F Fnext a anext : Nat)
    (hgrowth : 2 * F < Fnext) (hprevious : a <= F)
    (hcumulative : Fnext = F + anext) : a < anext := by
  omega

#print axioms construction_fit_row1
#print axioms construction_fit_row2
#print axioms fit_endpoint_row1
#print axioms fit_endpoint_row2
#print axioms drift_numerator_row1
#print axioms drift_numerator_row2
#print axioms constant_numerator_row1
#print axioms constant_numerator_row2
#print axioms constants_above_half
#print axioms endpoint_margin_numerator_row1
#print axioms endpoint_margin_reduction_row1
#print axioms endpoint_margin_positive_row1
#print axioms endpoint_margin_numerator_row2
#print axioms endpoint_margin_reduction_row2
#print axioms endpoint_margin_positive_row2
#print axioms endpoints_below_powers
#print axioms coefficient_difference_growth
#print axioms coefficient_growth

end PrimitiveReturnThresholds38
