import Lean
set_option warningAsError true
namespace NineHitDensity38

/-- Region A's exact maximum Bernstein coefficient is below 10.2852. -/
theorem regionA_bernstein_bound :
    (5142598042720197 : Nat) * 2500 < 25713 * 500000000000000 := by decide

/-- Region B's exact maximum Bernstein coefficient is below 10.2852. -/
theorem regionB_bernstein_bound :
    (2612910767052171601 : Nat) * 2500 < 25713 * 282711966017481000 := by decide

/-- The normalized asymptotic coefficient simplifies exactly. -/
theorem leading_coefficient :
    1167 * 2500 * 342840 = 389 * 100000 * 25713 := by decide

/-- The constant finite-tail term simplifies exactly. -/
theorem constant_term :
    2164943 * 2500 * 6171120 = 2164943 * 600000 * 25713 := by decide

/-- The inverse-n finite-tail term simplifies exactly. -/
theorem inverse_n_term :
    387 * 2500 * 2857 = 107500 * 25713 := by decide

theorem quadratic_leading_coefficient : 7002 = 389 * 18 := by decide
theorem quadratic_inverse_term : 232200000 = 107500 * 2160 := by decide
theorem n2000_at_least_two_nine_hit_rows_bound :
    7002 * 2000 * 2000 - 2164943 * 2000 - 232200000 > 6171120 * 2000 := by decide
theorem n3000_at_least_four_nine_hit_rows_bound :
    7002 * 3000 * 3000 - 2164943 * 3000 - 232200000 > 3 * 6171120 * 3000 := by decide
theorem n10000_at_least_eleven_nine_hit_rows_bound :
    7002 * 10000 * 10000 - 2164943 * 10000 - 232200000 > 10 * 6171120 * 10000 := by decide

end NineHitDensity38
#print axioms NineHitDensity38.regionA_bernstein_bound
#print axioms NineHitDensity38.regionB_bernstein_bound
#print axioms NineHitDensity38.leading_coefficient
#print axioms NineHitDensity38.constant_term
#print axioms NineHitDensity38.inverse_n_term
#print axioms NineHitDensity38.n2000_at_least_two_nine_hit_rows_bound
#print axioms NineHitDensity38.n3000_at_least_four_nine_hit_rows_bound
#print axioms NineHitDensity38.n10000_at_least_eleven_nine_hit_rows_bound
