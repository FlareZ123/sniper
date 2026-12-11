import Lean

def A7 : Rat := 317829 / 333976
def rho7 : Rat := 13127871 / 95851112
def lambda7 : Rat := 13806045 / 95851112

/-- Degree-budget inequality: 2m is at most q(q-1), while total
    global degree is at least 7q. -/
theorem d7_degree_budget
    (q m k : Nat) (hq : q <= 7)
    (hedges : 2 * m <= q * (q - 1))
    (hdegree : 7 * q <= 2 * m + k) :
    q * (8 - q) <= k := by
  interval_cases q <;> omega

/-- The q=1 hub anchor in the scaled cap-slope/dual comparison. -/
theorem d7_hub_anchor_scaled : 9171856 * 7 <= 14597248 * 6 := by decide

/-- After multiplying by 766808896, the difference between the
    hub-cap dual and cap-slope right sides is
    9171856*(q-8)+14597248*(k-1). This theorem proves it is nonnegative
    on the admissible parameter region. -/
theorem d7_cap_slope_implies_dual_coeff
    (q k : Nat) (hq : 1 <= q) (hk : 1 <= k)
    (hbudget : q <= 7 -> q * (8 - q) <= k) :
    9171856 * q + 14597248 * k >= 87972096 := by
  by_cases hq7 : q <= 7
  · by_cases hq1 : q = 1
    · subst q
      have hk7 : 7 <= k := by
        have h := hbudget (by decide)
        omega
      omega
    · have hq2 : 2 <= q := by omega
      have hbudget' := hbudget hq7
      have hk2 : 8 - q <= k - 1 := by
        interval_cases q <;> omega
      omega
  · have hq8 : 8 <= q := by omega
    omega

theorem d7_rho_ge_eighth : (1 : Rat) / 8 <= rho7 := by decide
theorem d7_lambda_ge_rho : rho7 <= lambda7 := by decide
theorem d7_hub_cap_slope_anchor : rho7 + 5 * lambda7 >= A7 - 1 / 8 := by decide
