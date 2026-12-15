import Lean

namespace NandakumarCentralSkewAgent142

-- Exact rational filter witness. Start with m=3/10, u=4/5, v=3/8 and
-- H=2mu/(1+u^2), J=2mv/(1+v^2). Set a=23/40 and C=(1-a)^2+B.
-- The chosen a is deliberately not asserted to satisfy full scalar
-- stationarity: it tests independence of necessary interval filters.

theorem q_coordinate_identity : 12 * 72 * 14965 = 864 * 41 * 365 := by decide
theorem b_numerator_identity : 1428^2 = 2039184 := by decide
theorem b_denominator_identity : 14965^2 = 223951225 := by decide
theorem c_coordinate_identity :
    2719383937 * (1600 * 223951225) =
      14332878400 * (289 * 223951225 + 2039184 * 1600) := by decide

-- Earlier product, height-product and chord filters pass.
theorem old_product_passes :
    (23 * 14965 + 864 * 20)^3 * 14965 >
      27 * 864 * (20 * 14965)^3 := by decide
theorem old_height_product_passes :
    8 * 23^3 * 14965 * 1600 > 27 * 864 * 1071 * 40^3 := by decide
theorem chord_gap_positive : 10785989823 > 0 := by decide
theorem chord_product_passes :
    10785989823^3 * 14965 >
      27 * 864 * 2719383937 * 14332878400^2 := by decide

-- The symmetric smaller-height envelope also passes.
theorem f_13_50_below_a :
    40 * 13 * 137 < 23 * 50 * 63 := by decide
theorem f_3_10_above_a : 40 * 81 > 23 * 130 := by decide
theorem symmetric_height_lower_bound_beats_J :
    26 * 365^2 > 625 * 72^2 := by decide

-- Root-free secant bound. Q lies between (3/8)^3 and 3/8, and below
-- 4(29/100)^3/(1+29/100)^2, so lambda>3/8 and m0<29/100.
theorem lambda_lower_bracket : 864 * 512 > 14965 * 27 := by decide
theorem q_below_three_eighths : 864 * 8 < 14965 * 3 := by decide
theorem m0_upper_bracket : 24389 * 14965 > 864 * 416025 := by decide

-- Pi(a,Q)=4Q^2+(a^2+18a-27)Q+4a^3 is strictly negative.
-- Its common-denominator numerator is negative.
theorem pi_numerator_negative :
    26111 * 864 * 10 * 14965 >
      4 * 864^2 * 16000 + 12167 * 14965^2 := by decide
theorem pi_reduced_fraction :
    603499335025 * 143328784000 =
      24139973401 * 3583219600000 := by decide

-- f(29/100)=7859/12900, and the derivative majorant M is exact.
theorem f_29_100_identity : 29 * 271 = 7859 := by decide
theorem f_29_100_denominator : 100 * 129 = 12900 := by decide
theorem derivative_majorant_identity :
    230912543513 * (12900^2 * 14965) =
      41505427500 *
        ((2 * 7859 + 18 * 12900) * 864 * 12900 +
          12 * 7859^2 * 14965) := by decide

-- The root-free lower bound (3/8-Q)(-Pi(a,Q))/M is exact and
-- strictly exceeds B=(H-J)^2.
theorem rootfree_bound_identity :
    37983 * 24139973401 * 41505427500 * 529542625153046051072 =
      5086092057951445101 * 119720 * 143328784000 * 230912543513 := by decide
theorem rootfree_skew_secant_excludes :
    5086092057951445101 * 223951225 >
      2039184 * 529542625153046051072 := by decide

-- For a0=f(m0), substitution of Q=4m0^3/(1+m0)^2 gives Pi(a0,Q)=0.
-- Since Pi_x=(2x+18)Q+12x^2>0, Pi(a,Q)<0 implies a<a0.
-- The derivative majorant above then yields a0-a >= -Pi(a,Q)/M.
-- Together with lambda>3/8, this is a root-free certificate that the
-- necessary skew secant (lambda-Q)(a0-a)<=B fails at this filter point.

-- Exact scalar-stationary positive control from m=3/10,u=4/5,v=3/8.
theorem D_positive_control : 41 * 73 = 2993 := by decide
theorem D_denominator_positive_control : 25 * 64 = 1600 := by decide
theorem stationary_a_formula :
    3543 * 149650 = 5986 * 88575 := by decide
theorem stationary_C_formula :
    52577 * (5986^2 * 223951225) =
      299300 * ((5986 - 3543)^2 * 223951225 + 2039184 * 5986^2) := by decide

-- Positive control: the same H,J,Q,B with compatible a*=3543/5986 and
-- C*=52577/299300 has a root-free lower bound below B.
theorem stationary_positive_control_rootfree_bound_below_B :
    114083553738822009705 * 223951225 <
      2039184 * 24764391829422919232164 := by decide

end NandakumarCentralSkewAgent142
